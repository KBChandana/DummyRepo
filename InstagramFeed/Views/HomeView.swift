//
//  HomeView.swift
//  InstagramFeed
//
//  Created by Baby Chandana Kamalapuram on 07/05/26.
//

//import SwiftUI
//
//struct HomeView: View {
//    
//    @State private var navigateToFeed = false
//    
//    var body: some View {
//        
//        NavigationStack {
//            
//            VStack(alignment: .leading) {
//                
//                
//                ScrollView(
//                    .horizontal,
//                    showsIndicators: false
//                ) {
//                    
//                    HStack {
//                        
//                        VStack(spacing: 6) {
//                            
//                            ZStack {
//                                
//                         
//                                
//                                Circle()
//                                    .stroke(
//                                        LinearGradient(
//                                            colors: [
//                                                .red,
//                                                .black,
//                                               
//                                            ],
//                                            startPoint: .topLeading,
//                                            endPoint: .bottomTrailing
//                                        ),
//                                        lineWidth: 3
//                                    )
//                                    .frame(
//                                        width: 72,
//                                        height: 72
//                                    )
//                                
//                         
//                                
//                                Image("royalenfield 1")
//                                    .resizable()
//                                    .scaledToFill()
//                                    .frame(
//                                        width: 64,
//                                        height: 64
//                                    )
//                                    .clipShape(Circle())
//                            }
//                            
//                            
//                  
//                            
//                            Text("RE")
//                                .font(.caption2)
//                        }
//                        .onTapGesture {
//                            navigateToFeed = true
//                        }
//                        
//                        Spacer()
//                    }
//                    .padding(.horizontal)
//                }
//                .padding(.top, 10)
//                
//                
//                Spacer()
//            }
//            .frame(
//                maxWidth: .infinity,
//                alignment: .leading
//            )
//            .navigationTitle("Home")
//            .navigationDestination(
//                isPresented: $navigateToFeed
//            ) {
//                
//                InstagramFeedView()
//            }
//        }
//    }
//}
//
//
////import SwiftUI
////
////struct HomeView: View {
////
////
////@State private var navigateToFeed = false
////
////@State private var showAddSheet = false
////
////@State private var postInput = ""
////
////@StateObject private var viewModel =
////InstagramFeedViewModel()
////
////var body: some View {
////    
////    NavigationStack {
////        
////        ZStack(alignment: .bottomTrailing) {
////            
////            VStack(alignment: .leading) {
////                
////                ScrollView(
////                    .horizontal,
////                    showsIndicators: false
////                ) {
////                    
////                    HStack {
////                        
////                        VStack(spacing: 6) {
////                            
////                            ZStack {
////                                
////                                Circle()
////                                    .stroke(
////                                        LinearGradient(
////                                            colors: [
////                                                .red,
////                                                .black
////                                            ],
////                                            startPoint: .topLeading,
////                                            endPoint: .bottomTrailing
////                                        ),
////                                        lineWidth: 3
////                                    )
////                                    .frame(
////                                        width: 72,
////                                        height: 72
////                                    )
////                                
////                                Image("royalenfield 1")
////                                    .resizable()
////                                    .scaledToFill()
////                                    .frame(
////                                        width: 64,
////                                        height: 64
////                                    )
////                                    .clipShape(Circle())
////                            }
////                            
////                            Text("RE")
////                                .font(.caption2)
////                        }
////                        .onTapGesture {
////                            navigateToFeed = true
////                        }
////                        
////                        Spacer()
////                    }
////                    .padding(.horizontal)
////                }
////                .padding(.top, 10)
////                
////                Spacer()
////            }
////            .frame(
////                maxWidth: .infinity,
////                alignment: .leading
////            )
////            .navigationTitle("Home")
////            
////            .navigationDestination(
////                isPresented: $navigateToFeed
////            ) {
////                
////                InstagramFeedView(
////                    viewModel: viewModel
////                )
////            }
////            
////            
////            // FLOATING PLUS BUTTON
////            
////            Button {
////                
////                showAddSheet = true
////                
////            } label: {
////                
////                Image(systemName: "plus")
////                    .font(
////                        .system(
////                            size: 24,
////                            weight: .bold
////                        )
////                    )
////                    .foregroundColor(.white)
////                    .frame(width: 65, height: 65)
////                    .background(Color.black)
////                    .clipShape(Circle())
////                    .shadow(radius: 5)
////            }
////            .padding()
////        }
////        .sheet(isPresented: $showAddSheet) {
////            
////            NavigationStack {
////                
////                VStack(spacing: 20) {
////                    
////                    TextField(
////                        "Enter shortcode or URL",
////                        text: $postInput
////                    )
////                    .textFieldStyle(.roundedBorder)
////                    
////                    Button("Load Feed") {
////                        
////                        Task {
////                            
////                            guard !postInput.isEmpty
////                            else { return }
////                            
////                            await viewModel.addPost(
////                                from: postInput
////                            )
////                            
////                            postInput = ""
////                            
////                            showAddSheet = false
////                            
////                            navigateToFeed = true
////                        }
////                    }
////                    
////                    Spacer()
////                }
////                .padding()
////                .navigationTitle("Add Post")
////            }
////        }
////    }
////}
////
////
////}

