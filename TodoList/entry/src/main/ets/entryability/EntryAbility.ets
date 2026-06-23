import AbilityConstant from '@ohos.app.ability.AbilityConstant';
import hilog from '@ohos.hilog';
import UIAbility from '@ohos.app.ability.UIAbility';
import Want from '@ohos.app.ability.Want';
import window from '@ohos.window';
import { BreakpointSystem } from '../utils/BreakpointSystem';
import { TaskHelper } from '../helper/TaskHelper';
import { DistributedDataManager } from '../utils/DistributedDataManager';
import { TaskModel } from '../model/TaskModel';

export default class EntryAbility extends UIAbility {
  private breakpointSystem: BreakpointSystem = BreakpointSystem.getInstance();
  private distributedDataManager: DistributedDataManager = DistributedDataManager.getInstance();

  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam) {
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onCreate');
    
    // 初始化分布式数据管理
    this.distributedDataManager.init(this.context);
  }

  onDestroy() {
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onDestroy');
    
    // 清理分布式数据管理资源
    this.distributedDataManager.destroy();
  }

  onWindowStageCreate(windowStage: window.WindowStage) {
    // Main window is created, set main page for this ability
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onWindowStageCreate');

    // 获取窗口实例并注册窗口大小变化监听
    windowStage.getMainWindow((err, mainWindow) => {
      if (err.code) {
        hilog.error(0x0000, 'testTag', 'Failed to get main window. Cause: %{public}s', JSON.stringify(err));
        return;
      }

      // 获取窗口大小并初始化断点系统
      const properties = mainWindow.getWindowProperties();
      const windowRect = properties.windowRect;
      this.breakpointSystem.updateBreakpoint(windowRect.width, windowRect.height);

      // 注册窗口大小变化监听
      mainWindow.on('windowSizeChange', (size: window.Size) => {
        this.breakpointSystem.updateBreakpoint(size.width, size.height);
        hilog.info(0x0000, 'testTag', 'Window size changed: width=%{public}d, height=%{public}d', size.width, size.height);
      });
    });

    windowStage.loadContent('pages/EnterPage', (err, data) => {
      if (err.code) {
        hilog.error(0x0000, 'testTag', 'Failed to load the content. Cause: %{public}s', JSON.stringify(err) ?? '');
        return;
      }
      hilog.info(0x0000, 'testTag', 'Succeeded in loading the content. Data: %{public}s', JSON.stringify(data) ?? '');
    });
  }

  onWindowStageDestroy() {
    // Main window is destroyed, release UI related resources
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onWindowStageDestroy');
  }

  onForeground() {
    // Ability has brought to foreground
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onForeground');
  }

  onBackground() {
    // Ability has back to background
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onBackground');
  }

  // 流转相关回调：保存流转数据
  onContinue(wantParam: Record<string, Object>): AbilityConstant.OnContinueResult {
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onContinue');

    try {
      // 读取当前任务列表数据
      const taskListData = TaskHelper.readTaskList();
      
      // 将任务数据保存到流转参数中
      wantParam['taskList'] = JSON.stringify(taskListData);
      
      // 同时保存到分布式存储
      this.distributedDataManager.saveTaskList(taskListData);
      
      hilog.info(0x0000, 'testTag', 'onContinue success, task count: %{public}d', taskListData.length);
      return AbilityConstant.OnContinueResult.AGREE;
    } catch (error) {
      hilog.error(0x0000, 'testTag', 'onContinue failed: %{public}s', JSON.stringify(error));
      return AbilityConstant.OnContinueResult.REJECT;
    }
  }

  // 新设备恢复数据
  onNewWant(want: Want, launchParam: AbilityConstant.LaunchParam) {
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onNewWant');

    // 检查是否是流转启动
    if (want.parameters) {
      const taskListData = want.parameters['taskList'];
      if (taskListData && typeof taskListData === 'string') {
        try {
          const tasks = JSON.parse(taskListData) as Array<TaskModel>;
          TaskHelper.saveTaskList(tasks);
          hilog.info(0x0000, 'testTag', 'Restored task list from migration, count: %{public}d', tasks.length);
        } catch (error) {
          hilog.error(0x0000, 'testTag', 'Failed to restore task list: %{public}s', JSON.stringify(error));
        }
      }
    }
  }
}
