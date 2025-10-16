//
//  IMCView.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 14/10/25.
//

import SwiftUI

struct IMCView: View {
    
    @State var gender:Int = 0
    @State var height:Double = 150
    @State var age:Int = 30
    @State var weigth:Int = 70
    
    var body: some View {
        VStack{
            HStack{
                ToggleButton(text: "Hombre", imageName: "heart.fill", gender: 0,selectedGender: $gender)
                ToggleButton(text: "Mujer", imageName: "star.fill", gender: 1, selectedGender: $gender)
            }
            HeightCalculator(selectedHeight: $height)
            HStack{
                CountViews(text: "Edad", number: $age)
                CountViews(text: "Peso", number: $weigth)
            }
            IMCCalculateButton(userWeight: Double(weigth), userHeight: height)
            
        }
        .frame(maxWidth: .infinity , maxHeight: .infinity)
        .background(.backgroundApp)
        .toolbar{
            ToolbarItem(placement: .principal){
                Text("IMC Calculator").foregroundColor(.white)
            }
        }
            
    }
}

struct ToggleButton:View {
    let text:String
    let imageName:String
    let gender:Int
    @Binding var selectedGender:Int
    
    
    var body: some View {
        
        let color = if(gender == selectedGender){
            Color.selectComponentBg
        }else{
            Color.componentBg
        }
    
        Button(action: {
            selectedGender = gender
        }){
            VStack{
                Image(systemName: imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100,height: 50)
                    .foregroundColor(.white)
                InformationText(text: text)
                    
            }
            .frame(maxWidth: .infinity,maxHeight: .infinity)
            .background(color)
        }
    }
}

struct HeightCalculator:View {
    
    @Binding var selectedHeight:Double
    
    var body: some View {
       
        VStack{
            TitleText(text: "Altura")
            InformationText(text:"\(Int(selectedHeight)) cm")
            Slider(value: $selectedHeight, in: 100...220,step: 1)
                .accentColor(.purple)
                .padding()
        }.frame(maxWidth: .infinity,maxHeight: .infinity)
            .background(.componentBg)
    }
}

struct CountViews:View {
    
    let text:String
    @Binding var number:Int
   
    
    var body: some View {
        VStack{
            TitleText(text: text)
            InformationText(text: "\(number)")
            HStack{
                Button(action:{
                    if (number > 0 ){
                        number -= 1
                    }
                    
                }){
                    ZStack{
                        Circle()
                            .frame(width: 70, height: 70)
                            .foregroundColor(.purple)
                        Image(systemName: "minus")
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.white)
                            .frame(width: 25,height: 25)
                        
                    }
                }
                Button(action:{
                    if( number < 150 ){
                        number += 1
                    }
                    
                }){
                    ZStack{
                        Circle()
                            .frame(width: 70, height: 70)
                            .foregroundColor(.purple)
                        Image(systemName: "plus")
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.white)
                            .frame(width: 25,height: 25)
                        
                    }
                }
            }
        }.frame(maxWidth: .infinity,maxHeight: .infinity)
            .background(.componentBg)
    }
}

struct IMCCalculateButton: View {
    let userWeight:Double
    let userHeight:Double
    
    var body: some View {
        NavigationStack{
            NavigationLink(destination: {IMCResult(userWeight: userWeight, userHeight: userHeight)}){
                Text("Calcular").font(.title).bold().foregroundColor(.purple)
                    .frame(maxWidth: .infinity, maxHeight: 100)
                    .background(.componentBg)
            }
        }
    }
}
struct InformationText:View {
    let text:String
    var body: some View {
        Text(text)
            .bold()
            .foregroundColor(.white)				
            .font(.largeTitle)
    }
}
struct TitleText:View {
    let text:String
    var body: some View {
        Text(text)
            .foregroundColor(.gray)
            .font(.title2)
    }
}
#Preview {
    IMCView()
    //
}
