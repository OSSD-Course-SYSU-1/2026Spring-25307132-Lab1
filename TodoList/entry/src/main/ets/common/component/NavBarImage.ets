/**
 * @Project: WithDrawal
 * @File: NavBarImage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/4/23 8:21
 * @Description:
 **/
import { NavItem } from './type'

@Component
export struct NavBarImage{
  navBarItem:NavItem = new NavItem($r("app.media.ic_public_back"),$r("app.media.app_icon"))
  @Prop isSelect:boolean
  build(){
    Column(){
      Image(this.isSelect ? this.navBarItem.selectIcon : this.navBarItem.normalIcon)
        .size({width:45,height:45})
    }.width('100%')
    .height(60)
    .justifyContent(FlexAlign.Center)
  }
}