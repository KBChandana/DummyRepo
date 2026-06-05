//
//  InstagramVideoPlayer.swift
//  InstagramFeed
//
//  Created by Baby Chandana Kamalapuram on 06/05/26.
//

//import SwiftUI
//import AVKit
//
//struct InstagramVideoPlayer: View {
//    
//    let videoURL: URL
//    
//    @State private var player: AVPlayer?
//    
//    var body: some View {
//        
//        Group {
//            
//            if let player {
//                
//                VideoPlayer(player: player)
//                    .onAppear {
//                        
//                        player.play()
//                    }
//                    .onDisappear {
//                        
//                        player.pause()
//                    }
//                
//            } else {
//                
//                ProgressView()
//                    .tint(.white)
//            }
//        }
//        .onAppear {
//            
//            if player == nil {
//                
//                player = AVPlayer(url: videoURL)
//            }
//        }
//    }
//}

//import SwiftUI
//import AVKit
//
//struct InstagramVideoPlayer: View {
//    
//    let videoURL: URL
//    
//    @State private var player =
//    AVPlayer()
//    
//    var body: some View {
//        
//        VideoPlayer(player: player)
//            .onAppear {
//                
//                print(
//                    "PLAYING:",
//                    videoURL
//                )
//                
//                let item =
//                AVPlayerItem(
//                    url: videoURL
//                )
//                
//                player.replaceCurrentItem(
//                    with: item
//                )
//                
//                player.play()
//            }
//            .onDisappear {
//                
//                player.pause()
//            }
//    }
//}
//
//import SwiftUI
//import AVKit
//
//struct InstagramVideoPlayer: View {
//    
//    let videoURL: URL
//    
//    @State private var player = AVPlayer()
//    
//    var body: some View {
//        
//        VideoPlayer(player: player)
//            .frame(maxWidth: .infinity, maxHeight: .infinity) // 🔥 KEY FIX
//            .clipped() // 🔥 prevents overflow
//            .onAppear {
//                
//                let item = AVPlayerItem(url: videoURL)
//                player.replaceCurrentItem(with: item)
//                player.play()
//            }
//            .onDisappear {
//                player.pause()
//            }
//    }
//}

//import SwiftUI
//
//struct ListView: View {
//    
//    let list = ["apple", "grapes", "Sapota", "watermelon"]
//    
//    var body: some View {
//        
//        Text("Hello")
//            .onAppear {
//                dump(list)
//            }
//    }
//}


import SwiftUI
import MapKit

struct LocationView: View {
    
    let location = CLLocationCoordinate2D(
        latitude: 41.8902,
        longitude: 12.4922
    )
    
    var body: some View {
        
        Map {
            
            Marker(
                coordinate: location
            ) {
                
                Label(
                    "Colosseum",
                    systemImage: "building.columns.circle.fill"
                )
            }
        }
    }
}
