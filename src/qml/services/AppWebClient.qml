import QtQuick

QtObject {
    id: root

    property string jwt
    property var server: null

    function get(address, callback) {
        return request("GET", address, null, callback);
    }

    function post(address, body, callback) {
        return request("POST", address, body, callback);
    }

    function request(method, address, body, callback) {
        let xhr = new XMLHttpRequest();
        const requestServer = root.server;
        const requestToken = root.jwt;
        const serverAddress = requestServer?.address;

        if (!/^https?:\/\//i.test(address)) {
            address = "http://" + address;
        }

        xhr.open(method, address, true);

        xhr.setRequestHeader("Content-Type", "application/json");
        xhr.setRequestHeader("Accept", "application/json");

        if (requestToken.length > 0) {
            xhr.setRequestHeader("Authorization", "Bearer " + requestToken);
        }

        xhr.onreadystatechange = function () {
            if (xhr.readyState !== XMLHttpRequest.DONE)
                return;

            if (xhr.status === 401 && requestToken && requestServer
                && requestServer === root.server && requestServer.address === serverAddress
                && requestServer.session.jwt === requestToken) {
                requestServer.session.username = "";
                requestServer.session.role = "";
                requestServer.session.jwt = "";
                return;
            }

            if (xhr.status === 204) {
                if (callback) callback({success: true, data: null, status: 204});
                return;
            }

            let data;

            try {
                data = JSON.parse(xhr.responseText);
            } catch (error) {
                data = xhr.responseText;
            }

            if (callback) {
                if (!data || typeof data !== "object") {
                    data = {success: false, error: {message: String(data || "Ошибка запроса")}};
                }
                data.status = xhr.status;

                callback(data);
            }
        };

        xhr.send(body !== null ? JSON.stringify(body) : null);
        return { abort: function() { xhr.onreadystatechange = null; xhr.abort(); } };
    }
}
