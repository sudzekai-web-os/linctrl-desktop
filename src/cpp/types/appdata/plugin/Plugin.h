#pragma once

#include <QObject>
#include <QString>
#include <QJsonObject>
#include <QtQml/qqmlregistration.h>

class Plugin : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(QString icon READ icon WRITE setIcon NOTIFY iconChanged)
    Q_PROPERTY(QString title READ title WRITE setTitle NOTIFY titleChanged)
    Q_PROPERTY(QString description READ description WRITE setDescription NOTIFY descriptionChanged)
    Q_PROPERTY(QString entryPoint READ entryPoint WRITE setEntryPoint NOTIFY entryPointChanged)

public:
    explicit Plugin(QObject *parent = nullptr);

    QString icon() const;
    void setIcon(const QString &value);
    QString title() const;
    void setTitle(const QString &value);
    QString description() const;
    void setDescription(const QString &value);
    QString entryPoint() const;
    void setEntryPoint(const QString &value);

    QJsonObject toJson() const;
    void fromJson(const QJsonObject &json);

signals:
    void changed();
    void iconChanged();
    void titleChanged();
    void descriptionChanged();
    void entryPointChanged();

private:
    QString m_icon;
    QString m_title;
    QString m_description;
    QString m_entryPoint;
};
