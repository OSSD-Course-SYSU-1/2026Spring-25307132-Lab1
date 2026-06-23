/**
 * 分布式数据管理工具类
 * 用于跨设备任务数据同步
 */

import distributedKVStore from '@ohos.data.distributedKVStore';
import hilog from '@ohos.hilog';
import { TaskModel } from '../model/TaskModel';

const STORE_ID = 'todolist_distributed_store';
const TASK_LIST_KEY = 'task_list';

export class DistributedDataManager {
  private static instance: DistributedDataManager;
  private kvStore: distributedKVStore.SingleKVStore | null = null;
  private kvManager: distributedKVStore.KVManager | null = null;

  private constructor() {}

  static getInstance(): DistributedDataManager {
    if (!DistributedDataManager.instance) {
      DistributedDataManager.instance = new DistributedDataManager();
    }
    return DistributedDataManager.instance;
  }

  // 初始化分布式数据存储
  async init(context: Context): Promise<void> {
    try {
      // 创建KVManager
      const kvManagerConfig: distributedKVStore.KVManagerConfig = {
        context: context,
        bundleName: 'com.example.todolist'
      };
      this.kvManager = distributedKVStore.createKVManager(kvManagerConfig);

      // 创建KVStore
      const options: distributedKVStore.Options = {
        createIfMissing: true,
        encrypt: false,
        backup: false,
        autoSync: true,
        kvStoreType: distributedKVStore.KVStoreType.SINGLE_VERSION,
        securityLevel: distributedKVStore.SecurityLevel.S1
      };

      this.kvStore = await this.kvManager.getKVStore(STORE_ID, options);
      hilog.info(0x0000, 'DistributedDataManager', 'Distributed data store initialized successfully');
    } catch (error) {
      hilog.error(0x0000, 'DistributedDataManager', 'Failed to initialize distributed data store: %{public}s', JSON.stringify(error));
    }
  }

  // 保存任务列表到分布式存储
  async saveTaskList(taskList: Array<TaskModel>): Promise<void> {
    if (!this.kvStore) {
      hilog.warn(0x0000, 'DistributedDataManager', 'KVStore not initialized');
      return;
    }

    try {
      const taskListJson = JSON.stringify(taskList);
      await this.kvStore.put(TASK_LIST_KEY, taskListJson);
      hilog.info(0x0000, 'DistributedDataManager', 'Task list saved to distributed store, count: %{public}d', taskList.length);
    } catch (error) {
      hilog.error(0x0000, 'DistributedDataManager', 'Failed to save task list: %{public}s', JSON.stringify(error));
    }
  }

  // 从分布式存储读取任务列表
  async getTaskList(): Promise<Array<TaskModel>> {
    if (!this.kvStore) {
      hilog.warn(0x0000, 'DistributedDataManager', 'KVStore not initialized');
      return [];
    }

    try {
      const result = await this.kvStore.get(TASK_LIST_KEY);
      if (result && typeof result === 'string') {
        const taskList = JSON.parse(result) as Array<TaskModel>;
        hilog.info(0x0000, 'DistributedDataManager', 'Task list loaded from distributed store, count: %{public}d', taskList.length);
        return taskList;
      }
      return [];
    } catch (error) {
      hilog.error(0x0000, 'DistributedDataManager', 'Failed to get task list: %{public}s', JSON.stringify(error));
      return [];
    }
  }

  // 同步数据到其他设备
  async syncData(): Promise<void> {
    if (!this.kvStore) {
      hilog.warn(0x0000, 'DistributedDataManager', 'KVStore not initialized');
      return;
    }

    try {
      await this.kvStore.sync([], distributedKVStore.SyncMode.PUSH_PULL);
      hilog.info(0x0000, 'DistributedDataManager', 'Data sync triggered');
    } catch (error) {
      hilog.error(0x0000, 'DistributedDataManager', 'Failed to sync data: %{public}s', JSON.stringify(error));
    }
  }

  // 清理资源
  async destroy(): Promise<void> {
    if (this.kvStore) {
      try {
        await this.kvManager?.closeKVStore('com.example.todolist', STORE_ID);
        this.kvStore = null;
        hilog.info(0x0000, 'DistributedDataManager', 'Distributed data store closed');
      } catch (error) {
        hilog.error(0x0000, 'DistributedDataManager', 'Failed to close KVStore: %{public}s', JSON.stringify(error));
      }
    }
  }
}
