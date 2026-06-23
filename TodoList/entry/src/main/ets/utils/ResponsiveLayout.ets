/**
 * 响应式布局工具类
 * 根据断点提供不同的布局参数
 */

import { BreakpointType, BreakpointSystem } from './BreakpointSystem';

export class ResponsiveLayout {
  // 获取列表列数
  static getListColumns(breakpoint: BreakpointType): number {
    switch (breakpoint) {
      case BreakpointType.XS:
      case BreakpointType.SM:
        return 1;  // 小屏单列
      case BreakpointType.MD:
        return 2;  // 中屏双列
      case BreakpointType.LG:
        return 3;  // 大屏三列
      case BreakpointType.XL:
        return 4;  // 超大屏四列
      default:
        return 1;
    }
  }

  // 获取任务卡片宽度
  static getCardWidth(breakpoint: BreakpointType): string {
    switch (breakpoint) {
      case BreakpointType.XS:
      case BreakpointType.SM:
        return '100%';
      case BreakpointType.MD:
        return '50%';
      case BreakpointType.LG:
        return '33.33%';
      case BreakpointType.XL:
        return '25%';
      default:
        return '100%';
    }
  }

  // 获取内容区域最大宽度
  static getMaxWidth(breakpoint: BreakpointType): number {
    switch (breakpoint) {
      case BreakpointType.XS:
        return 320;
      case BreakpointType.SM:
        return 600;
      case BreakpointType.MD:
        return 840;
      case BreakpointType.LG:
        return 1200;
      case BreakpointType.XL:
        return 1440;
      default:
        return 600;
    }
  }

  // 获取内边距
  static getPadding(breakpoint: BreakpointType): number {
    switch (breakpoint) {
      case BreakpointType.XS:
        return 8;
      case BreakpointType.SM:
        return 16;
      case BreakpointType.MD:
        return 24;
      case BreakpointType.LG:
      case BreakpointType.XL:
        return 32;
      default:
        return 16;
    }
  }

  // 获取字体大小
  static getFontSize(breakpoint: BreakpointType, baseSize: number): number {
    switch (breakpoint) {
      case BreakpointType.XS:
        return baseSize - 2;
      case BreakpointType.SM:
        return baseSize;
      case BreakpointType.MD:
        return baseSize + 2;
      case BreakpointType.LG:
      case BreakpointType.XL:
        return baseSize + 4;
      default:
        return baseSize;
    }
  }

  // 获取间距
  static getGap(breakpoint: BreakpointType): number {
    switch (breakpoint) {
      case BreakpointType.XS:
        return 8;
      case BreakpointType.SM:
        return 12;
      case BreakpointType.MD:
        return 16;
      case BreakpointType.LG:
      case BreakpointType.XL:
        return 20;
      default:
        return 12;
    }
  }

  // 是否显示侧边栏布局
  static shouldShowSideLayout(breakpoint: BreakpointType): boolean {
    return breakpoint === BreakpointType.LG || breakpoint === BreakpointType.XL;
  }
}
