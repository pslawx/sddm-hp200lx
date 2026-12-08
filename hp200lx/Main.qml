import QtQuick 2.15
import QtQuick.Controls 2.15 as Controls
import SddmComponents 2.0 as Sddm

Rectangle {
    id: root
    width: 1024
    height: 768
    color: "#9EA88F"

    property color lcdBg: "#9EA88F"
    property color lcdPanel: "#8B967B"
    property color lcdFg: "#1E2418"
    property color lcdDim: "#4C5640"
    property string monoFont: "monospace"
    property string statusMsg: "READY - ENTER PASSWORD TO UNLOCK SYSTEM"

    Sddm.TextConstants { id: textConstants }

    Connections {
        target: sddm
        function onLoginSucceeded() {
            statusMsg = "AUTHENTICATION OK - LOADING DESKTOP..."
        }
        function onLoginFailed() {
            statusMsg = "ERROR: INVALID PASSWORD - TRY AGAIN"
            passwordInput.text = ""
            passwordInput.focus = true
        }
    }

    // Barra Superior do HP 200LX
    Rectangle {
        id: topBar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: 30
        color: lcdFg

        Text {
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.verticalCenter: parent.verticalCenter
            text: "HP 200LX SYSTEM MANAGER - DEBIAN KDE"
            color: lcdBg
            font.family: monoFont
            font.pixelSize: 13
            font.bold: true
        }

        Text {
            id: clockText
            anchors.right: parent.right
            anchors.rightMargin: 12
            anchors.verticalCenter: parent.verticalCenter
            color: lcdBg
            font.family: monoFont
            font.pixelSize: 13
            font.bold: true
            text: Qt.formatDateTime(new Date(), "dd-MMM-yyyy  HH:mm:ss")

            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: clockText.text = Qt.formatDateTime(new Date(), "dd-MMM-yyyy  HH:mm:ss")
            }
        }
    }

    // Janela Central Estilo DOS / System Manager
    Rectangle {
        id: dialogBox
        width: 560
        height: 310
        anchors.centerIn: parent
        color: lcdPanel
        border.color: lcdFg
        border.width: 2

        Rectangle {
            anchors.fill: parent
            anchors.margins: 4
            color: "transparent"
            border.color: lcdFg
            border.width: 1
        }

        Rectangle {
            id: dialogHeader
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 5
            height: 28
            color: lcdFg

            Text {
                anchors.centerIn: parent
                text: "[ USER AUTHENTICATION ]"
                color: lcdBg
                font.family: monoFont
                font.pixelSize: 13
                font.bold: true
            }
        }

        Column {
            anchors.top: dialogHeader.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 24
            spacing: 14

            // Linha de Usuário
            Row {
                spacing: 10
                Text {
                    width: 110
                    text: "USER ID :"
                    color: lcdFg
                    font.family: monoFont
                    font.pixelSize: 14
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                }
                Controls.ComboBox {
                    id: userCombo
                    width: 360
                    height: 30
                    model: userModel
                    textRole: "name"
                    currentIndex: userModel.lastIndex >= 0 ? userModel.lastIndex : 0
                    font.family: monoFont
                    font.pixelSize: 14

                    background: Rectangle {
                        color: lcdBg
                        border.color: lcdFg
                        border.width: 1
                    }
                }
            }

            // Linha de Senha
            Row {
                spacing: 10
                Text {
                    width: 110
                    text: "PASSWORD:"
                    color: lcdFg
                    font.family: monoFont
                    font.pixelSize: 14
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                }
                Controls.TextField {
                    id: passwordInput
                    width: 360
                    height: 30
                    echoMode: TextInput.Password
                    focus: true
                    color: lcdFg
                    font.family: monoFont
                    font.pixelSize: 14
                    selectedTextColor: lcdBg
                    selectionColor: lcdFg

                    background: Rectangle {
                        color: lcdBg
                        border.color: lcdFg
                        border.width: passwordInput.activeFocus ? 2 : 1
                    }

                    Keys.onReturnPressed: sddm.login(userCombo.currentText, passwordInput.text, sessionCombo.currentIndex)
                    Keys.onEnterPressed: sddm.login(userCombo.currentText, passwordInput.text, sessionCombo.currentIndex)
                }
            }

            // Linha de Sessão
            Row {
                spacing: 10
                Text {
                    width: 110
                    text: "SESSION :"
                    color: lcdFg
                    font.family: monoFont
                    font.pixelSize: 14
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                }
                Controls.ComboBox {
                    id: sessionCombo
                    width: 360
                    height: 30
                    model: sessionModel
                    textRole: "name"
                    currentIndex: sessionModel.lastIndex >= 0 ? sessionModel.lastIndex : 0
                    font.family: monoFont
                    font.pixelSize: 14

                    background: Rectangle {
                        color: lcdBg
                        border.color: lcdFg
                        border.width: 1
                    }
                }
            }

            // Linha de Status
            Rectangle {
                width: 480
                height: 28
                color: lcdBg
                border.color: lcdDim
                border.width: 1

                Text {
                    anchors.centerIn: parent
                    text: statusMsg
                    color: lcdFg
                    font.family: monoFont
                    font.pixelSize: 12
                    font.bold: true
                }
            }
        }
    }

    // Barra Inferior de Teclas de Função
    Row {
        id: fnBar
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 6
        spacing: 6

        Repeater {
            model: [
                { key: "F1", label: "LOGIN", action: "login" },
                { key: "F5", label: "CLEAR", action: "clear" },
                { key: "F9", label: "REBOOT", action: "reboot" },
                { key: "F10", label: "SHUTDOWN", action: "poweroff" }
            ]

            delegate: Rectangle {
                width: (fnBar.width - 18) / 4
                height: 28
                color: mouseArea.pressed ? lcdFg : lcdPanel
                border.color: lcdFg
                border.width: 1

                Text {
                    anchors.centerIn: parent
                    text: modelData.key + " " + modelData.label
                    color: mouseArea.pressed ? lcdBg : lcdFg
                    font.family: monoFont
                    font.pixelSize: 12
                    font.bold: true
                }

                MouseArea {
                    id: mouseArea
                    anchors.fill: parent
                    onClicked: {
                        if (modelData.action === "login") {
                            sddm.login(userCombo.currentText, passwordInput.text, sessionCombo.currentIndex)
                        } else if (modelData.action === "clear") {
                            passwordInput.text = ""
                            passwordInput.focus = true
                        } else if (modelData.action === "reboot") {
                            sddm.reboot()
                        } else if (modelData.action === "poweroff") {
                            sddm.powerOff()
                        }
                    }
                }
            }
        }
    }

    Shortcut { sequence: "F1"; onActivated: sddm.login(userCombo.currentText, passwordInput.text, sessionCombo.currentIndex) }
    Shortcut { sequence: "F5"; onActivated: { passwordInput.text = ""; passwordInput.focus = true } }
    Shortcut { sequence: "F9"; onActivated: sddm.reboot() }
    Shortcut { sequence: "F10"; onActivated: sddm.powerOff() }

    Component.onCompleted: passwordInput.focus = true
}
