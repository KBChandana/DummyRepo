//
//  PostGridItemView.swift
//  InstagramFeed
//
//  Created by Baby Chandana Kamalapuram on 06/05/26.
//

//import SwiftUI
//
//struct PostGridItemView: View {
//    
//    let post: InstagramPost
//    
//    var body: some View {
//        ZStack(alignment: .topTrailing) {
//            
//            if let firstMedia = post.mediaList.first {
//                AsyncImage(url: URL(string: firstMedia.url)) { image in
//                    image
//                        .resizable()
//                        .scaledToFill()
//                } placeholder: {
//                    Rectangle()
//                        .fill(Color.gray.opacity(0.2))
//                        .overlay {
//                            ProgressView()
//                        }
//                }
//                .frame(height: 130)
//                .frame(maxWidth: .infinity)
//                .clipped()
//            }
//            
//            HStack(spacing: 6) {
//                if post.mediaList.first?.isVideo == true {
//                    Image(systemName: "play.fill")
//                        .foregroundColor(.white)
//                }
//                
//                if post.mediaList.count > 1 {
//                    Image(systemName: "square.on.square")
//                        .foregroundColor(.white)
//                }
//            }
//            .padding(6)
//        }
//    }
//}
//import SwiftUI
//
//struct PostGridItemView: View {
//    
//    let post: InstagramPost
//    
//    var body: some View {
//        
//        ZStack(alignment: .topTrailing) {
//            
//            if let firstMedia = post.mediaList.first {
//                
//                AsyncImage(
//                    url: URL(string: firstMedia.url)
//                ) { image in
//                    
//                    image
//                        .resizable()
//                        .scaledToFill()
//                    
//                } placeholder: {
//                    
//                    Rectangle()
//                        .fill(Color.gray.opacity(0.2))
//                        .overlay {
//                            ProgressView()
//                        }
//                }
//                .frame(height: 130)
//                .frame(maxWidth: .infinity)
//                .clipped()
//            }
//            
//            
//            HStack(spacing: 6) {
//                
//                if post.mediaList.first?.isVideo == true {
//                    
//                    Image(systemName: "play.fill")
//                        .foregroundColor(.white)
//                }
//                
//                if post.mediaList.count > 1 {
//                    
//                    Image(systemName: "square.on.square")
//                        .foregroundColor(.white)
//                    
//                    Text("\(post.mediaList.count)")
//                        .font(.caption2)
//                        .foregroundColor(.white)
//                }
//            }
//            .padding(6)
//        }
//        .frame(height: 130)
//        .clipped()
//    }
//}
