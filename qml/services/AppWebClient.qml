import QtQuick

QtObject {
    id: root

    property string jwt

    function get(address, callback) {
        request("GET", address, null, callback);
    }

    function post(address, body, callback) {
        request("POST", address, body, callback);
    }

    function request(method, address, body, callback) {
        let xhr = new XMLHttpRequest();

        if (!/^https?:\/\//i.test(address)) {
            address = "http://" + address;
        }
        
        xhr.open(method, address, true);

        xhr.setRequestHeader("Content-Type", "application/json");
        xhr.setRequestHeader("Accept", "application/json");

        if (root.jwt.length > 0) {
            xhr.setRequestHeader("Authorization", "Bearer " + root.jwt);
        }

        xhr.onreadystatechange = function () {
            if (xhr.readyState !== XMLHttpRequest.DONE)
                return;

            let data;

            try {
                data = JSON.parse(xhr.responseText);
            } catch (error) {
                data = xhr.responseText;
            }

            if (callback) {
                data.status = xhr.status

                callback(data);
            }
        };

        xhr.send(body !== null ? JSON.stringify(body) : null);
    }
}
