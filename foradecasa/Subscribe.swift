//
//  subscribe.swift
//  foradecasa
//
//  Created by Michel de Oliveira Silva on 19/05/26.
//

import SwiftUI
import PhotosUI
import SwiftData

struct Subscribe: View {
    
    @Environment(\.modelContext) var modelContext
    
    
    @State var username: String = ""
    @State var name: String = ""
    
    var body: some View {
        
        NavigationStack {
            
            Form {
                Text("Adicione sua foto de perfil")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("PhotosPicker")
                // preciso aprender a usar isso
                
                Section(header: Text("Faça seu cadastro")) {
                    Text("Escreva seu nome")
                    TextEditor(text: $name)
                    Text("Escreva seu username")
                    TextEditor(text: $username)
                    
                    Section {
                        Button("Salvar") {
                            
                            let newUser = User(
                                name: name,
                                username: username
                            )
                            
                            
                            modelContext.insert(newUser) // add dinamico no model
                        }
                    }
                    NavigationLink(destination: TabBar()) {
                                        Text("Ir para a próxima tela")
                                            .padding()
                                            .background(Color.orange)
                                            .foregroundColor(.white)
                                            .cornerRadius(50)
                                    }

                }
                .modelContainer(for: User.self)
            }
            
        }
        
    }
}
        
        #Preview {
            Subscribe()
        }
