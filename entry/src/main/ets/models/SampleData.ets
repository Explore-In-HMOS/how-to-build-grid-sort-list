import { QuickSettingItem } from './QuickSettingItem';

export function getQuickSettingsItems(): QuickSettingItem[] {
  return [
    new QuickSettingItem('wifi', $r('app.string.wifi_label'), $r('sys.symbol.ohos_wifi'), true),
    new QuickSettingItem('bluetooth', $r('app.string.bluetooth_label'), $r('sys.symbol.bluetooth'), false),
    new QuickSettingItem('dnd', $r('app.string.dnd_label'), $r('sys.symbol.bell'), false),
    new QuickSettingItem('airplane', $r('app.string.airplane_label'), $r('sys.symbol.airplane_fill'), false),
    new QuickSettingItem('flashlight', $r('app.string.flashlight_label'), $r('sys.symbol.camera'), false),
    new QuickSettingItem('location', $r('app.string.location_label'), $r('sys.symbol.magnifyingglass'), true),
    new QuickSettingItem('hotspot', $r('app.string.hotspot_label'), $r('sys.symbol.share'), false),
    new QuickSettingItem('screen_record', $r('app.string.screen_record_label'), $r('sys.symbol.record_circle'), false)
  ];
}

export function getDeviceItems(): QuickSettingItem[] {
  return [
    new QuickSettingItem('brightness', $r('app.string.brightness_label'), $r('sys.symbol.star'), true),
    new QuickSettingItem('sound', $r('app.string.sound_label'), $r('sys.symbol.speaker'), true),
    new QuickSettingItem('battery', $r('app.string.battery_label'), $r('sys.symbol.circle'), false),
    new QuickSettingItem('rotation', $r('app.string.rotation_label'), $r('sys.symbol.repeat'), false),
    new QuickSettingItem('dark_mode', $r('app.string.dark_mode_label'), $r('sys.symbol.circle'), true),
    new QuickSettingItem('font', $r('app.string.font_label'), $r('sys.symbol.doc'), false),
    new QuickSettingItem('vibration', $r('app.string.vibration_label'), $r('sys.symbol.play_fill'), true),
    new QuickSettingItem('nfc', $r('app.string.nfc_label'), $r('sys.symbol.nfc'), false)
  ];
}
