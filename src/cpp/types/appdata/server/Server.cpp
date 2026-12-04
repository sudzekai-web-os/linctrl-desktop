#include "Server.h"

Server::Server(QObject *parent)
    : QObject(parent),
      m_session(new Session(this)),
      m_plugins(new PluginListModel(this))
{
    connect(m_session, &Session::changed, this, &Server::changed);
    connect(m_plugins, &PluginListModel::changed, this, &Server::changed);
}

QString Server::name() const
{
    return m_name;
}

void Server::setName(const QString &value)
{
    if (m_name == value)
        return;

    m_name = value;
    emit nameChanged();
    emit changed();
}

QString Server::address() const
{
    return m_address;
}

void Server::setAddress(const QString &value)
{
    if (m_address == value)
        return;

    m_address = value;
    emit addressChanged();
    emit changed();
}

QString Server::icon() const
{
    return m_icon;
}

void Server::setIcon(const QString &value)
{
    if (m_icon == value)
        return;

    m_icon = value;
    emit iconChanged();
    emit changed();
}

Session *Server::session() const
{
    return m_session;
}

PluginListModel *Server::plugins() const
{
    return m_plugins;
}

QJsonObject Server::toJson() const
{
    return {
        {QStringLiteral("name"), m_name},
        {QStringLiteral("address"), m_address},
        {QStringLiteral("icon"), m_icon},
        {QStringLiteral("session"), m_session->toJson()},
        {QStringLiteral("plugins"), m_plugins->toJson()}
    };
}

void Server::fromJson(const QJsonObject &json)
{
    setName(json.value(QStringLiteral("name")).toString());
    setAddress(json.value(QStringLiteral("address")).toString());
    setIcon(json.value(QStringLiteral("icon")).toString(QString(QChar(0xF52C))));
    // Accept the previous format with session fields directly on the server.
    m_session->fromJson(json.value(QStringLiteral("session")).isObject()
        ? json.value(QStringLiteral("session")).toObject() : json);
    m_plugins->fromJson(json.value(QStringLiteral("plugins")).toArray());
}
