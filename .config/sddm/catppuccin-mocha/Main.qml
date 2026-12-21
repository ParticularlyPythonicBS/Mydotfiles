import QtQuick 2.15
import SddmComponents 2.0

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: "#1e1e2e"

    property string fontName: config.font ? config.font : "JetBrainsMono Nerd Font"
    property int sessionIndex: sessionBox.index

    TextConstants { id: textConstants }

    Connections {
        target: sddm

        function onLoginSucceeded() {
            errorMessage.color = "#a6e3a1"
            errorMessage.text = textConstants.loginSucceeded
        }

        function onLoginFailed() {
            passwordInput.text = ""
            passwordInput.forceActiveFocus()
            errorMessage.color = "#f38ba8"
            errorMessage.text = textConstants.loginFailed
        }

        function onInformationMessage(message) {
            errorMessage.color = "#fab387"
            errorMessage.text = message
        }
    }

    Image {
        id: wallpaper
        anchors.fill: parent
        source: (height > width) ? "background_v.jpg" : (config.background ? config.background : "background.jpg")
        fillMode: Image.PreserveAspectCrop
        smooth: true
    }

    Rectangle {
        anchors.fill: parent
        color: "#11111b"
        opacity: 0.35
    }

    // Login UI only on the primary display (keeps vertical DP-4 clean)
    Item {
        anchors.fill: parent
        visible: typeof primaryScreen === "undefined" ? true : primaryScreen

        // Clock & Date
        Column {
            id: clockColumn
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: loginCard.top
            anchors.bottomMargin: 36
            spacing: 6

            Text {
                id: timeText
                anchors.horizontalCenter: parent.horizontalCenter
                color: "#cdd6f4"
                font.family: root.fontName
                font.pixelSize: 64
                font.weight: Font.DemiBold
                text: Qt.formatTime(new Date(), "HH:mm")
            }

            Text {
                id: dateText
                anchors.horizontalCenter: parent.horizontalCenter
                color: "#a6adc8"
                font.family: root.fontName
                font.pixelSize: 18
                text: Qt.formatDate(new Date(), "dddd, MMM dd")
            }

            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: {
                    var now = new Date()
                    timeText.text = Qt.formatTime(now, "HH:mm")
                    dateText.text = Qt.formatDate(now, "dddd, MMM dd")
                }
            }
        }

        // Login Card
        Rectangle {
            id: loginCard
            anchors.centerIn: parent
            anchors.verticalCenterOffset: 40
            width: 390
            height: cardContent.implicitHeight + 56
            radius: 14
            color: "#e61e1e2e"
            border.width: 2
            border.color: "#b4befe"

            Column {
                id: cardContent
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.margins: 28
                spacing: 14

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    color: "#cdd6f4"
                    font.family: root.fontName
                    font.pixelSize: 18
                    font.weight: Font.Medium
                    text: sddm.hostName
                }

                // Username
                Column {
                    width: parent.width
                    spacing: 6

                    Text {
                        text: textConstants.userName
                        color: "#a6adc8"
                        font.family: root.fontName
                        font.pixelSize: 12
                    }

                    TextBox {
                        id: userInput
                        width: parent.width
                        height: 38
                        text: userModel.lastUser
                        font.family: root.fontName
                        font.pixelSize: 14
                        color: "#313244"
                        textColor: "#cdd6f4"
                        borderColor: "#45475a"
                        focusColor: "#89b4fa"
                        hoverColor: "#585b70"

                        KeyNavigation.tab: passwordInput
                        KeyNavigation.backtab: sessionBox

                        Keys.onReturnPressed: sddm.login(userInput.text, passwordInput.text, sessionIndex)
                        Keys.onEnterPressed: sddm.login(userInput.text, passwordInput.text, sessionIndex)
                    }
                }

                // Password
                Column {
                    width: parent.width
                    spacing: 6

                    Text {
                        text: textConstants.password
                        color: "#a6adc8"
                        font.family: root.fontName
                        font.pixelSize: 12
                    }

                    PasswordBox {
                        id: passwordInput
                        width: parent.width
                        height: 38
                        font.family: root.fontName
                        font.pixelSize: 14
                        color: "#313244"
                        textColor: "#cdd6f4"
                        borderColor: "#45475a"
                        focusColor: "#89b4fa"
                        hoverColor: "#585b70"

                        KeyNavigation.tab: loginButton
                        KeyNavigation.backtab: userInput

                        Keys.onReturnPressed: sddm.login(userInput.text, passwordInput.text, sessionIndex)
                        Keys.onEnterPressed: sddm.login(userInput.text, passwordInput.text, sessionIndex)
                    }
                }

                // Status / error message
                Text {
                    id: errorMessage
                    width: parent.width
                    horizontalAlignment: Text.AlignHCenter
                    color: "#f38ba8"
                    font.family: root.fontName
                    font.pixelSize: 12
                    wrapMode: Text.WordWrap
                    visible: text.length > 0
                    text: ""
                }

                // Sign-in button
                Button {
                    id: loginButton
                    width: parent.width
                    height: 38
                    text: textConstants.login
                    font.family: root.fontName
                    font.pixelSize: 14
                    color: "#89b4fa"
                    activeColor: "#b4befe"
                    pressedColor: "#74c7ec"
                    textColor: "#11111b"

                    KeyNavigation.tab: sessionBox
                    KeyNavigation.backtab: passwordInput

                    onClicked: sddm.login(userInput.text, passwordInput.text, sessionIndex)
                }

                // Session picker
                Row {
                    width: parent.width
                    spacing: 10
                    z: 100

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        text: textConstants.session
                        color: "#a6adc8"
                        font.family: root.fontName
                        font.pixelSize: 12
                    }

                    ComboBox {
                        id: sessionBox
                        width: parent.width - 70
                        height: 32
                        font.family: root.fontName
                        font.pixelSize: 13
                        color: "#313244"
                        textColor: "#cdd6f4"
                        borderColor: "#45475a"
                        focusColor: "#89b4fa"
                        hoverColor: "#585b70"
                        model: sessionModel
                        index: sessionModel.lastIndex

                        KeyNavigation.tab: userInput
                        KeyNavigation.backtab: loginButton
                    }
                }
            }
        }

        // Bottom power actions
        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 32
            spacing: 14

            Button {
                width: 104
                height: 34
                text: textConstants.suspend
                font.family: root.fontName
                font.pixelSize: 12
                color: "#313244"
                activeColor: "#45475a"
                pressedColor: "#585b70"
                textColor: "#cdd6f4"
                visible: sddm.canSuspend
                onClicked: sddm.suspend()
            }

            Button {
                width: 104
                height: 34
                text: textConstants.reboot
                font.family: root.fontName
                font.pixelSize: 12
                color: "#313244"
                activeColor: "#45475a"
                pressedColor: "#585b70"
                textColor: "#f9e2af"
                visible: sddm.canReboot
                onClicked: sddm.reboot()
            }

            Button {
                width: 104
                height: 34
                text: textConstants.shutdown
                font.family: root.fontName
                font.pixelSize: 12
                color: "#313244"
                activeColor: "#45475a"
                pressedColor: "#585b70"
                textColor: "#f38ba8"
                visible: sddm.canPowerOff
                onClicked: sddm.powerOff()
            }
        }
    }

    Component.onCompleted: {
        if (userInput.text === "")
            userInput.forceActiveFocus()
        else
            passwordInput.forceActiveFocus()
    }
}
