/**
 * @Project:
 * @File: MainPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2023/12/23 17:34
 * @Description: Index页面 主要用来 调用页面和函数
 **/
import { TaskHelper } from '../helper/TaskHelper'
import { AddPage } from './main/home/AddPage'
import { ListPage } from './main/home/ListPage'
import { TaskModel } from '../model/TaskModel'
import { ThemesPage } from './main/home/ThemesPage'
import { CalendarPage } from './main/CalendarPage'
import { TimePage } from './main/TimePage'
import { UserPage } from './user/UserPage'
import { NavBar } from '../common/component/NavBar'

@Entry
@Component
struct MainPage {
  @State currentIndex: number = 0
  // 是否显示添加页面
  @State displayAddPage: boolean = false
  @State displayThemesPage: boolean = false
  // 任务列表
  @State @Watch('saveTaskList') taskList: Array<TaskModel> = []
  // 总任务数量
  @State totalTask: number = 0
  // 己完成任务数量
  @State finishTask: number = 0
  @State bgColor: string = '#F7F7F7'

  saveTaskList() {
    TaskHelper.saveTaskList(this.taskList)
  }

  aboutToAppear() {
    this.taskList = TaskHelper.readTaskList()
  }

  build() {
    Column() {
      // 页面内容
      Row() {
        if (this.currentIndex == 0) {
          ListPage({
            displayAddPage: $displayAddPage,
            displayThemesPage: $displayThemesPage,
            taskList: $taskList,
            totalTask: $totalTask,
            finishTask: $finishTask,
            bgColor: $bgColor,
          })
        } else if (this.currentIndex == 1) {
          CalendarPage()
        } else if (this.currentIndex == 2) {
          TimePage()
        } else if (this.currentIndex == 3) {
          UserPage()
        }
        if (this.displayAddPage) {
          AddPage({
            displayAddPage: $displayAddPage,
            taskList: $taskList,
            totalTask: $totalTask,
            finishTask: $finishTask,
            bgColor: $bgColor
          })
        }
        if (this.displayThemesPage) {
          ThemesPage({
            displayThemesPage: $displayThemesPage,
            bgColor: $bgColor
          })
        }
      }

      // 导航栏
      NavBar({
        currentIndex: $currentIndex
      })
    }
    .height('100%')
    .justifyContent(FlexAlign.SpaceBetween)
  }
}