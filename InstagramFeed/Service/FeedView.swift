//
//  FeedView.swift
//  InstagramFeed
//
//  Created by Baby Chandana Kamalapuram on 10/05/26.
//

//import SwiftUI
//
//struct FeedView: View {
//    
//    @StateObject private var viewModel = InstagramFeedViewModel()
//    
//    var body: some View {
//        
//        ScrollView {
//            VStack {
//                Text("hiiii")
//                ForEach(viewModel.posts, id: \.id) { post in
//                    
//                    VStack(alignment: .leading) {
//                        
//                        AsyncImage(url: URL(string: post.mediaUrl)) { image in
//                            image
//                                .resizable()
//                                .scaledToFill()
//                        } placeholder: {
//                            ProgressView()
//                        }
//                        .frame(height: 300)
//                        .clipped()
//                        
//                        if let caption = post.caption {
//                            Text(caption)
//                                .padding()
//                        }
//                    }
//                }
//            }
//        }
//        .onAppear {
//            viewModel.loadPosts()
//        }
//    }
//}

//import SwiftUI
//
//struct FeedView: View {
//    
//    @StateObject private var viewModel = InstagramFeedViewModel()
//    
//    var body: some View {
//        
//        ScrollView {
//            VStack {
//                
//                ForEach(viewModel.posts, id: \.id) { post in
//                    
//                    VStack(alignment: .leading) {
//                        
//                        AsyncImage(url: URL(string: post.mediaUrl)) { phase in
//                            switch phase {
//                            case .success(let image):
//                                image
//                                    .resizable()
//                                    .scaledToFill()
//                            case .failure(_):
//                                Color.gray
//                            default:
//                                ProgressView()
//                            }
//                        }
//                        .frame(height: 300)
//                        .clipped()
//                        
//                        if let caption = post.caption {
//                            Text(caption)
//                                .padding()
//                        }
//                    }
//                }
//            }
//        }
//        .onAppear {
//            viewModel.loadPosts()
//        }
//    }
//}

import SwiftUI
import AVKit

struct FeedView: View {
    
    @StateObject private var viewModel =
    InstagramFeedViewModel()
    
    var body: some View {
        
        ScrollView {
            
            LazyVStack(spacing: 20) {
                
                ForEach(viewModel.posts) { post in
                    
                    VStack(alignment: .leading) {

                        
                        if post.mediaType == "VIDEO" {
                            
                            if let url =
                                URL(string: post.mediaUrl) {
                                
                                VideoPlayer(
                                    player: AVPlayer(url: url)
                                )
                                .frame(height: 350)
                            }
                            
                        } else {
     
                            
                            AsyncImage(
                                url: URL(string: post.mediaUrl)
                            ) { phase in
                                
                                switch phase {
                                    
                                case .success(let image):
                                    
                                    image
                                        .resizable()
                                        .scaledToFill()
                                    
                                case .failure(_):
                                    
                                    Color.gray
                                    
                                default:
                                    
                                    ProgressView()
                                }
                                
                            }
                            .frame(height: 350)
                            .clipped()
                        }
                        
                        
                        
                        if let caption =
                            post.caption {
                            
                            Text(caption)
                                .padding(.horizontal)
                        }
                    }
                }
            }
        }
        .navigationTitle("Instagram Feed")
        .task {
            
            viewModel.loadPosts()
        }
    }
}
