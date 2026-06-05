//
//  InstagramModels.swift
//  InstagramFeed
//
//  Created by Baby Chandana Kamalapuram on 10/05/26.
//
//import Foundation
//
//struct InstagramMediaResponse: Codable {
//    let data: [InstagramPost]
//}
//
//struct InstagramPost: Codable {
//    let id: String
//    let caption: String?
//    let mediaUrl: String
//    let mediaType: String
//
//    enum CodingKeys: String, CodingKey {
//        case id, caption
//        case mediaUrl = "media_url"
//        case mediaType = "media_type"
//    }
//}

import Foundation

struct InstagramMediaResponse: Codable {
    
    let data: [InstagramPost]
}

struct InstagramPost: Codable, Identifiable {
    
    let id: String
    
    let caption: String?
    
    let mediaUrl: String
    
    let mediaType: String
    
    
    enum CodingKeys: String, CodingKey {
        
        case id
        
        case caption
        
        case mediaUrl = "media_url"
        
        case mediaType = "media_type"
    }
}
