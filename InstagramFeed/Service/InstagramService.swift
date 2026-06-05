//
//  InstagramService.swift
//  InstagramFeed
//
//  Created by Baby Chandana Kamalapuram on 10/05/26.
//
//
//import Foundation
//
//final class InstagramService {
//    
//    func fetchInstagramPosts(token: String, completion: @escaping ([InstagramPost]) -> Void) {
//        let token = "964616472828163|I_bY_zMLXmbTaReE-hUe6A0-6EQ"
//        
//        let urlString = "https://graph.facebook.com/oauth/access_token?client_id=964616472828163&client_secret=ffd1baac692d53a72db879d17258f824&grant_type=client_credentials\(token)"
//        
//        guard let url = URL(string: urlString) else { return }
//
//        URLSession.shared.dataTask(with: url) { data, _, error in
//            
//            guard let data = data, error == nil else {
//                print("Error:", error?.localizedDescription ?? "")
//                return
//            }
//
//            print("RAW RESPONSE:")
//            print(String(data: data, encoding: .utf8) ?? "No response")
//
//            do {
//                let result = try JSONDecoder().decode(InstagramMediaResponse.self, from: data)
//                print(result)
//            } catch {
//                print("Decoding error:", error)
//            }
//
//        }.resume()
//    }
//}


//import Foundation
//
//final class InstagramService {
//    
//    func fetchInstagramPosts(token: String, completion: @escaping ([InstagramPost]) -> Void) {
//        let token = "964616472828163|I_bY_zMLXmbTaReE-hUe6A0-6EQ"
//        
////        let urlString = "https://graph.facebook.com/oauth/access_token?client_id=964616472828163&client_secret=ffd1baac692d53a72db879d17258f824&grant_type=client_credentials\(token)"
//
//        
//        let urlString = "https://graph.instagram.com/me/media?fields=id,caption,media_type,media_url&access_token=\(token)"
//       
//        guard let url = URL(string: urlString) else {
//            print("Invalid URL")
//            return
//        }
//
//        URLSession.shared.dataTask(with: url) { data, _, error in
//            
//            if let error = error {
//                print("Error:", error.localizedDescription)
//                return
//            }
//
//            guard let data = data else {
//                print("No data")
//                return
//            }
//
//            // Debug response
//            print("RAW RESPONSE:")
//            print(String(data: data, encoding: .utf8) ?? "")
//
//            do {
//                let result = try JSONDecoder().decode(InstagramMediaResponse.self, from: data)
//                
//                DispatchQueue.main.async {
//                    completion(result.data)
//                }
//                
//            } catch {
//                print("Decoding error:", error)
//            }
//
//        }.resume()
//    }
//}

//import Foundation
//
//final class InstagramService {
//    
//    func fetchInstagramPosts(token: String, completion: @escaping ([InstagramPost]) -> Void) {
//        
//        print("USING TOKEN:", token) // debug
//        
//        let urlString = "https://graph.instagram.com/me/media?fields=id,caption,media_type,media_url&access_token=\(token)"
//        
//        guard let url = URL(string: urlString) else { return }
//
//        URLSession.shared.dataTask(with: url) { data, _, error in
//            
//            if let error = error {
//                print("Error:", error.localizedDescription)
//                return
//            }
//            
//            guard let data = data else { return }
//
//            print("RAW RESPONSE:")
//            print(String(data: data, encoding: .utf8) ?? "")
//
//            do {
//                let result = try JSONDecoder().decode(InstagramMediaResponse.self, from: data)
//                completion(result.data)
//            } catch {
//                print("Decoding error:", error)
//            }
//
//        }.resume()
//    }
//}

import Foundation

final class InstagramService {
    
    func fetchInstagramPosts(
        token: String,
        completion: @escaping ([InstagramPost]) -> Void
    ) {
        
        let fields =
        "id,caption,media_type,media_url"
        
        let urlString =
        """
        https://graph.instagram.com/me/media?fields=\(fields)&access_token=\(token)
        """
        
        guard let url = URL(string: urlString)
        else {
            return
        }
        
        
        URLSession.shared.dataTask(with: url) {
            data,
            response,
            error in

            
            if let error = error {
                
                print(
                    "API ERROR:",
                    error.localizedDescription
                )
                
                return
            }
            

            
            guard let data = data else {
                
                print("NO DATA")
                
                return
            }
            

            
            print(
                String(data: data, encoding: .utf8) ?? ""
            )
            
            
            do {
                
                let result =
                try JSONDecoder().decode(
                    InstagramMediaResponse.self,
                    from: data
                )
                
                
                DispatchQueue.main.async {
                    
                    completion(result.data)
                }
                
            } catch {
                
                print(
                    "DECODING ERROR:",
                    error.localizedDescription
                )
            }
            
        }
        .resume()
    }
}
