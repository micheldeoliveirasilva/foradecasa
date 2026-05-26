//
//  myreview.swift
//  foradecasa
//
//  Created by Michel de Oliveira Silva on 19/05/26.
//

import SwiftUI
import SwiftData
struct AddPost: View {
    
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    
    @State private var placeName: String = ""
    @State private var type: String = "Restaurante"
    @State private var tag: String = ""
    @State private var review: String = "Casual"
    @State private var ratingFood: Int = 1
    @State private var ratingDrinks: Int = 1
    @State private var ratingService: Int = 1
    @State private var ratingPrice: Int = 1
    
    let types = ["Restaurante", "Bar", "Cafeteria", "Vida Noturna"]
    let tags = [ "Casual", "Elegante", "Insalubre", "Jovem", "Gourmet", "Café da Manhã", "Almoço", "Jantar", "Café da Tarde",
                "Street Food", "Regional", "Romântico", "Cultural", "Alternativo", "Descolado", "Retrô", "Familiar", "LGBTQIA+", "Pet-friendly",
                "Tem opcões vegetarianas", "Temático", "Moderno"]
    
    @Binding var postsList: [Post]
    
    var body: some View {
        
        NavigationStack {
            Form {
                Section(header: Text("Local")) {
                    
                    Picker("Tipo de Local", selection: $type) {
                        ForEach(types, id: \.self) {
                            Text($0)
                        }
                    }
                    Picker("Selecione Tags", selection: $tag) {
                        ForEach(tags, id: \.self) {
                            Text($0)
                        }
                    }
                    Text("Escreva o nome do local")
                    TextEditor(text: $placeName)
                }
                
                Section(header: Text("Avaliações")) {
                    Text("Avalie a comida")
                    Rating(rating: $ratingFood)
                    Text("Avalie a bebida")
                    Rating(rating: $ratingDrinks)
                    Text("Avalie o atendimento")
                    Rating(rating: $ratingService)
                    Text("Avalie o custo benefício")
                    Rating(rating: $ratingPrice)
                    
                }
                
                Section(header: Text("Review")) {
                    Text("Escreva sua avaliação")
                    TextEditor(text: $review)
                
                    // não sei pq nao consegui usar o textfield
                    
                }
                
                Section {
                    Button("Salvar") {
                        let newReview = Post(
                            user: nil,
                            placeName: placeName,
                            type: [type],
                            tag: [tag],
                            review: review,
                            ratingFood: ratingFood,
                            ratingDrinks: ratingDrinks,
                            ratingService: ratingService,
                            ratingPrice: ratingPrice,
                            pictures: nil
                        )
                    
                        
                        modelContext.insert(newReview) // add dinamico no model
                        postsList.insert(newReview, at: 0)// add estatico no array de posts
                        dismiss()
                    }
                }
                
            }
        } .navigationTitle("Review") //nao funciona?
        }
    }


//#Preview {
//    AddPost(, postsList: )
//}
