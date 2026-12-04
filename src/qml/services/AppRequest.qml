import QtQuick

// Request state for one consumer; HTTP and session handling belong to AppWebClient.
QtObject {
    id: root
    property var webClient: null
    readonly property var server: webClient?.server ?? null
    readonly property string address: server?.address ?? ""
    readonly property string token: webClient?.jwt ?? ""
    readonly property string username: server?.session.username ?? ""
    readonly property bool administrator: server?.session.role === "Administrator"
    property bool busy: false
    property string error: ""
    property var pending: null
    property var failure: null
    property int generation: 0

    onWebClientChanged: cancel()
    onServerChanged: cancel()
    onAddressChanged: cancel()
    onTokenChanged: cancel()
    Component.onDestruction: cancel()

    property Timer deadline: Timer {
        interval: 30000
        onTriggered: {
            const callback = root.failure;
            root.cancel();
            root.error = "Сервер не ответил вовремя. Повторите запрос.";
            if (callback) callback(root.error);
        }
    }

    function cancel() {
        generation++;
        deadline.stop();
        if (pending) pending.abort();
        pending = null;
        failure = null;
        busy = false;
    }

    function send(method, path, body, completed, failed) {
        cancel();
        error = "";
        if (!webClient || !server || !token) {
            error = "Войдите на сервер.";
            if (failed) failed(error);
            return;
        }
        const ticket = generation;
        failure = failed;
        busy = true;
        deadline.start();
        try {
            const handle = webClient.request(method, address.replace(/\/+$/, "") + path, body, response => {
                if (ticket !== root.generation) return;
                root.deadline.stop();
                root.pending = null;
                root.failure = null;
                root.busy = false;
                if (response.status < 200 || response.status >= 300 || response.success !== true) {
                    root.error = response?.error?.message || response?.message || "Ошибка запроса (HTTP " + response.status + ").";
                    if (failed) failed(root.error);
                    return;
                }
                if (completed) completed(response.data);
            });
            if (busy && ticket === generation) pending = handle;
        } catch (e) {
            cancel();
            error = "Не удалось отправить запрос: " + e.message;
            if (failed) failed(error);
        }
    }
}
