#include "File.h"

#include <QFile>
#include <QSaveFile>
#include <QDebug>
#include <QCoreApplication>
#include <QDir>
#include <QUrl>
#include <QFileInfo>
#include <QRegularExpression>

File::File(QObject *parent) : QObject(parent)
{
}

QString File::readAllText(const QString &path)
{
    QFile file(QDir(QCoreApplication::applicationDirPath()).filePath(path));

    if (!file.open(QIODevice::ReadOnly)) {
        qWarning() << file.errorString();
        return {};
    }

    return QString::fromUtf8(file.readAll());
}

bool File::writeAllText(const QString &path, const QString &content)
{
    QSaveFile file(QDir(QCoreApplication::applicationDirPath()).filePath(path));

    if (!file.open(QIODevice::WriteOnly)) {
        qWarning() << file.errorString();
        return false;
    }

    QByteArray data = content.toUtf8();

    if (file.write(data) != data.size()) {
        file.cancelWriting();
        return false;
    }

    return file.commit();
}

QUrl File::getFileUrl(const QString &path)
{
    return QUrl::fromLocalFile(
        QDir(QCoreApplication::applicationDirPath())
            .absoluteFilePath(path)
    );
}

QVariantMap File::readLocalFile(const QUrl &url)
{
    constexpr qint64 limit = 8 * 1024 * 1024;
    if (!url.isLocalFile())
        return {{"error", QStringLiteral("Выберите локальный файл.")}};

    QFile file(url.toLocalFile());
    if (!QFileInfo(file).isFile())
        return {{"error", QStringLiteral("Выбранный путь не является файлом.")}};
    if (!file.open(QIODevice::ReadOnly))
        return {{"error", file.errorString()}};
    if (file.size() > limit)
        return {{"error", QStringLiteral("Размер файла превышает 8 МиБ.")}};

    const auto bytes = file.read(limit + 1);
    if (file.error() != QFileDevice::NoError)
        return {{"error", file.errorString()}};
    if (bytes.size() > limit)
        return {{"error", QStringLiteral("Размер файла превышает 8 МиБ.")}};
    return {{"name", QFileInfo(file).fileName()},
        {"content", QString::fromLatin1(bytes.toBase64())}};
}

QString File::saveLocalFile(const QUrl &url, const QString &content)
{
    constexpr qsizetype limit = 8 * 1024 * 1024;
    if (!url.isLocalFile())
        return QStringLiteral("Выберите локальный путь сохранения.");
    if (content.size() > ((limit + 2) / 3) * 4)
        return QStringLiteral("Размер файла превышает 8 МиБ.");

    static const QRegularExpression base64(
        QStringLiteral("\\A(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?\\z"));
    if (!base64.match(content).hasMatch())
        return QStringLiteral("Сервер вернул некорректное содержимое Base64.");
    const auto bytes = QByteArray::fromBase64(content.toLatin1());
    if (bytes.size() > limit)
        return QStringLiteral("Размер файла превышает 8 МиБ.");

    QSaveFile file(url.toLocalFile());
    if (!file.open(QIODevice::WriteOnly))
        return file.errorString();
    if (file.write(bytes) != bytes.size())
        return file.errorString();
    if (!file.commit())
        return file.errorString();
    return {};
}
