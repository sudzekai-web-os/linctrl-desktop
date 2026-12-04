#include "ServerListModel.h"

ServerListModel::ServerListModel(QObject *parent)
    : QAbstractListModel(parent)
{
}

int ServerListModel::count() const
{
    return static_cast<int>(m_items.size());
}

int ServerListModel::rowCount(const QModelIndex &parent) const
{
    return parent.isValid() ? 0 : count();
}

QVariant ServerListModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.model() != this || index.column() != 0)
        return {};

    auto *item = get(index.row());
    if (!item)
        return {};

    if (role == ObjectRole)
        return QVariant::fromValue(item);

    const auto names = roleNames();
    const auto property = names.value(role);
    return property.isEmpty() ? QVariant() : item->property(property.constData());
}

QHash<int, QByteArray> ServerListModel::roleNames() const
{
    return {
        {ObjectRole, "modelObject"},
        {NameRole, "name"},
        {AddressRole, "address"},
        {IconRole, "icon"},
        {SessionRole, "session"},
        {PluginsRole, "plugins"}
    };
}

Server *ServerListModel::get(int index) const
{
    return index >= 0 && index < count() ? m_items.at(index) : nullptr;
}

void ServerListModel::observe(Server *item)
{
    connect(item, &Server::changed, this, [this, item]() {
        const int row = static_cast<int>(m_items.indexOf(item));
        if (row < 0)
            return;

        emit dataChanged(index(row, 0), index(row, 0));
        emit changed();
    });
}

Server *ServerListModel::append(const QJsonObject &json)
{
    auto *item = new Server(this);
    item->fromJson(json);
    observe(item);

    const int row = count();
    beginInsertRows(QModelIndex(), row, row);
    m_items.append(item);
    endInsertRows();
    emit countChanged();
    emit changed();
    return item;
}

bool ServerListModel::remove(int index)
{
    auto *item = get(index);
    if (!item)
        return false;

    beginRemoveRows(QModelIndex(), index, index);
    m_items.removeAt(index);
    endRemoveRows();
    disconnect(item, nullptr, this, nullptr);
    item->deleteLater();
    emit countChanged();
    emit changed();
    return true;
}

void ServerListModel::clear()
{
    if (!m_items.isEmpty())
        fromJson(QJsonArray());
}

QJsonArray ServerListModel::toJson() const
{
    QJsonArray json;
    for (const auto *item : m_items)
        json.append(item->toJson());
    return json;
}

void ServerListModel::fromJson(const QJsonArray &json)
{
    QList<Server*> items;
    for (const auto &value : json) {
        if (!value.isObject())
            continue;
        auto *item = new Server(this);
        item->fromJson(value.toObject());
        observe(item);
        items.append(item);
    }

    const int previousCount = count();
    beginResetModel();
    const auto previousItems = m_items;
    m_items = items;
    endResetModel();
    for (auto *item : previousItems) {
        disconnect(item, nullptr, this, nullptr);
        item->deleteLater();
    }
    if (previousCount != count())
        emit countChanged();
    emit changed();
}
