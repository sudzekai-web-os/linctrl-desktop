#pragma once

#include <QObject>
#include <QString>
#include <QJsonObject>
#include <QtQml/qqmlregistration.h>

class Theme : public QObject
{
    Q_OBJECT
    QML_ANONYMOUS
    Q_PROPERTY(QString source READ source WRITE setSource NOTIFY sourceChanged)

public:
    explicit Theme(QObject *parent = nullptr);
    QString source() const;
    void setSource(const QString &value);
    QJsonObject toJson() const;
    void fromJson(const QJsonObject &json);

signals:
    void sourceChanged();
    void changed();

private:
    QString m_source = QStringLiteral("themes/dark.json");
};
