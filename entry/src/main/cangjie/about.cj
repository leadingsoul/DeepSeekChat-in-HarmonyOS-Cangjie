/**
 * Created on 2025/12/17
 */
package ohos_app_cangjie_entry
import  ohos.state_macro_manage.{Entry,Component}
import ohos.component.Button
import ohos.component.TextInput
import std.convert.*
import ohos.request.agent.State
import ohos.router.Router

@Entry
@Component
class About{

    func build(){
        Row{
            Column{
                Button("Back").onClick{
                    evt=>Router.back()
                }
            }.width(100.percent)
        }.height(100.percent)
    }
}