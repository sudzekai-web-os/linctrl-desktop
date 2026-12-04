#include "Directory.h"

#include <QDir>
#include <QCoreApplication>

Directory::Directory(QObject *parent) : QObject(parent)
{
}

QStringList Directory::getFiles(const QString &path)
{
    QDir directory(
        QDir(QCoreApplication::applicationDirPath()).filePath(path)
    );

    return directory.entryList(
        QDir::Files,
        QDir::Name
    );
}

QStringList Directory::getDirectories(const QString &path)
{
    QDir directory(
        QDir(QCoreApplication::applicationDirPath()).filePath(path)
    );

    return directory.entryList(
        QDir::Dirs | QDir::NoDotAndDotDot,
        QDir::Name
    );
}
