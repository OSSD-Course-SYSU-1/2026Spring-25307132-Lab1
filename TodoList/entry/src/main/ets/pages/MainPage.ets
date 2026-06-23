/**
 * @Project:
 * @File: MainPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2023/12/23 17:34
 * @Description: Index页面 主要用来 调用页面和函数
 **/
import { TaskHelper } from '../helper/TaskHelper'
import { AddPage } from './AddPage'
import { ListPage } from './ListPage'
import { TaskModel } from '../model/TaskModel'
import { ThemesPage } from './ThemesPage'

@Entry
@Component
struct MainPage {
  // 是否显示添加页面
  @State displayAddPage: boolean = false
  @State displayThemesPage: boolean = false
  // 任务列表
  @State @Watch('saveTaskList') taskList: Array<TaskModel> = []
  // 总任务数量
  @State totalTask: number = 0
  // 己完成任务数量
  @State finishTask: number = 0
  @State bgColor: string = '#BCCEDA'

  saveTaskList() {
    TaskHelper.saveTaskList(this.taskList)
  }

  aboutToAppear() {
    this.taskList = TaskHelper.readTaskList()
  }

  build() {
    if (this.displayAddPage) {
      AddPage({
        displayAddPage: $displayAddPage,
        taskList: $taskList,
        totalTask: $totalTask,
        finishTask: $finishTask,
        bgColor: $bgColor
      })
    } else if (this.displayThemesPage) {
      ThemesPage({
        displayThemesPage: $displayThemesPage,
        bgColor: $bgColor
      })
    } else {
      ListPage({
        displayAddPage: $displayAddPage,
        displayThemesPage: $displayThemesPage,
        taskList: $taskList,
        totalTask: $totalTask,
        finishTask: $finishTask,
        bgColor: $bgColor,
      })
    }
  }
}