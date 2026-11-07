import Quickshell.Services.UPower
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell

import qs.config

Rectangle {
  readonly property var hPadding: 16

  implicitWidth: clock.implicitWidth
  Layout.fillHeight: true

  color: Theme.base1

  radius: height / 2

  readonly property var powerPercentage: UPower.displayDevice.percentage

  function getBatteryColor() {
    if(powerPercentage < 0.3) {
      return Theme.red
    }
    if(powerPercentage < 0.7) {
      return Theme.yellow
    }
    return Theme.green
  }

  readonly property var batteryIcons: ["󰁺", "󰁻", "󰁼", "󰁽", "󰁾", "󰁿", "󰂀", "󰂁", "󰂂", "󰁹"]
  function getBatteryIcon() {
    const iconIndex = Math.round(powerPercentage * 10) - 1

    return batteryIcons[iconIndex]
  }

  function getChargingIcon() {
    if(UPower.onBattery) return ""
    return " "
  }

  readonly property var formatedPowerPercentage: Math.round(powerPercentage * 100)

  Label {
    id: clock

    text: `${getChargingIcon()}${getBatteryIcon()} ${formatedPowerPercentage}%`
    anchors.top: parent.top
    anchors.bottom: parent.bottom

    leftPadding: hPadding
    rightPadding: hPadding
    verticalAlignment: Text.AlignVCenter
    color: getBatteryColor()

    font {
      family: bar.fontFamily;
      pixelSize: bar.fontSize;
      weight: 500;
    }
  }
}
