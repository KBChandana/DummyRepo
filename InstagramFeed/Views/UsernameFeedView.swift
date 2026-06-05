//
//  UsernameFeedView.swift
//  InstagramFeed
//
//  Created by Baby Chandana Kamalapuram on 08/05/26.
//


//import SwiftUI
//
//struct UsernameFeedView: View {
//    
//    let username: String
//    
//    @StateObject private var vm = InstagramFeedViewModel()
//    
//    var body: some View {
//        
//        VStack {
//            
//            if vm.posts.isEmpty {
//                
//                ProgressView()
//                
//            } else {
//                
//                Text(username)
//                    .font(.title)
//                
//                ScrollView {
//                    
//                    LazyVStack {
//                        
//                        ForEach(vm.posts, id: \.shortcode) { post in
//                            
//                            CarouselView(post: post)
//                        }
//                    }
//                }
//            }
//        }
//        .task {
//            await vm.fetchPostFromShortcode(username)
//        }
//    }
//}

//import SwiftUI
//
//struct UsernameFeedView: View {
//    
//    let shortcode: String
//    
//    @ObservedObject var vm:
//    InstagramFeedViewModel
//    
//    @State private var selectedPost:
//    InstagramPost?
//    
//    private let columns = [
//        GridItem(.flexible(), spacing: 2),
//        GridItem(.flexible(), spacing: 2),
//        GridItem(.flexible(), spacing: 2)
//    ]
//    
//    var body: some View {
//        
//        ScrollView {
//            
//            LazyVGrid(
//                columns: columns,
//                spacing: 2
//            ) {
//                
//                ForEach(vm.posts) { post in
//                    
//                    PostGridItemView(post: post)
//                        .onTapGesture {
//                            
//                            selectedPost = post
//                        }
//                }
//            }
//        }
//        .navigationTitle("Royal Enfield")
//        .navigationBarTitleDisplayMode(.inline)
//        
//        .task {
//            
//            await vm.addPostFromShortcode(
//                shortcode: shortcode
//            )
//        }
//        
//        
//        // OPEN CAROUSEL
//        
//        .fullScreenCover(
//            item: $selectedPost
//        ) { post in
//            
//            CarouselView(post: post)
//        }
//    }
//}
