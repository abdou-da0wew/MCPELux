import QtQuick 2.9

import QtQuick.Layouts 1.2
import QtQuick.Window 2.2
import QtQuick.Dialogs 1.2
import QtQuick.Controls.Styles 1.4
import io.mrarm.mcpelauncher 1.0
import "ThemedControls"

Item {
    signal started
    signal finished
    signal error

    property VersionManager versionManager
    property bool extractingApk: false
    property var progressBar: null
    property alias task: apkExtractionTask
    property bool allowIncompatible: false
    property bool trialMode: launcherSettings.trialMode

    id: root

    FileDialog {
        id: apkPicker
        title: "MCPELux - Select Minecraft APK"
        nameFilters: ["Android package files (*.apk *.zip)", "All files (*)"]
        selectMultiple: true

        onAccepted: {
            if (!apkExtractionTask.setSourceUrls(fileUrls)) {
                apkExtractionMessageDialog.text = "Invalid file URL"
                apkExtractionMessageDialog.open()
                return
            }
            console.log("Extracting " + apkExtractionTask.sources.join(','))
            extractingApk = true
            root.started()
            apkExtractionTask.start()
        }
    }

    ApkExtractionTask {
        id: apkExtractionTask
        versionManager: root.versionManager

        onProgress: function (val) {
            root.progressBar.indeterminate = false
            root.progressBar.value = val
        }

        onFinished: function () {
            root.finished()
            extractingApk = false
        }

        onError: function (err) {
            extractingApk = false
            apkExtractionMessageDialog.text = qsTr("MCPELux: The APK is not compatible with this system.<br/>Make sure you are using a valid Minecraft Bedrock APK (arm64-v8a or x86_64).<br/>Details:<br/>%1").arg(err)
            apkExtractionMessageDialog.open()
            root.error()
        }

        allowIncompatible: root.allowIncompatible
        // MCPELux: All Minecraft packages always allowed - no trial mode restriction
        allowedPackages: ["com.mojang.minecraftpe", "com.mojang.minecrafttrialpe", "com.mojang.minecraftedu"]
    }

    MessageDialog {
        id: apkExtractionMessageDialog
        title: "Apk extraction"
    }

    function pickFile() {
        apkPicker.open()
    }
}
