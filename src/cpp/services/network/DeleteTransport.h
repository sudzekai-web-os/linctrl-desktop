#pragma once

#include <QHash>
#include <QJSValue>
#include <QObject>
#include <QUrl>
#include <QtQml/qqmlregistration.h>

class DeleteTransport : public QObject
{
    Q_OBJECT
    QML_ELEMENT

public:
    using QObject::QObject;
    ~DeleteTransport() override;
    Q_INVOKABLE int send(const QUrl &url, const QString &json,
                         const QString &token, QJSValue callback);
    Q_INVOKABLE void cancel(int id);

private:
    int m_nextId = 0;
    QHash<int, class QNetworkReply *> m_pending;
};
