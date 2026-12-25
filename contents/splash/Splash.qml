// SPDX-License-Identifier: GPL-3.0-only
import QtQuick
import org.kde.kirigami as Kirigami

Rectangle {
    id: root
    property int stage: 0
    readonly property bool motion: Kirigami.Units.longDuration > 1
    readonly property real unit: Math.min(width / 1600, height / 900)
    color: "#080b19"
    clip: true
    Item {
        width: Math.max(root.width, root.height * 1672 / 941)
        height: width * 941 / 1672
        x: (root.width-width)*0.54
        y: (root.height-height)*0.42
        Image { anchors.fill: parent; source: "space.png"; smooth: true }
        Item {
            id: light
            anchors.fill: parent
            property real pulse: 0.52
            SequentialAnimation on pulse {
                running: root.motion
                loops: Animation.Infinite
                NumberAnimation { from: 0; to: 1; duration: 680; easing.type: Easing.InOutSine }
                NumberAnimation { from: 1; to: 0; duration: 1260; easing.type: Easing.InOutSine }
                PauseAnimation { duration: 130 }
            }
            component Glow : Image {
                x: light.width * 720 / 1672
                y: light.height * 216 / 941
                width: light.width * 432 / 1672
                height: light.height * 368 / 941
                smooth: true
            }
            Glow { source: "dim.png"; opacity: 0.88 * (1 - light.pulse) }
            Glow { source: "bloom.png"; opacity: 0.86 * light.pulse * light.pulse }
            Glow { source: "rim.png"; opacity: 0.90 * light.pulse }
            Image { anchors.fill: parent; source: "visor.svg"; opacity: light.pulse }
        }
    }
    Column {
        id: block
        x: root.width*0.085
        y: root.height*0.47-height/2
        spacing: 18*root.unit
        opacity: root.stage >= 6 ? 0 : 1
        Behavior on opacity { NumberAnimation { duration: root.motion ? 300 : 0 } }
        Text {
            text: "O R B I T A L    /    0 1"
            color: "#89ebda"
            font.pixelSize: Math.max(9,16*root.unit)
            font.bold: true
        }
        Text {
            id: name
            text: "AURORA"
            color: "#f5f3ff"
            font.pixelSize: Math.max(18,81*root.unit)
            font.letterSpacing: 6*root.unit
            font.weight: Font.Black
        }
        Row {
            spacing: 6*root.unit
            Repeater {
                model: 6
                Rectangle {
                    id: segment
                    required property int index
                    width: (name.width-30*root.unit)/6
                    height: Math.max(2,4*root.unit)
                    color: index < root.stage ? "#89ebda" : "#45465e"
                    Behavior on color { ColorAnimation { duration: root.motion ? 220 : 0 } }
                    SequentialAnimation on opacity {
                        running: root.motion && index === root.stage
                        loops: Animation.Infinite
                        onStopped: segment.opacity = 1
                        NumberAnimation { to: 0.35; duration: 480 }
                        NumberAnimation { to: 1; duration: 480 }
                    }
                }
            }
        }
    }
}
