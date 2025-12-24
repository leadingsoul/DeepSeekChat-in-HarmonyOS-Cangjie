package ohos_app_cangjie_entry

internal import ohos.base.LengthProp
internal import ohos.component.Column
internal import ohos.component.Row
internal import ohos.component.Text
internal import ohos.component.CustomView
internal import ohos.component.CJEntry
internal import ohos.component.loadNativeView
internal import ohos.component.FontWeight
internal import ohos.state_manage.SubscriberManager
internal import ohos.state_manage.ObservedProperty
internal import ohos.state_manage.LocalStorage
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.component.SafeAreaType
import ohos.component.SafeAreaEdge
import ohos.base.Color
import ohos.component.ContainerBase
import ohos.component.HorizontalAlign
import ohos.component.Stack
import ohos.component.FlexAlign
import ohos.component.Scroll
import ohos.component.Alignment
import ohos.component.TextInput
import ohos.component.Button
import ohos.component.ShapeType
import ohos.router.Router

@Entry
@Component
class EntryView {
    @State
    var title = "仓颉语言智能对话"
    var model = "Mate 70 Pro"
    func build() {
        Column(){
        //顶部区域：负责展示信息，存放菜单工具类
            Row(){
                Column(){
                    Text(this.title).fontSize(20)
                    Text(this.model).fontSize(10)
                }
                Button("about").onClick{
                    evt=>Router.push(url:"About")
            }.fontSize(10).height(30).width(20.percent).margin(left:10.percent).backgroundColor(0x17a11e)
            }.width(100.percent)
            .padding(left:10,right:10,bottom:10)
            .justifyContent(FlexAlign.Center)
            .backgroundColor(Color(181,242,208))
            .expandSafeArea(types:[SafeAreaType.SYSTEM],edges:[SafeAreaEdge.TOP])
        //滚动区域：负责展示对话，能实时查看历史对话和实时对话窗口
            Scroll(){

            }.align(Alignment.TopStart)
            .layoutWeight(1)
            .backgroundColor(0x232323)
        //底部区域：负责输入信息，能添加对话和文件
            Column(10){
                Row(){
                    //文本输入框
                    TextInput()
                    .backgroundColor(0xffffff)
                    .layoutWeight(1)
                    .borderRadius(6.fp)
                    .margin(right:5)

                    //发送文本按钮
                    Button("发送").shape(ShapeType.Normal)
                    .height(40)
                    .width(60)
                    .fontSize(12)
                    .borderRadius(6.fp)
                    .backgroundColor(Color(67,151,247))
                }
                .padding(left:10,right:10,top:5)
                .expandSafeArea(types:[SafeAreaType.SYSTEM],edges:[SafeAreaEdge.BOTTOM])
            }
        }.width(100.percent)
        .height(100.percent)
        .backgroundColor(Color(242,241,247))
        .expandSafeArea(types:[SafeAreaType.SYSTEM],edges:[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
    }
}
