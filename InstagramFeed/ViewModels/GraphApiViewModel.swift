//
//  GraphApiViewModel.swift
//  InstagramFeed
//
//  Created by Baby Chandana Kamalapuram on 10/05/26.
//

//import Foundation
//
//@MainActor
//final class InstagramFeedViewModel: ObservableObject {
//    
//    @Published var posts: [InstagramPost] = []
//    
//    private let service = InstagramService()
//    
//    func loadPosts() {
//        let token = "964616472828163|I_bY_zMLXmbTaReE-hUe6A0-6EQ"
//        
//        service.fetchInstagramPosts(token: token) { [weak self] posts in
//            self?.posts = posts
//        }
//    }
//}

//import Foundation
//
//@MainActor
//final class InstagramFeedViewModel: ObservableObject {
//    
//    @Published var posts: [InstagramPost] = []
//    
//    private let service = InstagramService()
//    
//    func loadPosts() {
//        
//        let token = "964616472828163|I_bY_zMLXmbTaReE-hUe6A0-6EQ"
//        
//        service.fetchInstagramPosts(token: token) { [weak self] posts in
//            self?.posts = posts
//        }
//    }
//}

import Foundation

@MainActor
final class InstagramFeedViewModel: ObservableObject {
    
    @Published var posts: [InstagramPost] = []
    
    private let service =
    InstagramService()
    
    
    func loadPosts() {
        
        // IMPORTANT
        // PUT REAL ACCESS TOKEN
        
        let token = "964616472828163|I_bY_zMLXmbTaReE-hUe6A0-6EQ"
    
        
        
        service.fetchInstagramPosts(
            token: token
        ) { [weak self] posts in
            
            self?.posts = posts
            
            print(
                "TOTAL POSTS:",
                posts.count
            )
        }
    }
}
