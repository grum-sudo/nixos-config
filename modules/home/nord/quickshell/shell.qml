import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts


ShellRoot {
    id: root

    // Nord Theme colors
    property color colBg: "#2e3440"
    property color colFg: "#d8dee9"
    property color colMuted: "#4c566a"
    property color colCyan: "#88c0d0"
    property color colPurple: "#b48ead"
    property color colRed: "#bf616a"
    property color colYellow: "#ebcb8b"
    property color colBlue: "#81a1c1"


    // Font

    property string fontFamily: "JetBrainsMono Nerd Font"
    property int fontSize: 14


    // System info properties

    property string kernelVersion: "Linux"
    property int cpuUsage: 0
    property int memUsage: 0
    property int diskUsage: 0
    property int volumeLevel: 0
    property int batteryLevel: 0
    property string activeWindow: "Window"
    property string currentLayout: "Tile"

    // CPU tracking

    property var lastCpuIdle: 0
    property var lastCpuTotal: 0


    // Processes...

    Process {
        id: kernelProc
        command: ["uname", "-r"]
        stdout: SplitParser { onRead: data => { if (data) kernelVersion = data.trim() } }
        Component.onCompleted: running = true

    }


    Process {
        id: batteryProc
        command: ["cat", "/sys/class/power_supply/BAT0/capacity"]
        stdout: SplitParser { 
            onRead: data => { if (data) batteryLevel = parseInt(data.trim()) } 

        }

        Component.onCompleted: running = true

    }


    Process {

        id: cpuProc

        command: ["sh", "-c", "head -1 /proc/stat"]

        stdout: SplitParser {

            onRead: data => {

                if (!data) return

                var parts = data.trim().split(/\s+/)

                var total = (parseInt(parts[1])||0) + (parseInt(parts[2])||0) + (parseInt(parts[3])||0) + (parseInt(parts[4])||0) + (parseInt(parts[5])||0) + (parseInt(parts[6])||0) + (parseInt(parts[7])||0)

                var idleTime = (parseInt(parts[4])||0) + (parseInt(parts[5])||0)

                if (lastCpuTotal > 0) {

                    var totalDiff = total - lastCpuTotal

                    var idleDiff = idleTime - lastCpuIdle

                    if (totalDiff > 0) cpuUsage = Math.round(100 * (totalDiff - idleDiff) / totalDiff)

                }

                lastCpuTotal = total; lastCpuIdle = idleTime

            }

        }

        Component.onCompleted: running = true

    }


    Process {

        id: memProc

        command: ["sh", "-c", "free | grep Mem"]

        stdout: SplitParser { onRead: data => { if (!data) return; var parts = data.trim().split(/\s+/); memUsage = Math.round(100 * parseInt(parts[2]) / parseInt(parts[1])) } }

        Component.onCompleted: running = true

    }


    Process {

        id: diskProc

        command: ["sh", "-c", "df / | tail -1"]

        stdout: SplitParser { onRead: data => { if (!data) return; var parts = data.trim().split(/\s+/); diskUsage = parseInt((parts[4] || "0%").replace('%', '')) } }

        Component.onCompleted: running = true

    }


    Process {

        id: volProc

        command: ["wpctl", "get-volume", "@DEFAULT_AUDIO_SINK@"]

        stdout: SplitParser { onRead: data => { if (!data) return; var m = data.match(/Volume:\s*([\d.]+)/); if (m) volumeLevel = Math.round(parseFloat(m[1]) * 100) } }

        Component.onCompleted: running = true

    }


    Process {

        id: windowProc

        command: ["sh", "-c", "hyprctl activewindow -j | jq -r '.title // empty'"]

        stdout: SplitParser { onRead: data => { if (data && data.trim()) activeWindow = data.trim() } }

        Component.onCompleted: running = true

    }


    Process {

        id: layoutProc

        command: ["sh", "-c", "hyprctl activewindow -j | jq -r 'if .floating then \"Floating\" elif .fullscreen == 1 then \"Fullscreen\" else \"Tiled\" end'"]

        stdout: SplitParser { onRead: data => { if (data && data.trim()) currentLayout = data.trim() } }

        Component.onCompleted: running = true

    }


    Timer { 

        interval: 2000; running: true; repeat: true; 

        onTriggered: { 

            cpuProc.running = true; 

            memProc.running = true; 

            diskProc.running = true; 

            volProc.running = true; 

            batteryProc.running = true; 

        } 

    }

    

    Connections { target: Hyprland; function onRawEvent(e) { windowProc.running = true; layoutProc.running = true } }

    Timer { interval: 200; running: true; repeat: true; onTriggered: { windowProc.running = true; layoutProc.running = true } }


    Variants {

        model: Quickshell.screens

        PanelWindow {

            property var modelData

            screen: modelData

            anchors { top: true; left: true; right: true }

            implicitHeight: 30

            color: root.colBg


            Rectangle {

                anchors.fill: parent

                color: root.colBg

                RowLayout {

                    anchors.fill: parent

                    spacing: 0

                    Item { width: 8 }


                    Repeater {

                        model: 9

                        Rectangle {

                            Layout.preferredWidth: 20; Layout.preferredHeight: parent.height; color: "transparent"

                            property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)

                            Text { text: index + 1; color: isActive ? root.colCyan : root.colMuted; font.pixelSize: root.fontSize; font.family: root.fontFamily; anchors.centerIn: parent }

                            Rectangle { width: 20; height: 3; color: isActive ? root.colPurple : "transparent"; anchors.bottom: parent.bottom }

                            MouseArea { anchors.fill: parent; onClicked: Hyprland.dispatch("workspace " + (index + 1)) }

                        }

                    }


                    Item { Layout.fillWidth: true }


                    Text { text: "CPU: " + cpuUsage + "%"; color: root.colYellow; font.pixelSize: root.fontSize; font.family: root.fontFamily; Layout.rightMargin: 8 }

                    Rectangle { Layout.preferredWidth: 1; Layout.preferredHeight: 16; color: root.colMuted; Layout.margins: 8 }

                    

                    Text { text: "Mem: " + memUsage + "%"; color: root.colCyan; font.pixelSize: root.fontSize; font.family: root.fontFamily; Layout.rightMargin: 8 }

                    Rectangle { Layout.preferredWidth: 1; Layout.preferredHeight: 16; color: root.colMuted; Layout.margins: 8 }

                    

                    Text { text: "Disk: " + diskUsage + "%"; color: root.colBlue; font.pixelSize: root.fontSize; font.family: root.fontFamily; Layout.rightMargin: 8 }

                    Rectangle { Layout.preferredWidth: 1; Layout.preferredHeight: 16; color: root.colMuted; Layout.margins: 8 }

                    

                    Text { text: "Vol: " + volumeLevel + "%"; color: root.colPurple; font.pixelSize: root.fontSize; font.family: root.fontFamily; Layout.rightMargin: 8 }

                    Rectangle { Layout.preferredWidth: 1; Layout.preferredHeight: 16; color: root.colMuted; Layout.margins: 8 }


                    Text { 

                        text: "Bat: " + batteryLevel + "%"

                        color: batteryLevel < 20 ? root.colRed : root.colCyan 

                        font.pixelSize: root.fontSize

                        font.family: root.fontFamily

                        Layout.rightMargin: 8 

                    }

                    Rectangle { Layout.preferredWidth: 1; Layout.preferredHeight: 16; color: root.colMuted; Layout.margins: 8 }

                    

                    Text {

                        id: clockText

                        // Updated to 12-hour format with AM/PM

                        text: Qt.formatDateTime(new Date(), "hh:mm AP")

                        color: root.colCyan

                        font.pixelSize: root.fontSize

                        font.family: root.fontFamily

                        Layout.rightMargin: 8

                        Timer { 

                            interval: 1000; running: true; repeat: true; 

                            onTriggered: clockText.text = Qt.formatDateTime(new Date(), "hh:mm AP") 

                        }

                    }

                    Item { width: 8 }

                }

            }

        }

    }

} 
