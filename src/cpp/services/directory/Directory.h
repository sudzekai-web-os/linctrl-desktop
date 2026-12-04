#pragma once

#include <QObject>
#include <QString>
#include <QStringList>
#include <QtQml/qqmlregistration.h>

class Directory : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

public:
    explicit Directory(QObject *parent = nullptr);

    Q_INVOKABLE QStringList getFiles(const QString &path);
    Q_INVOKABLE QStringList getDirectories(const QString &path);
};
