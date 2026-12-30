//
//  UserSession.swift
//  DemoProject
//
//  Created by Farrukh on 30/12/2026.
//

class UserSession {
    var name : String
    var id: Int?
    init(name: String = "", id: Int? = nil) {
        self.name = name
        self.id = id
    }
}
