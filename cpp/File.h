#pragma once

#include <QObject>
#include <QString>
#include <QtQml/qqmlregistration.h>
#include <QUrl>

class File : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

public:
    explicit File(QObject *parent = nullptr);

    Q_INVOKABLE QString readAllText(const QString &path);
    Q_INVOKABLE bool writeAllText(const QString &path, const QString &content);
    Q_INVOKABLE QUrl getFileUrl(const QString &path);
};