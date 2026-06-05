//
//  CarouselView.swift
//  InstagramFeed
//
//  Created by Baby Chandana Kamalapuram on 07/05/26.
//

//import SwiftUI
//import AVKit
//
//struct CarouselView: View {
//    
//    let post: InstagramPost
//    
//    @Environment(\.dismiss) private var dismiss
//    
//    @State private var selectedIndex = 0
//    
//    var body: some View {
//        
//        ZStack {
//            
//            Color.black
//                .ignoresSafeArea()
//            
//            VStack(spacing: 0) {
//                
//                headerView
//                
//                Spacer()
//                
//
//                
//                TabView(selection: $selectedIndex) {
//                    
//                    ForEach(
//                        Array(post.mediaList.enumerated()),
//                        id: \.element.id
//                    ) { index, media in
//                        
//                        ZStack(alignment: .topTrailing) {
//                            
//                            MediaPageView(media: media)
//
//                            if post.mediaList.count > 1 {
//                                
//                                Text(
//                                    "\(selectedIndex + 1)/\(post.mediaList.count)"
//                                )
//                                .font(.caption)
//                                .fontWeight(.semibold)
//                                .foregroundColor(.white)
//                                .padding(.horizontal, 10)
//                                .padding(.vertical, 5)
//                                .background(
//                                    Color.black.opacity(0.75)
//                                )
//                                .clipShape(Capsule())
//                                .padding(.top, 15)
//                                .padding(.trailing, 15)
//                            }
//                        }
//                        .tag(index)
//                    }
//                }
//                .tabViewStyle(
//                    .page(indexDisplayMode: .never)
//                )
//                
//                
//                Spacer()
//                
//                
//            }
//        }
//    }
//    
//
//    
//    private var headerView: some View {
//        
//        HStack {
//            
//            Text(post.username)
//                .font(.headline)
//                .foregroundColor(.white)
//            
//            Spacer()
//            
//            Button {
//                dismiss()
//            } label: {
//                
//                Image(systemName: "xmark")
//                    .font(.system(size: 16, weight: .medium))
//                    .foregroundColor(.white)
//            }
//        }
//        .padding()
//    }
//    

//
//    private var captionView: some View {
//
//        ScrollView {
//
//            VStack(alignment: .leading, spacing: 10) {
//
//                Text(post.caption)
//                    .foregroundColor(.white)
//                    .font(.body)
//                    .frame(
//                        maxWidth: .infinity,
//                        alignment: .leading
//                    )
//            }
//            .padding()
//        }
//        .frame(maxHeight: 140)
//    }
//}

