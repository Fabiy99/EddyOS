/* Diashow während der Installation. Lizenz: GPL-3.0-or-later */
import QtQuick 2.15
import calamares.slideshow 1.0

Presentation {
    id: presentation

    Timer {
        interval: 9000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    component EddySlide: Slide {
        property string heading
        property string body
        anchors.fill: parent
        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#0b0f17" }
                GradientStop { position: 1.0; color: "#16213a" }
            }
        }
        Image {
            id: logo
            source: "logo.png"
            width: 96; height: 96
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: title.top
            anchors.bottomMargin: 24
        }
        Text {
            id: title
            text: heading
            color: "#e8ecf4"
            font.pixelSize: 30
            font.bold: true
            anchors.centerIn: parent
        }
        Text {
            text: body
            color: "#aab4c8"
            font.pixelSize: 17
            width: parent.width * 0.7
            wrapMode: Text.WordWrap
            horizontalAlignment: Text.AlignHCenter
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: title.bottom
            anchors.topMargin: 16
        }
    }

    EddySlide {
        heading: qsTr("Willkommen bei EddyOS")
        body: qsTr("EddyOS wird jetzt installiert. Das dauert meist nur ein paar Minuten.")
    }
    EddySlide {
        heading: qsTr("Schnell wie CachyOS")
        body: qsTr("Der CachyOS-Kernel sorgt für flüssiges Spielen und schnelle Reaktionen.")
    }
    EddySlide {
        heading: qsTr("Kein Terminal nötig")
        body: qsTr("Apps, Updates und Treiber erledigst du später bequem in den Einstellungen.")
    }

    function onActivate() { presentation.currentSlide = 0 }
    function onLeave() {}
}
