#pragma once

#include <QObject>
#include <QVariantList>
#include <QtQml/qqmlregistration.h>
#include "AppData.h"

class ApplicationService : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(AppData* appData READ appData NOTIFY appDataChanged)
    Q_PROPERTY(Server* currentServer READ currentServer WRITE setCurrentServer NOTIFY currentServerChanged)
    Q_PROPERTY(QString currentPageId READ currentPageId WRITE setCurrentPageId NOTIFY currentPageIdChanged)
    Q_PROPERTY(QVariantList systemPages READ systemPages CONSTANT)
    Q_PROPERTY(QVariantList serverPages READ serverPages NOTIFY serverPagesChanged)

public:
    explicit ApplicationService(QObject *parent = nullptr);
    AppData *appData() const;
    Server *currentServer() const;
    void setCurrentServer(Server *server);
    QString currentPageId() const;
    void setCurrentPageId(const QString &id);
    QVariantList systemPages() const;
    QVariantList serverPages() const;

signals:
    void appDataChanged();
    void currentServerChanged();
    void currentPageIdChanged();
    void serverPagesChanged();

private:
    void refreshServers();
    void select(const QString &id, Server *server);
    AppData *m_appData;
    Server *m_currentServer = nullptr;
    QString m_currentPageId = QStringLiteral("home");
    QVariantList m_serverPages;
};
