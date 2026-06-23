TodoList - HarmonyOS ArkTS 待办事项应用
项目概述
TodoList 是一个基于 HarmonyOS ArkTS/ArkUI 开发的现代化待办事项管理应用，旨在提供优雅的用户界面和高效的 task 管理体验。本项目遵循 HarmonyOS 应用开发最佳实践，展示了 ArkTS 声明式 UI 开发、状态管理和数据持久化等核心技术的实际应用。

功能特性
核心功能
任务管理：创建、编辑、删除和标记完成任务
智能分类：按状态（全部/进行中/已完成）或自定义标签筛选
日期提醒：为任务设置截止日期和提醒通知
数据同步：本地数据持久化存储，支持跨设备数据同步1
用户体验
多端适配：遵循 HarmonyOS "一次开发，多端部署"理念
深色模式：支持系统级主题切换
流畅交互：优化动画和手势操作
离线可用：所有核心功能无需网络连接
技术架构
技术栈
开发语言：ArkTS
UI 框架：ArkUI 声明式开发范式
SDK 版本：API 9+
开发工具：DevEco Studio 4.0+
包管理：ohpm (OpenHarmony Package Manager)
架构模式
应用层 (UI Components)
├── 页面组件 (Pages)
├── 公共组件 (Common Components)
└── 样式主题 (Themes)

业务层 (Business Logic)
├── 状态管理 (State Management)
├── 业务服务 (Services)
└── 数据模型 (Models)

数据层 (Data Layer)
├── 本地存储 (Preferences/RDB)
├── 文件管理 (File System)
└── 网络服务 (HTTP/WebSocket)
项目结构
TodoList/
├── entry/                          # 主模块
│   └── src/
│       ├── main/
│       │   ├── ets/
│       │   │   ├── entryability/   # 应用入口能力
│       │   │   ├── pages/          # 页面组件
│       │   │   │   ├── Index.ets   # 首页（任务列表）
│       │   │   │   ├── AddTaskPage.ets  # 添加任务页
│       │   │   │   └── EditTaskPage.ets # 编辑任务页
│       │   │   ├── model/          # 数据模型
│       │   │   │   ├── Task.ets    # 任务实体
│       │   │   │   └── Category.ets # 分类实体
│       │   │   ├── service/        # 业务服务
│       │   │   │   ├── TaskService.ets   # 任务服务
│       │   │   │   └── StorageService.ets # 存储服务
│       │   │   ├── utils/          # 工具类
│       │   │   │   ├── DateUtil.ets      # 日期工具
│       │   │   │   ├── NotificationUtil.ets # 通知工具
│       │   │   │   └── Validator.ets     # 验证工具
│       │   │   └── common/         # 公共资源
│       │   │       ├── components/       # 公共组件
│       │   │       │   ├── TaskItem.ets  # 任务项组件
│       │   │       │   ├── CustomDatePicker.ets # 日期选择器
│       │   │       │   └── EmptyState.ets # 空状态组件
│       │   │       ├── constants/        # 常量定义
│       │   │       └── styles/           # 样式定义
│       │   └── resources/         # 资源文件
│       │       ├── base/
│       │       │   ├── element/    # 字符串资源
│       │       │   ├── media/      # 媒体资源
│       │       │   └── profile/    # 配置文件
│       │       └── rawfile/        # 原始文件
│       └── ohosTest/              # 测试代码
├── build-profile.json5            # 工程级构建配置
├── hvigorfile.ts                  # 构建脚本
└── oh-package.json5               # 项目依赖配置
快速开始
环境要求
操作系统：Windows 10/11, macOS 10.15+, Ubuntu 18.04+
开发工具：DevEco Studio 4.0+
SDK 版本：HarmonyOS SDK API 9+
Node.js：v16.0.0+
安装步骤
克隆项目
git clone <repository-url>
cd TodoList
安装依赖
ohpm install
配置签名

打开 DevEco Studio
进入 File > Project Structure > Project > Signing Configs
配置调试或发布签名证书
运行项目

连接 HarmonyOS 设备或启动模拟器
点击工具栏中的 Run 'entry' 按钮
核心功能实现
1. 任务数据模型
// model/Task.ets
export class Task {
  id: string = '';
  title: string = '';
  description: string = '';
  completed: boolean = false;
  dueDate: Date | null = null;
  priority: Priority = Priority.NORMAL;
  category: string = '';
  createdAt: Date = new Date();
  updatedAt: Date = new Date();
  
  constructor(title: string) {
    this.id = this.generateId();
    this.title = title;
  }
  
  private generateId(): string {
    return 'task_' + Date.now() + '_' + Math.random().toString(36).substr(2, 9);
  }
}

export enum Priority {
  LOW = 'low',
  NORMAL = 'normal',
  HIGH = 'high',
  URGENT = 'urgent'
}
2. 状态管理
// service/TaskService.ets
import { preferences } from '@kit.ArkData';

