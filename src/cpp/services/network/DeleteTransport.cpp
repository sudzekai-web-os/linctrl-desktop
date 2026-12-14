#include "DeleteTransport.h"

#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QQmlEngine>

DeleteTransport::~DeleteTransport()
{
    for (int id : m_pending.keys())
        cancel(id);
}

int DeleteTransport::send(const QUrl &url, const QString &json,
                          const QString &token, QJSValue callback)
{
    QNetworkRequest request(url);
    request.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");
    request.setRawHeader("Accept", "application/json");
    request.setAttribute(QNetworkRequest::RedirectPolicyAttribute, QNetworkRequest::ManualRedirectPolicy);
    if (!token.isEmpty())
        request.setRawHeader("Authorization", "Bearer " + token.toUtf8());

    auto *reply = qmlEngine(this)->networkAccessManager()->sendCustomRequest(request, "DELETE", json.toUtf8());
    const int id = ++m_nextId;
    m_pending.insert(id, reply);
    connect(reply, &QNetworkReply::finished, reply, &QObject::deleteLater);
    connect(reply, &QNetworkReply::finished, this, [this, id, callback]() {
        auto *finished = m_pending.take(id);
        if (!finished)
            return;
        const int status = finished->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
        callback.call({status, QString::fromUtf8(finished->readAll())});
    });
    return id;
}

void DeleteTransport::cancel(int id)
{
    if (auto *reply = m_pending.take(id))
        reply->abort();
}
