#include "ApplicationService.h"

#include <QCoreApplication>
#include <QDebug>
#include <QDir>
#include <QFileInfo>
#include <QVariantMap>

ApplicationService::ApplicationService(QObject *parent)
    : QObject(parent), m_appData(new AppData(this))
{
    connect(m_appData, &AppData::errorOccurred, this, [](const QString &message) {
        qWarning() << "AppData:" << message;
    });
    connect(m_appData, &AppData::changed, this, &ApplicationService::appDataChanged);
    connect(m_appData->servers(), &ServerListModel::changed,
        this, &ApplicationService::refreshServers);

    const auto path = QDir(QCoreApplication::applicationDirPath()).filePath("appdata.json");
    if (QFileInfo::exists(path))
        m_appData->load(path);
    else
        m_appData->saveAs(path);
    refreshServers();
}

AppData *ApplicationService::appData() const { return m_appData; }
Server *ApplicationService::currentServer() const { return m_currentServer; }
QString ApplicationService::currentPageId() const { return m_currentPageId; }
QVariantList ApplicationService::serverPages() const { return m_serverPages; }

QVariantList ApplicationService::systemPages() const
{
    return {
        QVariantMap{{"id", "home"}, {"icon", ""}, {"title", QStringLiteral("Главная")},
            {"source", "qrc:/qt/qml/linctrl_desktop/qml/pages/home/HomePage.qml"}},
        QVariantMap{{"id", "plugins"}, {"icon", QString(QChar(0xF77D))}, {"title", QStringLiteral("Плагины")},
            {"source", "qrc:/qt/qml/linctrl_desktop/qml/pages/plugins/PluginsPage.qml"}},
        QVariantMap{{"id", "options"}, {"icon", QString(QChar(0xF3E5))}, {"title", QStringLiteral("Настройки")},
            {"source", "qrc:/qt/qml/linctrl_desktop/qml/pages/options/OptionsPage.qml"}}
    };
}

void ApplicationService::select(const QString &id, Server *server)
{
    const bool serverChanged = m_currentServer != server;
    const bool pageChanged = m_currentPageId != id;
    m_currentServer = server;
    m_currentPageId = id;
    if (serverChanged)
        emit currentServerChanged();
    if (pageChanged)
        emit currentPageIdChanged();
}

void ApplicationService::setCurrentPageId(const QString &id)
{
    for (const auto &page : systemPages()) {
        if (page.toMap().value("id").toString() == id) {
            select(id, nullptr);
            return;
        }
    }
    for (int i = 0; i < m_appData->servers()->count(); ++i) {
        auto *server = m_appData->servers()->get(i);
        if (QStringLiteral("server:") + server->address() == id) {
            select(id, server);
            return;
        }
    }
}

void ApplicationService::setCurrentServer(Server *server)
{
    if (!server) {
        select(QStringLiteral("home"), nullptr);
        return;
    }
    for (int i = 0; i < m_appData->servers()->count(); ++i) {
        if (m_appData->servers()->get(i) == server) {
            select(QStringLiteral("server:") + server->address(), server);
            return;
        }
    }
}

void ApplicationService::refreshServers()
{
    QVariantList pages;
    bool currentExists = false;
    for (int i = 0; i < m_appData->servers()->count(); ++i) {
        auto *server = m_appData->servers()->get(i);
        currentExists = currentExists || server == m_currentServer;
        pages.append(QVariantMap{
            {"id", QStringLiteral("server:") + server->address()},
            {"icon", server->icon()}, {"title", server->name()},
            {"source", "qrc:/qt/qml/linctrl_desktop/qml/layouts/ServerLayout.qml"}
        });
    }
    if (m_serverPages != pages) {
        m_serverPages = pages;
        emit serverPagesChanged();
    }
    if (m_currentServer) {
        if (currentExists)
            select(QStringLiteral("server:") + m_currentServer->address(), m_currentServer);
        else
            select(QStringLiteral("home"), nullptr);
    }
}
