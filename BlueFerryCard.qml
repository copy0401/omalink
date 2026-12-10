import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Commons as Commons
import qs.Ui

ColumnLayout {
  id: root

  Commons.Translations { id: strings; directory: Qt.resolvedUrl("i18n") }
  required property var service
  property color foreground: Commons.Color.foreground
  property string fontFamily: Style.font.family
  signal openHistory(var endpoint, string backendOwner)
  spacing: 8

  Text {
    Layout.fillWidth: true
    text: strings.t("blueFerryCard.iphoneHistoryBlueFerry")
    textFormat: Text.PlainText
    color: root.foreground
    font.family: root.fontFamily
    font.pixelSize: Style.font.bodySmall
    font.bold: true
    wrapMode: Text.Wrap
  }
  Text {
    Layout.fillWidth: true
    text: strings.t("blueFerryCard.experimentalViewOnlyThisShowsHistoryRetainedByTh")
    textFormat: Text.PlainText
    color: root.foreground
    font.family: root.fontFamily
    font.pixelSize: Style.font.caption
    wrapMode: Text.Wrap
  }
  Text {
    Layout.fillWidth: true
    text: root.service.statusText
    textFormat: Text.PlainText
    color: root.foreground
    font.family: root.fontFamily
    font.pixelSize: Style.font.bodySmall
    wrapMode: Text.Wrap
  }
  Text {
    Layout.fillWidth: true
    text: root.service.storageText
    textFormat: Text.PlainText
    color: root.foreground
    font.family: root.fontFamily
    font.pixelSize: Style.font.caption
    wrapMode: Text.Wrap
  }
  Text {
    Layout.fillWidth: true
    text: strings.t("blueFerryCard.installAndPairYourIPhoneInBlueFerryThenStartItsB")
    textFormat: Text.PlainText
    color: root.foreground
    font.family: root.fontFamily
    font.pixelSize: Style.font.caption
    wrapMode: Text.Wrap
  }
  Flow {
    Layout.fillWidth: true
    spacing: 8
    Button {
      text: root.service.refreshing ? strings.t("blueFerryCard.checking") : strings.t("blueFerryCard.refresh")
      enabled: root.service.enabled && root.service.panelOpen && !root.service.refreshing
      focusable: true
      Accessible.role: Accessible.Button
      Accessible.name: strings.t("blueFerryCard.refreshBlueFerryStatus")
      onClicked: root.service.refresh()
    }
    Button {
      text: strings.t("blueFerryCard.viewHistory")
      enabled: root.service.canReadHistory && !root.service.refreshing
      focusable: true
      Accessible.role: Accessible.Button
      Accessible.name: strings.t("blueFerryCard.viewReadOnlyBlueFerryHistory")
      onClicked: root.openHistory(root.service.endpoint, root.service.backendOwner)
    }
    Button {
      text: strings.t("blueFerryCard.setupGuide")
      focusable: true
      Accessible.role: Accessible.Button
      Accessible.name: strings.t("blueFerryCard.openTheBlueFerrySetupGuideInYourBrowser")
      onClicked: Qt.openUrlExternally("https://github.com/erikwb/blueferry#pair-an-iphone")
    }
  }
}
