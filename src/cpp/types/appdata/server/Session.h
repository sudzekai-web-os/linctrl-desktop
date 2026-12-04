#pragma once

#include <QObject>
#include <QString>
#include <QJsonObject>
#include <QtQml/qqmlregistration.h>

class Session : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(QString username READ username WRITE setUsername NOTIFY usernameChanged)
    Q_PROPERTY(QString role READ role WRITE setRole NOTIFY roleChanged)
    Q_PROPERTY(QString jwt READ jwt WRITE setJwt NOTIFY jwtChanged)

public:
    explicit Session(QObject *parent = nullptr);

    QString username() const;
    void setUsername(const QString &value);
    QString role() const;
    void setRole(const QString &value);
    QString jwt() const;
    void setJwt(const QString &value);

    QJsonObject toJson() const;
    void fromJson(const QJsonObject &json);

signals:
    void changed();
    void usernameChanged();
    void roleChanged();
    void jwtChanged();

private:
    QString m_username;
    QString m_role;
    QString m_jwt;
};
