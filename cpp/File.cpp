#include "File.h"

#include <QFile>
#include <QSaveFile>
#include <QDebug>
#include <QCoreApplication>
#include <QDir>
#include <QUrl>

File::File(QObject *parent) : QObject(parent)
{
}

QString File::readAllText(const QString &path)
{
    QFile file(QDir(QCoreApplication::applicationDirPath()).filePath(path));

    if (!file.open(QIODevice::ReadOnly)) {
        qWarning() << file.errorString();
        return {};
    }

    return QString::fromUtf8(file.readAll());
}

bool File::writeAllText(const QString &path, const QString &content)
{
    QSaveFile file(QDir(QCoreApplication::applicationDirPath()).filePath(path));

    if (!file.open(QIODevice::WriteOnly)) {
        qWarning() << file.errorString();
        return false;
    }

    QByteArray data = content.toUtf8();

    if (file.write(data) != data.size()) {
        file.cancelWriting();
        return false;
    }

    return file.commit();
}

QUrl File::getFileUrl(const QString &path)
{
    return QUrl::fromLocalFile(
        QDir(QCoreApplication::applicationDirPath())
            .absoluteFilePath(path)
    );
}