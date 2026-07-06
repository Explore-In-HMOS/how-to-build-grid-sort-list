export class QuickSettingItem {
  id: string;
  label: ResourceStr;
  icon: Resource;
  isEnabled: boolean;

  constructor(id: string, label: ResourceStr, icon: Resource, isEnabled: boolean) {
    this.id = id;
    this.label = label;
    this.icon = icon;
    this.isEnabled = isEnabled;
  }
}
