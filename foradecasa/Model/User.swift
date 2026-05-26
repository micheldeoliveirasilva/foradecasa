//
//  User.swift
//  foradecasa
//
//  Created by Michel de Oliveira Silva on 19/05/26.
//

import SwiftUI
import SwiftData

@Model
class User {
    
    var name: String
    var username: String
    var profilepic: String

    init(name:String, username: String, profilepic: String) {
        self.name = name
        self.username = username
        self.profilepic = profilepic
    }
    
    init(name:String, username: String) {
        self.name = name
        self.username = username
        self.profilepic =  "person.crop.circle.fill"

    }

    
    
    
}

#Preview {}