// 定义Task接口
interface TaskData {
  id: string;
  title: string;
  description: string;
  completed: boolean;
  dueDate: string | null;
  priority: string;
  category: string;
  createdAt: string;
  updatedAt: string;
}

// 定义Task类
class Task {
  id: string = '';
  title: string = '';
  description: string = '';
  completed: boolean = false;
  dueDate: Date | null = null;
  priority: string = 'normal';
  category: string = '';
  createdAt: Date = new Date();
  updatedAt: Date = new Date();
  
  constructor(title: string) {
    this.id = this.generateId();
    this.title = title;
  }
  
  private generateId(): string {
    return 'task_' + Date.now() + '_' + Math.random().toString(36).substr(2, 9);
  }
}

export class TaskService {
  private static instance: TaskService;
  private tasks: Task[] = [];
  private preferences: preferences.Preferences | null = null;
  
  private constructor() {}
  
  public static getInstance(): TaskService {
    if (!TaskService.instance) {
      TaskService.instance = new TaskService();
    }
    return TaskService.instance;
  }
  
  // 初始化存储
  async initialize(): Promise<void> {
    try {
      this.preferences = await preferences.getPreferences(this.getContext(), 'todo_storage');
      await this.loadTasks();
    } catch (error) {
      console.error('Failed to initialize task service:', error);
    }
  }
  
  // 添加任务
  async addTask(task: Task): Promise<boolean> {
    this.tasks.push(task);
    return await this.saveTasks();
  }
  
  // 更新任务
  async updateTask(updatedTask: Task): Promise<boolean> {
    const index = this.tasks.findIndex(t => t.id === updatedTask.id);
    if (index !== -1) {
      this.tasks[index] = updatedTask;
      updatedTask.updatedAt = new Date();
      return await this.saveTasks();
    }
    return false;
  }
  
  // 删除任务
  async deleteTask(taskId: string): Promise<boolean> {
    const initialLength = this.tasks.length;
    this.tasks = this.tasks.filter(task => task.id !== taskId);
    if (this.tasks.length < initialLength) {
      return await this.saveTasks();
    }
    return false;
  }
  
  // 保存到本地存储
  private async saveTasks(): Promise<boolean> {
    if (!this.preferences) return false;
    
    try {
      const tasksData: TaskData[] = this.tasks.map(task => {
        const taskData: TaskData = {
          id: task.id,
          title: task.title,
          description: task.description,
          completed: task.completed,
          dueDate: task.dueDate ? task.dueDate.toISOString() : null,
          priority: task.priority,
          category: task.category,
          createdAt: task.createdAt.toISOString(),
          updatedAt: task.updatedAt.toISOString()
        };
        return taskData;
      });
      
      const tasksJson = JSON.stringify(tasksData);
      await this.preferences.put('tasks', tasksJson);
      await this.preferences.flush();
      return true;
    } catch (error) {
      console.error('Failed to save tasks:', error);
      return false;
    }
  }
  
  // 从本地存储加载
  private async loadTasks(): Promise<void> {
    if (!this.preferences) return;
    
    try {
      const tasksJson = await this.preferences.get('tasks', '[]');
      const taskDataArray: TaskData[] = JSON.parse(tasksJson);
      this.tasks = taskDataArray.map((taskData: TaskData) => {
        const task = new Task(taskData.title);
        task.id = taskData.id;
        task.description = taskData.description;
        task.completed = taskData.completed;
        task.priority = taskData.priority;
        task.category = taskData.category;
        
        if (taskData.dueDate) {
          task.dueDate = new Date(taskData.dueDate);
        }
        if (taskData.createdAt) {
          task.createdAt = new Date(taskData.createdAt);
        }
        if (taskData.updatedAt) {
          task.updatedAt = new Date(taskData.updatedAt);
        }
        
        return task;
      });
    } catch (error) {
      console.error('Failed to load tasks:', error);
      this.tasks = [];
    }
  }
  
  // 获取所有任务
  getAllTasks(): Task[] {
    return [...this.tasks];
  }
  
  // 获取待办任务
  getPendingTasks(): Task[] {
    return this.tasks.filter(task => !task.completed);
  }
  
  // 获取已完成任务
  getCompletedTasks(): Task[] {
    return this.tasks.filter(task => task.completed);
  }
  
  // 按分类筛选
  getTasksByCategory(category: string): Task[] {
    return this.tasks.filter(task => task.category === category);
  }
  
  private getContext(): common.Context {
    // 获取应用上下文
    return getContext(this) as common.Context;
  }
}
3. 主页面实现
// pages/Index.ets
// 定义Task类
class Task {
  id: string = '';
  title: string = '';
  description: string = '';
  completed: boolean = false;
  dueDate: Date | null = null;
  priority: string = 'normal';
  category: string = '';
  createdAt: Date = new Date();
  updatedAt: Date = new Date();
  
  constructor(title: string) {
    this.id = this.generateId();
    this.title = title;
  }
  
