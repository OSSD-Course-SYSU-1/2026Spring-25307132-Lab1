/**
 * 断点系统工具类
 * 用于实现响应式布局和大小屏适配
 */

export enum BreakpointType {
  XS = 'xs',  // (0, 320)
  SM = 'sm',  // [320, 600)
  MD = 'md',  // [600, 840)
  LG = 'lg',  // [840, 1440)
  XL = 'xl'   // [1440, +∞)
}

export enum HeightBreakpointType {
  SM = 'sm',  // (0, 0.8)
  MD = 'md',  // [0.8, 1.2)
  LG = 'lg'   // [1.2, +∞)
}

export class BreakpointSystem {
  private static instance: BreakpointSystem;
  private currentBreakpoint: BreakpointType = BreakpointType.SM;
  private currentHeightBreakpoint: HeightBreakpointType = HeightBreakpointType.SM;
  private listeners: Array<(breakpoint: BreakpointType) => void> = [];

  private constructor() {}

  static getInstance(): BreakpointSystem {
    if (!BreakpointSystem.instance) {
      BreakpointSystem.instance = new BreakpointSystem();
    }
    return BreakpointSystem.instance;
  }

  // 根据窗口宽度获取断点
  getWidthBreakpoint(width: number): BreakpointType {
    if (width < 320) {
      return BreakpointType.XS;
    } else if (width < 600) {
      return BreakpointType.SM;
    } else if (width < 840) {
      return BreakpointType.MD;
    } else if (width < 1440) {
      return BreakpointType.LG;
    } else {
      return BreakpointType.XL;
    }
  }

  // 根据窗口高宽比获取纵向断点
  getHeightBreakpoint(height: number, width: number): HeightBreakpointType {
    const ratio = height / width;
    if (ratio < 0.8) {
      return HeightBreakpointType.SM;
    } else if (ratio < 1.2) {
      return HeightBreakpointType.MD;
    } else {
      return HeightBreakpointType.LG;
    }
  }

  // 更新断点
  updateBreakpoint(width: number, height: number): void {
    const newBreakpoint = this.getWidthBreakpoint(width);
    const newHeightBreakpoint = this.getHeightBreakpoint(height, width);

    if (newBreakpoint !== this.currentBreakpoint) {
      this.currentBreakpoint = newBreakpoint;
      this.notifyListeners();
    }

    this.currentHeightBreakpoint = newHeightBreakpoint;
  }

  // 获取当前断点
  getCurrentBreakpoint(): BreakpointType {
    return this.currentBreakpoint;
  }

  // 获取当前纵向断点
  getCurrentHeightBreakpoint(): HeightBreakpointType {
    return this.currentHeightBreakpoint;
  }

  // 添加断点变化监听器
  addListener(listener: (breakpoint: BreakpointType) => void): void {
    this.listeners.push(listener);
  }

  // 移除监听器
  removeListener(listener: (breakpoint: BreakpointType) => void): void {
    const index = this.listeners.indexOf(listener);
    if (index > -1) {
      this.listeners.splice(index, 1);
    }
  }

  // 通知所有监听器
  private notifyListeners(): void {
    this.listeners.forEach(listener => {
      listener(this.currentBreakpoint);
    });
  }

  // 判断是否为大屏设备
  isLargeScreen(): boolean {
    return this.currentBreakpoint === BreakpointType.LG ||
           this.currentBreakpoint === BreakpointType.XL;
  }

  // 判断是否为中等屏幕
  isMediumScreen(): boolean {
    return this.currentBreakpoint === BreakpointType.MD;
  }

  // 判断是否为小屏设备
  isSmallScreen(): boolean {
    return this.currentBreakpoint === BreakpointType.XS ||
           this.currentBreakpoint === BreakpointType.SM;
  }
}
