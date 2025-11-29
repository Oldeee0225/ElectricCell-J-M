import SwiftUI

struct SplashScreen: View {
        var body: some View {
            ZStack{
                Color.black
                    .edgesIgnoringSafeArea(.all)
                Image(.log)
                    .resizable()
                    .frame(width: 300, height: 300)
                    .padding()
            }
        }
    }

    #Preview {
        SplashScreen()
    }
