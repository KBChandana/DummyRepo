//
//  InstagramFeedView.swift
//  InstagramFeed
//
//  Created by Baby Chandana Kamalapuram on 07/05/26.
//

//import SwiftUI
//
//struct InstagramFeedView: View {
//    
//    @StateObject private var viewModel =
//    InstagramFeedViewModel()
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
//                ForEach(viewModel.posts) { post in
//                    
//                    PostGridItemView(post: post)
//                        .onTapGesture {
//                            selectedPost = post
//                        }
//                }
//            }
//        }
//        .navigationTitle("Royal Enfield")
//        .navigationBarTitleDisplayMode(.inline)
//        .task {
//            await viewModel.fetchMultiplePosts()
//        }
//        .fullScreenCover(
//            item: $selectedPost
//        ) { post in
//            
//             CarouselView(post: post)
//        }
//    }
//}
//
////import SwiftUI
////
////struct InstagramFeedView: View {
////
////
////@StateObject private var viewModel =
////InstagramFeedViewModel()
////
////private let columns = [
////    GridItem(.flexible(), spacing: 2),
////    GridItem(.flexible(), spacing: 2),
////    GridItem(.flexible(), spacing: 2)
////]
////
////var body: some View {
////
////    ScrollView {
////
////        LazyVGrid(
////            columns: columns,
////            spacing: 2
////        ) {
////
////            ForEach(viewModel.posts) { post in
////
////                NavigationLink {
////
////                    CarouselView(post: post)
////
////                } label: {
////
////                    PostGridItemView(post: post)
////                }
////            }
////        }
////    }
////    .navigationTitle("Royal Enfield")
////    .navigationBarTitleDisplayMode(.inline)
////    .task {
////        await viewModel.fetchMultiplePosts()
////    }
////}
////
////
////}
////
//////import SwiftUI
//////
//////struct InstagramFeedView: View {
//////
//////
//////@ObservedObject var viewModel:
//////InstagramFeedViewModel
//////
//////@State private var showAddSheet = false
//////
//////@State private var postInput = ""
//////
//////private let columns = [
//////    GridItem(.flexible(), spacing: 2),
//////    GridItem(.flexible(), spacing: 2),
//////    GridItem(.flexible(), spacing: 2)
//////]
//////
//////var body: some View {
//////    
//////    ScrollView {
//////        
//////        LazyVGrid(
//////            columns: columns,
//////            spacing: 2
//////        ) {
//////            
//////            ForEach(viewModel.posts) { post in
//////                
//////                NavigationLink {
//////                    
//////                    CarouselView(post: post)
//////                    
//////                } label: {
//////                    
//////                    PostGridItemView(post: post)
//////                }
//////            }
//////        }
//////    }
//////    .navigationTitle("Royal Enfield")
//////    .navigationBarTitleDisplayMode(.inline)
//////    
//////    .toolbar {
//////        
//////        ToolbarItem(
//////            placement: .topBarTrailing
//////        ) {
//////            
//////            Button {
//////                
//////                showAddSheet = true
//////                
//////            } label: {
//////                
//////                Image(systemName: "plus")
//////            }
//////        }
//////    }
//////    
//////    .sheet(isPresented: $showAddSheet) {
//////        
//////        NavigationStack {
//////            
//////            VStack(spacing: 20) {
//////                
//////                TextField(
//////                    "Enter shortcode or URL",
//////                    text: $postInput
//////                )
//////                .textFieldStyle(.roundedBorder)
//////                
//////                Button("Add Post") {
//////                    
//////                    Task {
//////                        
//////                        guard !postInput.isEmpty
//////                        else { return }
//////                        
//////                        await viewModel.addPost(
//////                            from: postInput
//////                        )
//////                        
//////                        postInput = ""
//////                        
//////                        showAddSheet = false
//////                    }
//////                }
//////                
//////                Spacer()
//////            }
//////            .padding()
//////            .navigationTitle("Add Post")
//////        }
//////    }
//////}
//////
//////
//////}
