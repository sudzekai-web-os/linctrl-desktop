#include "Plugin.h"

Plugin::Plugin(QObject *parent)
    : QObject(parent)
{
}

QString Plugin::icon() const
{
    return m_icon;
}

void Plugin::setIcon(const QString &value)
{
    if (m_icon == value)
        return;

    m_icon = value;
    emit iconChanged();
    emit changed();
}

QString Plugin::title() const
{
    return m_title;
}

void Plugin::setTitle(const QString &value)
{
    if (m_title == value)
        return;

    m_title = value;
    emit titleChanged();
    emit changed();
}

QString Plugin::description() const
{
    return m_description;
}

void Plugin::setDescription(const QString &value)
{
    if (m_description == value)
        return;

    m_description = value;
    emit descriptionChanged();
    emit changed();
}

QString Plugin::entryPoint() const
{
    return m_entryPoint;
}

void Plugin::setEntryPoint(const QString &value)
{
    if (m_entryPoint == value)
        return;

    m_entryPoint = value;
    emit entryPointChanged();
    emit changed();
}

QJsonObject Plugin::toJson() const
{
    return {
        {QStringLiteral("icon"), m_icon},
        {QStringLiteral("title"), m_title},
        {QStringLiteral("description"), m_description},
        {QStringLiteral("entryPoint"), m_entryPoint}
    };
}

void Plugin::fromJson(const QJsonObject &json)
{
    setIcon(json.value(QStringLiteral("icon")).toString(QStringLiteral("")));
    setTitle(json.value(QStringLiteral("title")).toString(QStringLiteral("")));
    setDescription(json.value(QStringLiteral("description")).toString(QStringLiteral("")));
    setEntryPoint(json.value(QStringLiteral("entryPoint")).toString(QStringLiteral("")));
}