  private generateId(): string {
    return 'task_' + Date.now() + '_' + Math.random().toString(36).substr(2, 9);
  }
}

@Entry
@Component
struct TodoListPage {
  @State tasks: Task[] = [];
  @State filter: 'all' | 'pending' | 'completed' = 'all';
  @State searchText: string = '';
  
  aboutToAppear(): void {
    this.loadTasks();
  }
  
  async loadTasks(): Promise<void> {
    // 模拟数据加载
    this.tasks = [
      new Task('示例任务1'),
      new Task('示例任务2'),
      new Task('示例任务3')
    ];
    this.tasks[0].completed = true;
  }
  
  build() {
    Column() {
      // 顶部搜索栏
      this.buildSearchBar()
      
      // 筛选选项卡
      this.buildFilterTabs()
      
      // 任务列表
      List({ space: 8 }) {
        ForEach(this.getFilteredTasks(), (task: Task) => {
          ListItem() {
            this.buildTaskItem(task)
          }
        }, (task: Task) => task.id)
      }
      .layoutWeight(1)
      .margin({ bottom: 80 })
      
      // 添加按钮
      this.buildAddButton()
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Color.White)
  }
  
  @Builder
  buildTaskItem(task: Task): void {
    Row() {
      Checkbox()
        .select(task.completed)
        .onChange((checked: boolean) => {
          task.completed = checked;
          this.showToast('任务状态已更新');
        })
      
      Column({ space: 4 }) {
        Text(task.title)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
        
        if (task.description) {
          Text(task.description)
            .fontSize(12)
            .fontColor(Color.Gray)
        }
      }
      .layoutWeight(1)
      .margin({ left: 12 })
      
      Button('删除')
        .onClick(() => {
          this.deleteTask(task);
        })
    }
    .padding({ left: 16, right: 16, top: 8, bottom: 8 })
    .backgroundColor(Color.White)
    .borderRadius(8)
    .shadow({ radius: 2, color: Color.Black, offsetX: 0, offsetY: 1 })
  }
  
  @Builder
  buildSearchBar(): void {
    Row() {
      TextInput({ placeholder: '搜索任务...', text: this.searchText })
        .onChange((value: string) => {
          this.searchText = value;
        })
        .layoutWeight(1)
        .height(40)
        .backgroundColor(Color.White)
        .borderRadius(20)
        .padding({ left: 16, right: 16 })
      
      if (this.searchText) {
        Button('清除')
          .onClick(() => {
            this.searchText = '';
          })
          .margin({ left: 8 })
      }
    }
    .padding({ left: 16, right: 16, top: 12, bottom: 12 })
  }
  
  @Builder
  buildFilterTabs(): void {
    Row({ space: 8 }) {
      Button('全部')
        .stateEffect(!(this.filter === 'all'))
        .onClick(() => { this.filter = 'all'; })
        .layoutWeight(1)
      
      Button('进行中')
        .stateEffect(!(this.filter === 'pending'))
        .onClick(() => { this.filter = 'pending'; })
        .layoutWeight(1)
      
      Button('已完成')
        .stateEffect(!(this.filter === 'completed'))
        .onClick(() => { this.filter = 'completed'; })
        .layoutWeight(1)
    }
    .padding({ left: 16, right: 16, bottom: 12 })
  }
  
  @Builder
  buildAddButton(): void {
    Button('添加任务')
      .onClick(() => {
        // 导航到添加任务页面
        this.showToast('添加任务功能');
      })
      .width(56)
      .height(56)
      .backgroundColor(Color.Blue)
      .borderRadius(28)
      .position({ x: '85%', y: '85%' })
  }
  
  getFilteredTasks(): Task[] {
    let filtered = this.tasks;
    
    // 按状态筛选
    switch (this.filter) {
      case 'pending':
        filtered = filtered.filter(task => !task.completed);
        break;
      case 'completed':
        filtered = filtered.filter(task => task.completed);
        break;
    }
    
    // 按搜索文本筛选
    if (this.searchText) {
      const searchLower = this.searchText.toLowerCase();
      filtered = filtered.filter(task => 
        task.title.toLowerCase().includes(searchLower) ||
        (task.description && task.description.toLowerCase().includes(searchLower))
      );
    }
    
    return filtered;
  }
  
  async toggleTask(task: Task): Promise<void> {
    task.completed = !task.completed;
    task.updatedAt = new Date();
    this.showToast('任务状态已更新');
  }
  
  async deleteTask(task: Task): Promise<void> {
    const index = this.tasks.findIndex(t => t.id === task.id);
    if (index !== -1) {
      this.tasks.splice(index, 1);
      this.tasks = [...this.tasks];
      this.showToast('任务已删除');
    }
  }
  
  navigateToEdit(task: Task): void {
    this.showToast('编辑任务: ' + task.title);
  }
  
  private showToast(message: string): void {
    // 使用内置的提示功能
    console.info('Toast:', message);
    // 在实际应用中