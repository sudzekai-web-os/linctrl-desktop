#pragma once

#include <QAbstractListModel>
#include <QJsonArray>
#include <QList>
#include <QtQml/qqmlregistration.h>
#include "Server.h"

class ServerListModel : public QAbstractListModel
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("This model is owned by AppData or Server")
    Q_PROPERTY(int count READ count NOTIFY countChanged)

public:
    enum Role
    {
        ObjectRole = Qt::UserRole + 1,
        NameRole,
        AddressRole,
        IconRole,
        SessionRole,
        PluginsRole
    };
    Q_ENUM(Role)

    explicit ServerListModel(QObject *parent = nullptr);
    int count() const;
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE Server *get(int index) const;
    Q_INVOKABLE Server *append(const QJsonObject &json = QJsonObject());
    Q_INVOKABLE bool remove(int index);
    Q_INVOKABLE void clear();

    QJsonArray toJson() const;
    void fromJson(const QJsonArray &json);

signals:
    void countChanged();
    void changed();

private:
    void observe(Server *item);
    QList<Server*> m_items;
};
