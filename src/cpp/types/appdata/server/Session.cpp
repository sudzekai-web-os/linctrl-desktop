#include "Session.h"

Session::Session(QObject *parent)
    : QObject(parent)
{
}

QString Session::username() const
{
    return m_username;
}

void Session::setUsername(const QString &value)
{
    if (m_username == value)
        return;

    m_username = value;
    emit usernameChanged();
    emit changed();
}

QString Session::role() const
{
    return m_role;
}

void Session::setRole(const QString &value)
{
    if (m_role == value)
        return;

    m_role = value;
    emit roleChanged();
    emit changed();
}

QString Session::jwt() const
{
    return m_jwt;
}

void Session::setJwt(const QString &value)
{
    if (m_jwt == value)
        return;

    m_jwt = value;
    emit jwtChanged();
    emit changed();
}

QJsonObject Session::toJson() const
{
    return {
        {QStringLiteral("username"), m_username},
        {QStringLiteral("role"), m_role},
        {QStringLiteral("jwt"), m_jwt}
    };
}

void Session::fromJson(const QJsonObject &json)
{
    setUsername(json.value(QStringLiteral("username")).toString(QStringLiteral("")));
    setRole(json.value(QStringLiteral("role")).toString(QStringLiteral("")));
    setJwt(json.value(QStringLiteral("jwt")).toString(QStringLiteral("")));
}
