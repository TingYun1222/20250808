

import SwiftUI

struct ContentView: View {
    var body: some View {
    
        ZStack {
            Image(.b)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            ScrollView{
            Image(.Ｔ)
                .resizable()
                .scaledToFit()
                .frame(height: 50)
                VStack{
                    Title(title:"-介紹-")
                    
                    Text("""
《薰香花朵凛然綻放》以兩所風格截然不同的高中「千鳥高校」與「桔梗女高」為背景，描繪男主角「紬凛太郎」與女主角「和栗薰子」在誤會中相遇、在理解中靠近的成長戀曲。
""")
                    .font(.body)
                    .padding()
                    .frame(width: 400)
                    .background(.white.opacity(0.9))
                    .clipShape(.rect(cornerRadius: 15))
                    .shadow(color: .gray.opacity(0.3), radius: 10, y: 5)
                    .contentMargins(20)
                    
                    Title(title:"-主要角色-")
                    ScrollView(.horizontal){
                        HStack{
                            Spacer(minLength: 50)
                            People(image: "紬", name: "紬凜太郎")
                            People(image: "薰", name: "和栗薰子")
                            People(image: "保", name: "保科昴")
                            People(image: "夏", name: "夏澤朔")
                            People(image: "宇", name: "宇佐美翔平")
                            People(image: "依", name: "依田絢斗")
                            Spacer(minLength: 50)
                        }
                       
                    }
                    Title(title:"-漫畫-")
                    ScrollView(.horizontal){
                        HStack{
                        HStack{
                            Spacer(minLength: 50)
                            Image(.v1)
                                    .resizable()
                            Image(.v2)
                                    .resizable()
                            Image(.v3)
                                    .resizable()
                            Image(.v4)
                                    .resizable()
                            Image(.v5)
                                    .resizable()
                            Image(.v6)
                                    .resizable()
                            Image(.v7)
                                    .resizable()
                            Image(.v8)
                                    .resizable()
                            }
                            .scaledToFit()
                            .frame(height: 400)
                            Text("""
等待中文版翻譯ing...
""")
                            .fontWeight(.heavy)
                            .font(.headline)
                            Spacer(minLength: 50)
                        }
                        
                    }
                }
                
            }
            
        }
        
    }
}

#Preview {
    ContentView()
}
struct Title: View {
    let title: String
    var body: some View {
        Text(title)
            .font(.largeTitle)
            .fontWeight(.heavy)
            .foregroundStyle(Color("綠"))
            .shadow(color: .black.opacity(120), radius: 7, y:0)
    }
}

struct People:View {
    let image:String
    let name:String
    var body: some View {
        VStack{
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(width: 300, height: 400)
                .clipShape(.circle)
            Text("\(name)")
                .font(.title3)
        }
    }
}
