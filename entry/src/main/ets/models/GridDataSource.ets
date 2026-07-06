import { QuickSettingItem } from './QuickSettingItem';

export class GridDataSource implements IDataSource {
  private items: QuickSettingItem[] = [];
  private listeners: DataChangeListener[] = [];

  constructor(items: QuickSettingItem[]) {
    this.items = items;
  }

  totalCount(): number {
    return this.items.length;
  }

  getData(index: number): QuickSettingItem {
    return this.items[index];
  }

  registerDataChangeListener(listener: DataChangeListener): void {
    if (this.listeners.indexOf(listener) < 0) {
      this.listeners.push(listener);
    }
  }

  unregisterDataChangeListener(listener: DataChangeListener): void {
    const pos: number = this.listeners.indexOf(listener);
    if (pos >= 0) {
      this.listeners.splice(pos, 1);
    }
  }

  public moveItem(from: number, to: number): void {
    const item: QuickSettingItem = this.items.splice(from, 1)[0];
    this.items.splice(to, 0, item);
    this.notifyDataReload();
  }

  public updateItems(items: QuickSettingItem[]): void {
    this.items = items;
    this.notifyDataReload();
  }

  private notifyDataMove(from: number, to: number): void {
    this.listeners.forEach(listener => {
      listener.onDataMove(from, to);
    });
  }

  private notifyDataReload(): void {
    this.listeners.forEach(listener => {
      listener.onDataReloaded();
    });
  }
}
