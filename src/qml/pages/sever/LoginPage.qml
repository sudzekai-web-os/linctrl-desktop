import QtQuick
import QtQuick.Layouts
import "../../elements"
import "../../styles"
import "../../services"

AppContent {
    id: root

    AppWebClient {
        id: webClient
    }

    property string name
    property string address

    signal login(string jwt, string username, string role)

    property bool loading: false
    property string error: ""
    AppCard {
        anchors.centerIn: parent
        width: 300

        ColumnLayout {
            spacing: 5
            anchors.fill: parent

            AppHeading {
                Layout.alignment: Qt.AlignCenter
                text: root.name
                font.weight: Font.Bold
            }

            AppSubHeading {
                Layout.alignment: Qt.AlignCenter
                text: "Вход"
                font.weight: Font.DemiBold
                Layout.bottomMargin: 10
            }

            AppTextInput {
                id: usernameInput
                Layout.fillWidth: true
                placeholderText: "Имя пользователя"
                enabled: !root.loading
            }

            AppTextInput {
                id: passwordInput
                Layout.fillWidth: true
                placeholderText: "Пароль"
                echoMode: TextInput.Password
                enabled: !root.loading
            }

            AppText {
                Layout.maximumWidth: parent.width
                Layout.fillWidth: true
                elementStyle: Styles.currentTheme.text.danger
                visible: root.error != ""
                text: root.error
            }

            AppSeparator {
                Layout.preferredWidth: parent.width - 20
                Layout.alignment: Qt.AlignCenter
                Layout.topMargin: 5
                Layout.bottomMargin: 5
                enabled: !root.loading
            }

            AppButton {
                Layout.fillWidth: true
                elementStyle: Styles.currentTheme.button.primary
                text: "Войти"

                enabled: !root.loading

                onClicked: {
                    root.error = "";
                    root.loading = true;

                    webClient.post(root.address + "/auth/login", {
                        username: usernameInput.text,
                        password: passwordInput.text
                    }, resp => {
                        root.loading = false;

                        if (resp.success && resp.data?.token) {
                            let role = resp.data.roleId === 1 ? "Administrator"
                                : resp.data.roleId === 3 ? "Manager"
                                : "Viewer"
                            root.login(resp.data.token, resp.data.username, role);
                        } else {
                            root.error = resp.error?.message ?? `Ошибка авторизации: ${resp.status}`;
                        }
                    });
                }
            }
        }
    }
}
