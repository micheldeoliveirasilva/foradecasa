//
//  feed.swift
//  foradecasa
//
//  Created by Michel de Oliveira Silva on 19/05/26.
//

import SwiftUI
import SwiftData

struct Feed: View {
    
    @Environment(\.modelContext) var modelContext
    @Query var posts: [Post]
    
    @Binding var postsList: [Post]
    
    //    @State private var showingAddScreen = false
    
    var body: some View {
        
        ScrollView {
            VStack {
                ForEach(postsList, id:\.self) { post in
                    
                    PostView(
                        name: post.user?.name ?? "",
                        placeName: post.placeName,
                        type: post.type,
                        tag: post.tag,
                        review: post.review ,
                        profilepic: post.user?.profilepic ??  "person.crop.circle.fill",
                        picture: post.pictures ?? [],
                        average: average(post.ratingDrinks ?? 0, post.ratingFood ?? 0, post.ratingPrice ?? 0, post.ratingService ?? 0)
                    )
                }
            }
        }
    }
    
    func average(_ ratingDrinks: Int, _ ratingFood: Int, _ ratingPrice: Int, _ ratingService: Int) -> Int {
        
        return (ratingDrinks + ratingFood + ratingPrice + ratingService)/4
        
    }
}
        
        //#Preview {
        //    Feed()
        //}