//import SwiftUI
//
//struct HomeView: View {
//    
//    @State private var navigateToFeed = false
//    @StateObject private var vm = InstagramFeedViewModel()
//    @State private var selectedShortcode = ""
//    
//    // NEW STATES
//    @State private var showAddSheet = false
//    @State private var shortcodeInput = ""
//    @State private var navigateToShortcodeFeed = false
//    
//    var body: some View {
//        
//        NavigationStack {
//            
//            ZStack(alignment: .bottomTrailing) {
//                
//                VStack(alignment: .leading) {
//                    
//                    // EXISTING STORY UI
//                    ScrollView(
//                        .horizontal,
//                        showsIndicators: false
//                    ) {
//                        
//                        HStack {
//                            
//                            VStack(spacing: 6) {
//                                
//                                ZStack {
//                                    
//                                    Circle()
//                                        .stroke(
//                                            LinearGradient(
//                                                colors: [.red, .black],
//                                                startPoint: .topLeading,
//                                                endPoint: .bottomTrailing
//                                            ),
//                                            lineWidth: 3
//                                        )
//                                        .frame(
//                                            width: 72,
//                                            height: 72
//                                        )
//                                    
//                                    Image("royalenfield 1")
//                                        .resizable()
//                                        .scaledToFill()
//                                        .frame(
//                                            width: 64,
//                                            height: 64
//                                        )
//                                        .clipShape(Circle())
//                                }
//                                
//                                Text("RE")
//                                    .font(.caption2)
//                            }
//                            .onTapGesture {
//                                navigateToFeed = true
//                            }
//                            
//                            Spacer()
//                        }
//                        .padding(.horizontal)
//                    }
//                    .padding(.top, 10)
//                    
//                    Spacer()
//                }
//                .frame(
//                    maxWidth: .infinity,
//                    alignment: .leading
//                )
//                .navigationTitle("Home")
//                
//                
//                // EXISTING FEED
//                .navigationDestination(
//                    isPresented: $navigateToFeed
//                ) {
//                    
//                    InstagramFeedView()
//                }
//                
//                
//                // NEW SHORTCODE FEED
//                .navigationDestination(
//                    isPresented: $navigateToShortcodeFeed
//                ) {
//                    
////                    UsernameFeedView(
////                        shortcode: shortcodeInput,
////                        vm: vm
////                    )
//                    UsernameFeedView(
//                        shortcode: selectedShortcode,
//                        vm: vm
//                    )
//                }
//                
//                
//                // PLUS BUTTON
//                Button {
//                    
//                    showAddSheet = true
//                    
//                } label: {
//                    
//                    Image(systemName: "plus")
//                        .font(
//                            .system(
//                                size: 24,
//                                weight: .bold
//                            )
//                        )
//                        .foregroundColor(.white)
//                        .frame(width: 65, height: 65)
//                        .background(Color.black)
//                        .clipShape(Circle())
//                        .shadow(radius: 5)
//                }
//                .padding()
//            }
//            
//            
//            // SHORTCODE INPUT SHEET
//            .sheet(isPresented: $showAddSheet) {
//                
//                VStack(spacing: 20) {
//                    
//                    Text("Enter Shortcode")
//                        .font(.headline)
//                    
//                    TextField(
//                        "Enter shortcode",
//                        text: $shortcodeInput
//                    )
//                    .textFieldStyle(.roundedBorder)
//                    .padding(.horizontal)
//                    
//                    
////                    Button("Continue") {
////                        
////                        let enteredCode = shortcodeInput
////                        
////                        showAddSheet = false
////                        
////                        DispatchQueue.main.asyncAfter(
////                            deadline: .now() + 0.3
////                        ) {
////                            
////                            navigateToShortcodeFeed = true
////                            
////                            // CLEAR TEXTFIELD
////                            
////                            shortcodeInput = ""
////                        }
////                    }
//                    Button("Continue") {
//                        
//                        let currentCode = shortcodeInput
//                        
//                        showAddSheet = false
//                        
//                        DispatchQueue.main.asyncAfter(
//                            deadline: .now() + 0.3
//                        ) {
//                            
//                            // PASS VALUE
//                            
//                            selectedShortcode = currentCode
//                            
//                            navigateToShortcodeFeed = true
//                            
//                            // CLEAR TEXTFIELD ONLY
//                            
//                            shortcodeInput = ""
//                        }
//                    }
//                    
//                    Spacer()
//                }
//                .padding()
//            }
//        }
//    }
//}
