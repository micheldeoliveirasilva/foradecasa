//
//  PostView.swift
//  foradecasa
//
//  Created by Michel de Oliveira Silva on 21/05/26.
//

import SwiftData
import SwiftUI

struct PostView: View {
    var name: String = "Luisa"
    var placeName: String = "Vila da Amizade"
    var type: [String] = ["Restaurante"]
    var tag: [String] = ["Casual", "Bar"]
    var review: String =
        "Gosto muito do Vila Amizade, eles têm um ambiente muito aconchegante e muitas opções no cardápio. Já fui em ambas as unidades, de Casa Forte e das Graças, gosto das duas, mas ainda prefiro a de Casa Forte, que fica na praça. Nessa unidade eles também tem parcerias com mais uma empresa de sorvete e você pode pedir seu croissaint com sorvete por cima. Eu gosto muito do hamburguer e das tortas que eles vendem e meu namorado ama a massa folheada de frutas vermelhas."
    var profilepic: String
    var picture: [String] = []
    @State var average: Int
    
    
    // let media = (i1 + i2 + i3 + i4) / 4

    var body: some View {

        @Environment(\.modelContext) var modelContext

        //        @State var username: String = ""
        //        // @State var name: String = ""
        //        @State var place: String = ""
        //        @State var review: String = ""

        GroupBox {
            VStack(alignment: .leading, spacing: 15) {
                
                HStack {
                    if profilepic == "person.crop.circle.fill" {
                        Image(systemName: profilepic) // pega do sistema SF s
                            .resizable()
                            .scaledToFill()
                            .frame(width: 100, height: 100)
                            .cornerRadius(100)
                    } else {
                        Image(profilepic) // pega do asstes
                            .resizable()
                            .scaledToFill()
                            .frame(width: 100, height: 100)
                            .cornerRadius(100)
                    }
                    
                    
                    
                    VStack(alignment: .leading) {
                        HStack {
                            Text(name)
                                .font(.system(size: 20, weight: .light))
                            
                            Text("visitou")
                                .font(
                                    .system(size: 15, weight: .light)
                                    .italic()
                                )
                        }
                        
                        HStack {
                            Text(placeName)
                                .font(.largeTitle)
                                .bold()
                        }
                    }
                    
                }
                
                ScrollView (.horizontal, showsIndicators: false) {
                    
                    LazyHGrid(rows: [GridItem()]) {                    ForEach(type, id: \.self) { type in
                        Text(type)
                    }
                    ForEach(tag, id: \.self) { tag in
                        Text(tag)
                    }
                }
                    .frame(height: 20)
            }
                .font(.system(size: 14, weight: .light))
                
                HStack {
                    Rating(rating: $average)
                }
                
                Text(review)
                
                ScrollView (.horizontal) {
                    
                    LazyHGrid(rows: [GridItem()]) {
                        ForEach(picture, id: \.self) { pic in
                            Image(pic)
                                .resizable()
                                .frame(width: 100, height: 100)
                        }
                        //                    ForEach(picture, id: \.self) { pic in
                        //                        Image(pic)
                        //                            .resizable()
                        //                            .frame(width: 100, height: 100)
                        //                    }
                        //                    VStack {
                        //                        ForEach(picture, id: \.self) { pic in
                        //                            Image(pic)
                        //                                .resizable()
                        //                                .frame(width: 50, height: 50)
                        //                        }
                        //                        ForEach(picture, id: \.self) { pic in
                        //                            Image(pic)
                        //                                .resizable()
                        //                                .frame(width: 50, height: 50)
                        //                        }                    }
                        //
                        //                    VStack {
                        //                        ForEach(picture, id: \.self) { pic in
                        //                            Image(pic)
                        //                                .resizable()
                        //                                .frame(width: 50, height: 50)
                        //                        }
                        //                        ForEach(picture, id: \.self) { pic in
                        //                            Image(pic)
                        //                                .resizable()
                        //                                .frame(width: 50, height: 50)
                        //                        }                    }
                    }
                }
                
            }
        }
        .padding()

    }
}

//#Preview {
//    PostView(name: "Michel")
//}
