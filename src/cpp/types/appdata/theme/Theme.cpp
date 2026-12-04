#include "Theme.h"

Theme::Theme(QObject *parent)
    : QObject(parent)
{
}

QString Theme::source() const
{
    return m_source;
}

void Theme::setSource(const QString &value)
{
    if (m_source == value)
        return;

    m_source = value;
    emit sourceChanged();
    emit changed();
}

QJsonObject Theme::toJson() const
{
    return {{QStringLiteral("source"), m_source}};
}

void Theme::fromJson(const QJsonObject &json)
{
    setSource(json.value(QStringLiteral("source")).toString(QStringLiteral("themes/dark.json")));
}
