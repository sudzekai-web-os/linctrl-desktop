#pragma once

#include <QObject>
#include <QJsonObject>
#include <QString>
#include <QTimer>
#include <QtQml/qqmlregistration.h>
#include "theme/Theme.h"
#include "server/ServerListModel.h"

class AppData : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(Theme* theme READ theme CONSTANT)
    Q_PROPERTY(ServerListModel* servers READ servers CONSTANT)
    Q_PROPERTY(QString filePath READ filePath NOTIFY filePathChanged)
    Q_PROPERTY(QString lastError READ lastError NOTIFY lastErrorChanged)

public:
    explicit AppData(QObject *parent = nullptr);

    Theme *theme() const;
    ServerListModel *servers() const;
    QString filePath() const;
    QString lastError() const;

    Q_INVOKABLE bool load(const QString &path);
    Q_INVOKABLE bool save();
    Q_INVOKABLE bool saveAs(const QString &path);
    QJsonObject toJson() const;

signals:
    void changed();
    void filePathChanged();
    void lastErrorChanged();
    void saved();
    void errorOccurred(const QString &message);

private:
    void scheduleSave();
    bool writeFile(const QString &path);
    bool fail(const QString &message);
    void clearError();

    Theme *m_theme;
    ServerListModel *m_servers;
    QTimer m_saveTimer;
    QString m_filePath;
    QString m_lastError;
    bool m_loading = false;
    bool m_dirty = false;
};
