#include "AppData.h"

#include <QCoreApplication>
#include <QFile>
#include <QFileInfo>
#include <QJsonDocument>
#include <QJsonParseError>
#include <QSaveFile>

namespace
{
bool hasValidStructure(const QJsonObject &json)
{
    if (!json.value(QStringLiteral("theme")).isObject()
        || !json.value(QStringLiteral("theme")).toObject().value(QStringLiteral("source")).isString()
        || !json.value(QStringLiteral("servers")).isArray())
        return false;

    for (const auto &value : json.value(QStringLiteral("servers")).toArray()) {
        if (!value.isObject())
            return false;
        const auto server = value.toObject();
        if (!server.value(QStringLiteral("name")).isString()
            || !server.value(QStringLiteral("address")).isString())
            return false;
        if (server.contains(QStringLiteral("session"))
            && !server.value(QStringLiteral("session")).isObject())
            return false;
        if (server.contains(QStringLiteral("plugins"))) {
            if (!server.value(QStringLiteral("plugins")).isArray())
                return false;
            for (const auto &plugin : server.value(QStringLiteral("plugins")).toArray()) {
                if (!plugin.isObject())
                    return false;
            }
        }
    }
    return true;
}
}

AppData::AppData(QObject *parent)
    : QObject(parent),
      m_theme(new Theme(this)),
      m_servers(new ServerListModel(this))
{
    m_saveTimer.setSingleShot(true);
    m_saveTimer.setInterval(300);
    connect(m_theme, &Theme::changed, this, &AppData::scheduleSave);
    connect(m_servers, &ServerListModel::changed, this, &AppData::scheduleSave);
    connect(&m_saveTimer, &QTimer::timeout, this, &AppData::save);
    connect(qApp, &QCoreApplication::aboutToQuit, this, [this]() {
        if (m_dirty && !m_filePath.isEmpty())
            save();
    });
}

Theme *AppData::theme() const
{
    return m_theme;
}

ServerListModel *AppData::servers() const
{
    return m_servers;
}

QString AppData::filePath() const
{
    return m_filePath;
}

QString AppData::lastError() const
{
    return m_lastError;
}

QJsonObject AppData::toJson() const
{
    return {
        {QStringLiteral("theme"), m_theme->toJson()},
        {QStringLiteral("servers"), m_servers->toJson()}
    };
}

void AppData::scheduleSave()
{
    if (m_loading)
        return;

    m_dirty = true;
    if (!m_filePath.isEmpty())
        m_saveTimer.start();
    emit changed();
}

bool AppData::load(const QString &path)
{
    if (path.isEmpty())
        return fail(QStringLiteral("The appdata file path is empty."));

    // Preserve pending edits before loading another snapshot.
    if (m_dirty && !m_filePath.isEmpty() && !save())
        return false;

    QFile file(path);
    if (!file.open(QIODevice::ReadOnly))
        return fail(file.errorString());

    const auto bytes = file.readAll();
    if (file.error() != QFileDevice::NoError)
        return fail(file.errorString());

    QJsonParseError error;
    const auto document = QJsonDocument::fromJson(bytes, &error);
    if (error.error != QJsonParseError::NoError)
        return fail(error.errorString());
    if (!document.isObject() || !hasValidStructure(document.object()))
        return fail(QStringLiteral("Invalid appdata structure."));

    const auto json = document.object();
    m_loading = true;
    m_theme->fromJson(json.value(QStringLiteral("theme")).toObject());
    m_servers->fromJson(json.value(QStringLiteral("servers")).toArray());
    m_loading = false;
    m_dirty = false;

    const auto absolutePath = QFileInfo(path).absoluteFilePath();
    if (m_filePath != absolutePath) {
        m_filePath = absolutePath;
        emit filePathChanged();
    }
    clearError();
    emit changed();
    return true;
}

bool AppData::save()
{
    if (m_filePath.isEmpty())
        return fail(QStringLiteral("Load a file or call saveAs before saving."));
    return writeFile(m_filePath);
}

bool AppData::saveAs(const QString &path)
{
    if (path.isEmpty())
        return fail(QStringLiteral("The appdata file path is empty."));
    const auto absolutePath = QFileInfo(path).absoluteFilePath();
    if (!writeFile(absolutePath))
        return false;
    if (m_filePath != absolutePath) {
        m_filePath = absolutePath;
        emit filePathChanged();
    }
    return true;
}

bool AppData::writeFile(const QString &path)
{
    QSaveFile file(path);
    if (!file.open(QIODevice::WriteOnly))
        return fail(file.errorString());
    const auto bytes = QJsonDocument(toJson()).toJson(QJsonDocument::Indented);
    if (file.write(bytes) != bytes.size())
        return fail(file.errorString());
    if (!file.commit())
        return fail(file.errorString());

    m_saveTimer.stop();
    m_dirty = false;
    clearError();
    emit saved();
    return true;
}

bool AppData::fail(const QString &message)
{
    if (m_lastError != message) {
        m_lastError = message;
        emit lastErrorChanged();
    }
    emit errorOccurred(message);
    return false;
}

void AppData::clearError()
{
    if (m_lastError.isEmpty())
        return;
    m_lastError.clear();
    emit lastErrorChanged();
}
