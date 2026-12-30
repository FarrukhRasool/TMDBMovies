//
//  Profile.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//

class Profile {
    static let shared = Profile()
    init() { }

    var name: String = ""
    var id: Int? = nil
}
