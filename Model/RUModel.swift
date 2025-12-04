//
//  RUModel.swift
//  SP_SwiftUI_Concurrency
//
//  Created by Willy Hsu on 2025/12/3.
//

import Foundation

struct RUResponse: Codable {
    let results: [RUUser]
    let info: RUInfo
}

struct RUUser: Codable {
    let gender: String
    let name: RUName
    let location: RULocation
    let email: String
    let login: RULogin
    let dob: RUDOB
    let registered: RURegistered
    let phone: String
    let cell: String
    let id: RUID
    let picture: RUPicture
    let nat: String
}

struct RUName: Codable {
    let title: String
    let first: String
    let last: String
}

struct RULocation: Codable {
    let street: RUStreet
    let city: String
    let state: String
    let country: String
    let postcode: Int
    let coordinates: RUCoordinates
    let timezone: RUTimezone
}

struct RUStreet: Codable {
    let number: Int
    let name: String
}

struct RUCoordinates: Codable {
    let latitude: String
    let longitude: String
}

struct RUTimezone: Codable {
    let offset: String
    let description: String
}

struct RULogin: Codable {
    let uuid: String
    let username: String
    let password: String
    let salt: String
    let md5: String
    let sha1: String
    let sha256: String
}

struct RUDOB: Codable {
    let date: String
    let age: Int
}

struct RURegistered: Codable {
    let date: String
    let age: Int
}

struct RUID: Codable {
    let name: String?
    let value: String?
}

struct RUPicture: Codable {
    let large: String
    let medium: String
    let thumbnail: String
}

struct RUInfo: Codable {
    let seed: String
    let results: Int
    let page: Int
    let version: String
}

