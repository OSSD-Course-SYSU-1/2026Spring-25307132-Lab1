/**
 * @Project: WithDrawal
 * @File: NavBar.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/4/22 16:55
 * @Description:
 **/
import hilog from '@ohos.hilog'

import { NavBarImage } from './NavBarImage'
import { NavItem } from './type'

@Component
export struct NavBar {
  @Link currentIndex: number
  nav: NavItem[] = [
    new NavItem($r('app.media.ic_public_notes_filled'), $r('app.media.ic_public_notes')),
    new NavItem($r('app.media.ic_public_calendar_filled'), $r('app.media.ic_public_calendar')),
    new NavItem($r('app.media.ic_public_time_filled'), $r('app.media.ic_public_time')),
    new NavItem($r('app.media.ic_public_contacts'), $r('app.media.ic_public_contacts_filled'))
  ]

  build() {
    Flex() {
      ForEach(this.nav, (item: NavItem, index: number) => {
        NavBarImage({ navBarItem: item, isSelect: this.currentIndex === index })
          .onClick(() => {
            this.currentIndex = index
            hilog.info(0x000, 'testTag', '当前页：'+ index)
          })
      })
    }.width('100%')
    .height(60)
    .backgroundColor('#ffffff')
  }
}