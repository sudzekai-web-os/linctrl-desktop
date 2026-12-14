import QtQuick
import linctrl_desktop

QtObject {
    id: root

    property string jwt
    property var server: null
    readonly property DeleteTransport deletes: DeleteTransport {}

    function get(address, callback) {
        return request("GET", address, null, callback);
    }

    function post(address, body, callback) {
        return request("POST", address, body, callback);
    }

    function request(method, address, body, callback) {
        const requestServer = root.server;
        const requestToken = root.jwt;
        const serverAddress = requestServer?.address;

        if (!/^https?:\/\//i.test(address)) {
            address = "http://" + address;
        }

        function finish(status, responseText) {
            if (status === 401 && requestToken && requestServer
                && requestServer === root.server && requestServer.address === serverAddress
                && requestServer.session.jwt === requestToken) {
                requestServer.session.username = "";
                requestServer.session.role = "";
                requestServer.session.jwt = "";
                return;
            }

            if (status === 204) {
                if (callback) callback({success: true, data: null, status: 204});
                return;
            }

            let data;

            try {
                data = JSON.parse(responseText);
            } catch (error) {
                data = responseText;
            }

            if (callback) {
                if (!data || typeof data !== "object") {
                    data = {success: false, error: {message: String(data || "Ошибка запроса")}};
                }
                data.status = status;

                callback(data);
            }
        }

        const json = body == null ? null : JSON.stringify(body);
        // Qt's XMLHttpRequest discards the payload of DELETE requests.
        if (method === "DELETE" && json !== null) {
            const id = root.deletes.send(address, json, requestToken, finish);
            return { abort: function() { root.deletes.cancel(id); } };
        }

        const xhr = new XMLHttpRequest();
        xhr.open(method, address, true);
        xhr.setRequestHeader("Content-Type", "application/json");
        xhr.setRequestHeader("Accept", "application/json");
        if (requestToken.length > 0)
            xhr.setRequestHeader("Authorization", "Bearer " + requestToken);
        xhr.onreadystatechange = function () {
            if (xhr.readyState === XMLHttpRequest.DONE)
                finish(xhr.status, xhr.responseText);
        };
        xhr.send(json);
        return { abort: function() { xhr.onreadystatechange = null; xhr.abort(); } };
    }
}
