import QtCore
import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts

import org.tal.hyperdeck
import org.tal.camera
import org.tal.webpresenter

ApplicationWindow {
    width: 800
    height: 480
    visible: true
    title: qsTr("HyperDeck API Tester")

    CameraApi {
        id: caa
        hostname: "192.168.0.141"

        CameraSystemApi {
            id: csa

            onSystemFormatGetErrorOccurred: (type, error) => {
                                                console.debug("Error getting video format", type, error)
                                            }

            onSystemCodecFormatGetFinished: (summary) => {
                                                console.debug(summary)
                                                console.debug("onSystemCodecFormatGetFinished:", summary.getCodecValue, summary.getContainerValue )
                                            }

            onSystemFormatGetFinished: (summary) => {
                                           console.debug(summary)
                                           console.debug("onSystemFormatGetFinished:", summary.getNameValue)
                                       }

            onSystemCodecFormatGetErrorOccurred: (type, error) => {
                                                     console.debug("Error getting codec format", type, error)
                                                 }

        }

        CameraLensApi {
            id: cla

            onLensFocusDoAutoFocusPutErrorOccurred: (type, error) => { console.debug("AutoFocus failed", type, error) }
            onLensFocusDoAutoFocusPutFinished: () => {
                                                   console.debug("AutoFocused")
                                                   cla.lensFocusGet()
                                               }

            onLensFocusPutErrorOccurred: (type, error) => { console.debug("Focus failed", type, error) }
            onLensFocusPutFinished: console.debug("Focused")

            onLensFocusGetFinished: (f) => {
                                        console.debug("Focus:", f.getNormalisedValue)
                                    }

            onLensZoomGetFinished: (z) => {
                                       console.debug("Zoom:", z.getNormalisedValue)
                                   }
            onLensIrisGetFinished: (z) => {
                                       console.debug("Iris:", z.getNormalisedValue)
                                   }

            onZoomChanged: console.debug("ZoomC", zoom)
            onFocusChanged: console.debug("FocusC", focus)
            onIrisChanged: console.debug("IrisC", iris)
        }

        CameraTransportApi {
            id: cta

            onTransports0RecordPutFinished: console.debug("Record")
            onTransports0RecordPutErrorOccurred: console.debug("Record error")

        }

        CameraVideoApi {
            id: cva

            onVideoIsoGetFinished: (z) => { console.debug("ISO", z.getIsoValue) }
        }

    }

    HyperdeckApi {
        id: hdd
        hostname: "192.168.0.233"
        Component.onCompleted: {

        }
        onConnectionError: {
            console.debug("Error connecting")
        }

        HyperdeckSystem {
            id: hdSystem

            function onSystemCodecFormatGetFinished(summary) {
                console.debug(summary)
                console.debug("onSystemCodecFormatGetFinished:", summary.getCodecValue, summary.getContainerValue )
            }

            function onSystemCodecFormatGetErrorOccurred(type, error) {
                console.debug("Error getting codec format",type,error)
            }

            function onSystemUptimeGetFinished(summary) {
                console.debug("systemUptimeGetFinished", summary.getUptimeSecondsValue)
            }

            function onSystemSupportedCodecFormatsGetFinished(summary) {
                console.debug("onSystemSupportedCodecFormatsGetFinished")
                var c=summary.getCodecsValue;
                console.debug(c, c.length)
            }
            function onSystemSupportedCodecFormatsGetErrorOccurred(type, error) {
                console.debug("Error getting codec format",type,error)
            }

        }

        HyperdeckTransport {
            id: hdTransport

            function onTransports0RecordPostFinished() {
                console.debug("Recording...")
            }

            function onTransports0RecordPostErrorOccurred(e,s) {
                console.debug("Recording failed", e, s)
            }

            function onTransports0StopGetFinished(s) {
                console.debug("Stopped:", s)
            }

            function onTransports0StopPostFinished() {
                console.debug("Stopped")
            }
        }

        HyperdeckNAS {
            id: hdNas
        }

        HyperdeckMedia {
            id: hdm

            onActiveChanged: {
                console.debug("MEDIA", getActiveDevice(), getActiveWorkingset())
            }

            onWorkingsetChanged: {
                let ws=getWorkingset(getActiveWorkingset());

                console.debug(ws.remainingRecordTime)
            }
        }

        HyperdeckTimeline {
            id: hdt

            onFormatChanged: {
                console.debug(getFormat())
            }

        }

    }

    WebpresenterApi {
        id: wpa
        hostname: "192.168.0.234"
        debug: true
        Component.onCompleted: {

        }
        onConnectionError: {
            console.debug("Error connecting")
        }



        WebpresenterSystem {
            id: wps

            onSystemSupportedVideoFormatsGetFinished: (vf) => {
                                                          console.debug(vf.getFormatsValue)
                                                      }

            onSystemSupportedVideoFormatsGetErrorOccurred: (et, es) => { console.debug("Error", et, es) }

            onProductInformation: {
                console.debug(getProduct(), getDevice(), getVersion())
            }

        }

        WebpresenterEvent {
            id: wpe
        }

        WebpresenterLiveStream {
            id: wpls

            onStreamInfo: {
                // console.debug(getStatus(), getBitrate(), "/" , getCache())
            }

            onPlatforms: console.debug(getPlatsforms())

            onLivestreamsCustomPlatformsGetFinished: (vf) =>{
                                                         console.debug(vf)
                                                         livestreamsCustomPlatformsFilenameGet(vf)
                                                     }

            onLivestreamsCustomPlatformsFilenameGetFinished: (summary) => {
                                                                 console.debug(summary)

                                                             }

            onLivestreamsCustomPlatformsGetErrorOccurred: (et, es) => { console.debug("Error", et, es) }

            onLivestreamsPlatformsGetFinished: (vf) => {
                                                   console.debug(vf)
                                               }

            onLivestreamsPlatformsGetErrorOccurred: (et, es) => { console.debug("Error", et, es) }
        }
    }

    header: ToolBar {
        RowLayout {
            ToolButton {
                text: "Codec"
                onClicked: {
                    console.debug("Codec")
                    hdSystem.systemCodecFormatGet()
                }
            }
            ToolButton {
                text: "Codecs"
                onClicked: {
                    hdSystem.systemSupportedCodecFormatsGet()
                }
            }
            ToolButton {
                text: "Uptime"
                onClicked: {
                    console.debug("Uptime")
                    hdSystem.systemUptimeGet();
                }
            }
            ToolButton {
                text: "Get Stop"
                onClicked: {
                    hdTransport.transports0StopGet();
                }
            }
            ToolButton {
                text: "NAS"
                onClicked: {
                    hdNas.mediaNasBookmarksGet();
                }
            }
            ToolSeparator {}
            ToolButton {
                text: "CamCodec"
                onClicked: {
                    console.debug("CamVideo")
                    csa.systemFormatGet()
                }
            }
        }
    }

    footer: ToolBar {
        RowLayout {
            Label {
                text: cta.timecode
            }
            Label {
                text: "ISO: "+cva.iso
            }
            Label {
                text: "G: "+cva.gain
            }
            Label {
                text: cva.shutter
            }
            Label {
                text: cva.whiteBalance
            }
            Label {
                text: cva.tint
            }
            Label {
                text: cla.zoom
            }
            Label {
                text: cla.focus
            }
            Label {
                text: cla.iris
            }
            Label {
                text: wpls.bitrate
            }
        }
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 16

        ColumnLayout {
            Layout.alignment: Qt.AlignTop
            spacing: 8
            Label {
                text: "Camera"
            }
            RowLayout {
                Button {
                    text: "Connect..."
                    enabled: !caa.connected
                    onClicked: caa.open();
                }
                Button {
                    text: "Close"
                    enabled: caa.connected
                    onClicked: caa.close();
                }
            }

            RowLayout {

                Button {
                    text: "AutoFocus"
                    onClicked: cla.lensFocusDoAutoFocusPut();
                }
                Button {
                    text: "Get Focus"
                    onClicked: cla.lensFocusGet();
                }

            }

            Slider {
                from: 0
                to: 1
                live: false
                stepSize: 0.05
                wheelEnabled: true
                onValueChanged: cla.setFocus(value)
            }

            Button {
                text: "Get Zoom"
                onClicked: cla.lensZoomGet()
            }

            RowLayout {
                Slider {
                    id: zoomSlider
                    from: 0
                    to: 1
                    live: false
                    stepSize: 0.02
                    wheelEnabled: true
                    onValueChanged: cla.setZoom(value)
                }
                Label {
                    text: Math.round(zoomSlider.value*100)
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Button {
                    text: "14"
                    onClicked: cla.setFocal(14)
                }
                Button {
                    text: "35"
                    onClicked: cla.setFocal(35)
                }
                Button {
                    text: "42"
                    onClicked: cla.setFocal(42)
                }
            }

            Button {
                text: "Get Iris"
                onClicked: cla.lensIrisGet()
            }
            Slider {
                from: 0
                to: 1
                live: false
                stepSize: 0.05
                wheelEnabled: true
                onValueChanged: cla.setIris(value)
            }
            Button {
                text: "Get ISO"
                onClicked: cva.videoIsoGet()
            }
            RowLayout {
                Layout.fillWidth: true
                Button {
                    text: "200"
                    onClicked: cva.setIso(200)
                }
                Button {
                    text: "400"
                    onClicked: cva.setIso(400)
                }
                Button {
                    text: "500"
                    onClicked: cva.setIso(500)
                }
            }
            RowLayout {
                Slider {
                    id: gainSlider
                    from: -6
                    to: 36
                    live: false
                    stepSize: 2
                    wheelEnabled: true
                    onValueChanged: cva.setGain(value)
                }
                Label {
                    text: gainSlider.value
                }
            }

            RowLayout {
                Button {
                    text: "Record"
                    icon.name: "media-record"
                    onClicked: cta.record()
                }
                Button {
                    text: "Play"
                    icon.name: "media-playback-start"
                    onClicked: cta.play()
                }
                Button {
                    text: "Stop"
                    icon.name: "media-playback-stop"
                    onClicked: cta.stop()
                }
            }

        }

        ColumnLayout {
            Layout.alignment: Qt.AlignTop
            spacing: 8
            Label {
                text: "Webpresenter"
            }
            RowLayout {
                Button {
                    text: "Connect..."
                    enabled: !wpa.connected
                    onClicked: wpa.open();
                }
                Button {
                    text: "Close"
                    enabled: wpa.connected
                    onClicked: wpa.close()
                }
            }

            Button {
                text: "Formats"
                onClicked: wps.systemSupportedVideoFormatsGet();
            }

            Button {
                text: "CustomPlatforms"
                onClicked: wpls.livestreamsCustomPlatformsGet()
            }
            Button {
                text: "Platforms"
                onClicked: wpls.livestreamsPlatformsGet()
            }
            RowLayout {
                Button {
                    text: "Start"
                    icon.name: "media-record"
                    onClicked: wpls.livestreams0StartPut()
                }
                Button {
                    text: "Stop"
                    icon.name: "media-playback-stop"
                    onClicked: wpls.livestreams0StopPut()
                }
            }
        }

        ColumnLayout {
            Layout.alignment: Qt.AlignTop
            spacing: 8
            Label {
                text: "Hyperdeck"
            }
            RowLayout {
                Button {
                    text: "Connect..."
                    enabled: !hdd.connected
                    onClicked: hdd.open();
                }
                Button {
                    text: "Close"
                    enabled: hdd.connected
                    onClicked: hdd.close()
                }
            }
            RowLayout {
                Button {
                    text: "Preview"
                    enabled: !hdTransport.playing
                    onClicked: {
                        hdTransport.setPreview()
                    }
                }
                Button {
                    text: "Output"
                    enabled: !hdTransport.playing
                    onClicked: {
                        hdTransport.setOutput();
                    }
                }
            }

            RowLayout {
                Button {
                    text: "Play"
                    icon.name: "media-playback-start"
                    enabled: !hdTransport.playing
                    onClicked: {
                        hdTransport.play();
                    }
                }
                Button {
                    text: "Record"
                    icon.name: "media-record"
                    enabled: !hdTransport.recording
                    onClicked: {
                        hdTransport.record();
                    }
                }
                Button {
                    text: "Stop"
                    icon.name: "media-playback-stop"
                    enabled: !hdTransport.stopped
                    onClicked: {
                        hdTransport.stop()
                    }
                }
            }

            ColumnLayout {
                Layout.fillHeight: true
                Layout.fillWidth: true
                ListView {
                    id: clipsList

                    Layout.fillHeight: true
                    Layout.fillWidth: true

                    model: hdt.getClipsModel()
                    clip: true

                    delegate: ItemDelegate {
                        required property int clipUniqueId;
                        required property string durationTimecode;
                        required property int frameCount;
                        width: ListView.width
                        text: clipUniqueId+" - "+durationTimecode+" ("+frameCount+")"
                    }

                    onCountChanged: console.debug("model:", count)

                    ScrollIndicator.vertical: ScrollIndicator { }
                }
            }
        }
    }

}
