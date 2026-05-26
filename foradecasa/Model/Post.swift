//
//  Place.swift
//  foradecasa
//
//  Created by Michel de Oliveira Silva on 20/05/26.
//

import SwiftUI
import SwiftData

@Model
class Post {
    
    var user: User?
    var placeName: String
    var type: [String]
    var tag: [String]
    var review: String
    var ratingFood: Int?
    var ratingDrinks: Int?
    var ratingService: Int?
    var ratingPrice: Int?
    var pictures: [String]?
    
    init(
        user: User?,
        placeName: String,
        type: [String] = [],
        tag: [String] = [],
        review: String,
        ratingFood: Int?,
        ratingDrinks: Int?,
        ratingService: Int?,
        ratingPrice: Int?,
        pictures: [String]?
    ) {
        self.user = user
        self.placeName = placeName
        self.type = type
        self.tag = tag
        self.review = review
        self.ratingFood = ratingFood
        self.ratingDrinks = ratingDrinks
        self.ratingService = ratingService
        self.ratingPrice = ratingPrice
        self.pictures = pictures
    }
    
    
    
    
}

//    #Preview {}
