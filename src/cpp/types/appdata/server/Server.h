#pragma once

#include <QObject>
#include <QString>
#include <QJsonObject>
#include <QtQml/qqmlregistration.h>
#include "Session.h"
#include "../plugin/PluginListModel.h"

class Server : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(QString name READ name WRITE setName NOTIFY nameChanged)
    Q_PROPERTY(QString address READ address WRITE setAddress NOTIFY addressChanged)
    Q_PROPERTY(QString icon READ icon WRITE setIcon NOTIFY iconChanged)
    Q_PROPERTY(Session* session READ session CONSTANT)
    Q_PROPERTY(PluginListModel* plugins READ plugins CONSTANT)

public:
    explicit Server(QObject *parent = nullptr);

    QString name() const;
    void setName(const QString &value);
    QString address() const;
    void setAddress(const QString &value);
    QString icon() const;
    void setIcon(const QString &value);
    Session *session() const;
    PluginListModel *plugins() const;

    QJsonObject toJson() const;
    void fromJson(const QJsonObject &json);

signals:
    void nameChanged();
    void addressChanged();
    void iconChanged();
    void changed();

private:
    QString m_name;
    QString m_address;
    QString m_icon = QString(QChar(0xF52C));
    Session *m_session;
    PluginListModel *m_plugins;
};
