//
//  MediaPageView.swift
//  InstagramFeed
//
//  Created by Baby Chandana Kamalapuram on 06/05/26.
//

//import SwiftUI
//
//struct MediaPageView: View {
//    
//    let media: InstagramMedia
//    
//    var body: some View {
//        
//        Group {
//            
//            if media.isVideo {
//                
//                if let url = URL(string: media.url) {
//                    
//                    InstagramVideoPlayer(
//                        videoURL: url
//                    )
//                    
//                } else {
//                    
//                    Text("Invalid Video")
//                        .foregroundColor(.white)
//                }
//                
//            } else {
//                
//                AsyncImage(
//                    url: URL(string: media.url)
//                ) { image in
//                    
//                    image
//                        .resizable()
//                        .scaledToFit()
//                        .frame(maxWidth: .infinity, maxHeight: .infinity)
//                        .clipped()
//                    
//                } placeholder: {
//                    
//                    ProgressView()
//                        .tint(.white)
//                }
//            }
//        }
//        .background(Color.black)
//        
//    }
//}
//
//
//
////import SwiftUI
////
////struct MediaPageView: View {
////    
////    let media: InstagramMedia
////    
////    var body: some View {
////        
////        Group {
////            
////            if media.isVideo {
////                
////                if let url = URL(string: media.url), !media.url.isEmpty {
////                    
////                    InstagramVideoPlayer(videoURL: url)
////                    
////                } else {
////                    
////                    placeholderView
////                }
////                
////            } else {
////                
////                if let url = URL(string: media.url), !media.url.isEmpty {
////                    
////                    AsyncImage(url: url) { image in
////                        
////                        image
////                            .resizable()
////                            .scaledToFill()
////                            .clipped()
////                        
////                    } placeholder: {
////                        
////                        ProgressView().tint(.white)
////                    }
////                    
////                } else {
////                    
////                    placeholderView
////                }
////            }
////        }
////        .background(Color.black)
////    }
////    
////    private var placeholderView: some View {
////        ZStack {
////            Color.black
////            Image(systemName: "photo")
////                .foregroundColor(.white.opacity(0.6))
////        }
////    }
////}
