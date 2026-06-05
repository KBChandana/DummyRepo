//
//  InstagramFeedViewModel.swift
//  InstagramFeed
//
//  Created by Baby Chandana Kamalapuram on 06/05/26.
//

//import Foundation
//
//@MainActor
//final class InstagramFeedViewModel: ObservableObject {
//    
//    @Published var posts: [InstagramPost] = []
//    @Published var isLoading = false
//    
//    private let urls = [
//        "https://www.instagram.com/p/DX_vx2Gk2mK/",
//        "https://www.instagram.com/p/DX6oyDvkyJQ/",
//        "https://www.instagram.com/p/DX4C_YkE5GE/",
//        "https://www.instagram.com/p/DX3YNCliHMX/",
//        "https://www.instagram.com/p/DX0ywf5k9Qw/",
//        "https://www.instagram.com/p/DXHM9Z7kwf6/"
//    ]
//    
//    func fetchMultiplePosts() async {
//        isLoading = true
//        posts.removeAll()
//        
//        for url in urls {
//            print("FETCHING URL:", url)
//            
//            if let post = await fetchInstagramPost(url: url) {
//                posts.append(post)
//                print("SUCCESS:", post.shortcode, "MEDIA:", post.mediaList.count)
//            } else {
//                print("FAILED URL:", url)
//            }
//        }
//        
//        print("TOTAL POSTS:", posts.count)
//        isLoading = false
//    }
//    
//    private func fetchInstagramPost(url: String) async -> InstagramPost? {
//        guard let embedURL = makeEmbedURL(from: url) else {
//            print("INVALID EMBED URL:", url)
//            return nil
//        }
//        
//        do {
//            var request = URLRequest(url: embedURL)
//            request.setValue(
//                "Mozilla/5.0 (iPhone; CPU iPhone OS 14_6 like Mac OS X) AppleWebKit/605.1.15",
//                forHTTPHeaderField: "User-Agent"
//            )
//            request.setValue(
//                "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8",
//                forHTTPHeaderField: "Accept"
//            )
//            
//            let (data, response) = try await URLSession.shared.data(for: request)
//            
//            if let httpResponse = response as? HTTPURLResponse {
//                print("STATUS CODE:", httpResponse.statusCode, "URL:", embedURL.absoluteString)
//            }
//            
//            guard let html = String(data: data, encoding: .utf8) else {
//                print("HTML CONVERSION FAILED:", url)
//                return nil
//            }
//            
//            let shortcode = getShortcode(from: url)
//
//            let mediaList = extractMedia(from: html)
//
//            let username = extractUsername(from: html)
//
//           // let caption = extractCaption(from: html)
//
//            print("SHORTCODE:", shortcode)
//            print("USERNAME:", username)
//            //print("CAPTION:", caption)
//            print("MEDIA COUNT:", mediaList.count)
//
//            var finalMediaList = mediaList
//
//            if finalMediaList.isEmpty {
//                
//                print("NO MEDIA FOUND FOR:", shortcode)
//                print("USING FALLBACK IMAGE")
//                
//                finalMediaList = [
//                    InstagramMedia(
//                        url: "https://picsum.photos/500",
//                        isVideo: false
//                    )
//                ]
//            }
//
//            return InstagramPost(
//                shortcode: shortcode,
//                username: username,
//                //caption: caption,
//                mediaList: finalMediaList
//            )
//            
//        } catch {
//            print("Instagram Fetch Error:", error.localizedDescription)
//            return nil
//        }
//    }
//    
//    private func makeEmbedURL(from url: String) -> URL? {
//        let shortcode = getShortcode(from: url)
//        print("SHORTCODE FROM URL:", shortcode)
//        
//        guard !shortcode.isEmpty else {
//            return nil
//        }
//        
//        return URL(string: "https://www.instagram.com/p/\(shortcode)/embed/")
//    }
//    
//    private func getShortcode(from url: String) -> String {
//        guard let components = URLComponents(string: url) else {
//            return ""
//        }
//        
//        let paths = components.path
//            .split(separator: "/")
//            .map(String.init)
//        
//        if let postIndex = paths.firstIndex(of: "p"),
//           paths.indices.contains(postIndex + 1) {
//            return paths[postIndex + 1]
//        }
//        
//        return paths.last ?? ""
//    }
//    
//    private func extractMedia(from html: String) -> [InstagramMedia] {
//        var mediaList: [InstagramMedia] = []
//        
//        let videoRegex = #"video_url\\":\\"(https:[^"]+)\\""#
//        let imageRegex = #"display_url\\":\\"(https:[^"]+)\\""#
//        let ogImageRegex = #"<meta property="og:image" content="([^"]+)""#
//        
//        let videos = extractMatches(pattern: videoRegex, from: html)
//        let images = extractMatches(pattern: imageRegex, from: html)
//        let ogImages = extractMatches(pattern: ogImageRegex, from: html)
//        
//        for url in videos {
//            let cleanURL = cleanInstagramURL(url)
//            
//            if !mediaList.contains(where: { $0.url == cleanURL }) {
//                mediaList.append(
//                    InstagramMedia(
//                        url: cleanURL,
//                        isVideo: true
//                    )
//                )
//            }
//        }
//        
//        for url in images {
//            let cleanURL = cleanInstagramURL(url)
//            
//            if !mediaList.contains(where: { $0.url == cleanURL }) {
//                mediaList.append(
//                    InstagramMedia(
//                        url: cleanURL,
//                        isVideo: false
//                    )
//                )
//            }
//        }
//        
//        if mediaList.isEmpty, let firstImage = ogImages.first {
//            mediaList.append(
//                InstagramMedia(
//                    url: cleanInstagramURL(firstImage),
//                    isVideo: false
//                )
//            )
//        }
//        
//        return mediaList
//    }
//    
////    private func extractCaption(from html: String) -> String {
////        let patterns = [
////            #"<meta property="og:description" content="([^"]+)""#,
////            #"<meta name="description" content="([^"]+)""#,
////            #""edge_media_to_caption".*?"text":"(.*?)""#,
////            #""accessibility_caption":"([^"]+)""#,
////            #""caption":"([^"]+)""#,
////            #""text":"([^"]+)""#
////        ]
////        
////        for pattern in patterns {
////            if let raw = extractMatches(pattern: pattern, from: html).first,
////               !raw.isEmpty {
////                
////                let cleaned = cleanInstagramText(raw)
////                let caption = cleanCaptionFromMeta(cleaned)
////                
////                if !caption.isEmpty {
////                    return caption
////                }
////            }
////        }
////        
////        return "Caption not available"
////    }
//    
//    private func cleanCaptionFromMeta(_ text: String) -> String {
//        if let firstQuote = text.firstIndex(of: "\""),
//           let lastQuote = text.lastIndex(of: "\""),
//           firstQuote < lastQuote {
//            
//            let caption = text[text.index(after: firstQuote)..<lastQuote]
//            return String(caption)
//                .trimmingCharacters(in: .whitespacesAndNewlines)
//        }
//        
//        if let range = text.range(of: ": ") {
//            return String(text[range.upperBound...])
//                .trimmingCharacters(in: .whitespacesAndNewlines)
//        }
//        
//        return text.trimmingCharacters(in: .whitespacesAndNewlines)
//    }
//    
//    private func extractUsername(from html: String) -> String {
//        let patterns = [
//            #"<meta property="og:title" content="([^"]+)""#,
//            #""username":"([^"]+)""#
//        ]
//        
//        for pattern in patterns {
//            if let raw = extractMatches(pattern: pattern, from: html).first,
//               !raw.isEmpty {
//                
//                let cleaned = cleanInstagramText(raw)
//                
//                if let username = cleaned.components(separatedBy: " on Instagram").first,
//                   !username.isEmpty {
//                    return username
//                }
//                
//                return cleaned
//            }
//        }
//        
//        return "Instagram"
//    }
//    
//    private func extractMatches(pattern: String, from text: String) -> [String] {
//        do {
//            let regex = try NSRegularExpression(
//                pattern: pattern,
//                options: [.dotMatchesLineSeparators]
//            )
//            
//            let range = NSRange(text.startIndex..., in: text)
//            
//            return regex.matches(in: text, range: range).compactMap { match in
//                guard let range = Range(match.range(at: 1), in: text) else {
//                    return nil
//                }
//                
//                return String(text[range])
//            }
//        } catch {
//            print("REGEX ERROR:", error.localizedDescription)
//            return []
//        }
//    }
//    
//    private func cleanInstagramURL(_ url: String) -> String {
//        return url
//            .replacingOccurrences(of: "\\u0026", with: "&")
//            .replacingOccurrences(of: "\\/", with: "/")
//            .replacingOccurrences(of: "\\\\/", with: "/")
//            .replacingOccurrences(of: "&amp;", with: "&")
//    }
//    
//    private func cleanInstagramText(_ text: String) -> String {
//        return text
//            .replacingOccurrences(of: "\\n", with: "\n")
//            .replacingOccurrences(of: "\\\"", with: "\"")
//            .replacingOccurrences(of: "\\u0026", with: "&")
//            .replacingOccurrences(of: "\\/", with: "/")
//            .replacingOccurrences(of: "&amp;", with: "&")
//            .replacingOccurrences(of: "&quot;", with: "\"")
//            .replacingOccurrences(of: "&#x27;", with: "'")
//    }
//}
//
//
//

//
//import Foundation
//
//@MainActor
//final class InstagramFeedViewModel: ObservableObject {
//    
//    @Published var posts: [InstagramPost] = []
//    @Published var isLoading = false
//    
//    private let urls = [
//        "https://www.instagram.com/p/DX_vx2Gk2mK/",
//        "https://www.instagram.com/p/DX6oyDvkyJQ/",
//        "https://www.instagram.com/p/DX4C_YkE5GE/",
//        "https://www.instagram.com/p/DX3YNCliHMX/",
//        "https://www.instagram.com/p/DX0ywf5k9Qw/",
//        "https://www.instagram.com/p/DXHM9Z7kwf6/"
//    ]
//    
//
//    
//    func fetchMultiplePosts() async {
//        
//        isLoading = true
//        
//        posts.removeAll()
//        
//        for url in urls {
//            
//            print("FETCHING URL:", url)
//            
//            if let post = await fetchInstagramPost(url: url) {
//                
//                posts.append(post)
//                
//                print(
//                    "SUCCESS:",
//                    post.shortcode,
//                    "MEDIA:",
//                    post.mediaList.count
//                )
//                
//            } else {
//                
//                print("FAILED URL:", url)
//            }
//        }
//        
//        print("TOTAL POSTS:", posts.count)
//        
//        isLoading = false
//    }
//    
//
//    
//    private func fetchInstagramPost(
//        url: String
//    ) async -> InstagramPost? {
//        
//        guard let embedURL = makeEmbedURL(from: url) else {
//            
//            print("INVALID EMBED URL:", url)
//            
//            return nil
//        }
//        
//        do {
//            
//            var request = URLRequest(url: embedURL)
//            
//            request.setValue(
//                "Mozilla/5.0 (iPhone; CPU iPhone OS 14_6 like Mac OS X) AppleWebKit/605.1.15",
//                forHTTPHeaderField: "User-Agent"
//            )
//            
//            request.setValue(
//                "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8",
//                forHTTPHeaderField: "Accept"
//            )
//            
//  
//            
//            request.setValue(
//                "en-US,en;q=0.9",
//                forHTTPHeaderField: "Accept-Language"
//            )
//            
//            request.setValue(
//                "https://www.instagram.com/",
//                forHTTPHeaderField: "Referer"
//            )
//            
//            request.setValue(
//                "keep-alive",
//                forHTTPHeaderField: "Connection"
//            )
//            
//
//            
//            let configuration =
//            URLSessionConfiguration.default
//            
//            configuration.requestCachePolicy =
//                .reloadIgnoringLocalCacheData
//            
//            configuration.timeoutIntervalForRequest = 30
//            
//            let session = URLSession(
//                configuration: configuration
//            )
//            
//
//            
//            let (data, response) = try await session.data(
//                for: request
//            )
//            
//            
//            if let httpResponse =
//                response as? HTTPURLResponse {
//                
//                print(
//                    "STATUS CODE:",
//                    httpResponse.statusCode,
//                    "URL:",
//                    embedURL.absoluteString
//                )
//            }
//            
//            
//            guard let html = String(
//                data: data,
//                encoding: .utf8
//            ) else {
//                
//                print("HTML CONVERSION FAILED:", url)
//                
//                return nil
//            }
//            
//            
//            let shortcode = getShortcode(from: url)
//            
//            let mediaList = extractMedia(from: html)
//            
//            let username = extractUsername(from: html)
//            
//            
//            print("SHORTCODE:", shortcode)
//            print("USERNAME:", username)
//            print("MEDIA COUNT:", mediaList.count)
//            
//            
//            var finalMediaList = mediaList
//            
//            
//
//            if finalMediaList.isEmpty {
//                
//                print("NO MEDIA FOUND FOR:", shortcode)
//                print("USING FALLBACK IMAGE")
//                
//                finalMediaList = [
//                    InstagramMedia(
//                        url: "https://picsum.photos/500",
//                        isVideo: false
//                    )
//                ]
//            }
//            
//            
//            return InstagramPost(
//                shortcode: shortcode,
//                username: username,
//                mediaList: finalMediaList
//            )
//            
//        } catch {
//            
//            print(
//                "Instagram Fetch Error:",
//                error.localizedDescription
//            )
//            
//            return nil
//        }
//    }
//    
//
//    
//    private func makeEmbedURL(
//        from url: String
//    ) -> URL? {
//        
//        let shortcode = getShortcode(from: url)
//        
//        print("SHORTCODE FROM URL:", shortcode)
//        
//        guard !shortcode.isEmpty else {
//            return nil
//        }
//        
//        return URL(
//            string:
//                "https://www.instagram.com/p/\(shortcode)/embed/"
//        )
//    }
//
//    private func getShortcode(
//        from url: String
//    ) -> String {
//        
//        guard let components =
//                URLComponents(string: url) else {
//            return ""
//        }
//        
//        let paths = components.path
//            .split(separator: "/")
//            .map(String.init)
//        
//        if let postIndex = paths.firstIndex(of: "p"),
//           paths.indices.contains(postIndex + 1) {
//            
//            return paths[postIndex + 1]
//        }
//        
//        return paths.last ?? ""
//    }
//    
//
//    
//    private func extractMedia(
//        from html: String
//    ) -> [InstagramMedia] {
//        
//        var mediaList: [InstagramMedia] = []
//        
//        let videoRegex =
//        #"video_url\\":\\"(https:[^"]+)\\""#
//        
//        let imageRegex =
//        #"display_url\\":\\"(https:[^"]+)\\""#
//        
//        let ogImageRegex =
//        #"<meta property="og:image" content="([^"]+)""#
//        
//        
//        let videos = extractMatches(
//            pattern: videoRegex,
//            from: html
//        )
//        
//        let images = extractMatches(
//            pattern: imageRegex,
//            from: html
//        )
//        
//        let ogImages = extractMatches(
//            pattern: ogImageRegex,
//            from: html
//        )
//        
//        
//        // MARK: - Videos
//        
//        for url in videos {
//            
//            let cleanURL =
//            cleanInstagramURL(url)
//            
//            
//            // SKIP DASH FILES
//            
//            if cleanURL.contains("dashinit") {
//                continue
//            }
//            
//            
//            if !mediaList.contains(
//                where: { $0.url == cleanURL }
//            ) {
//                
//                mediaList.append(
//                    InstagramMedia(
//                        url: cleanURL,
//                        isVideo: true
//                    )
//                )
//            }
//        }
//        
//
//        for url in images {
//            
//            let cleanURL =
//            cleanInstagramURL(url)
//            
//            if !mediaList.contains(
//                where: { $0.url == cleanURL }
//            ) {
//                
//                mediaList.append(
//                    InstagramMedia(
//                        url: cleanURL,
//                        isVideo: false
//                    )
//                )
//            }
//        }
//        
//        
//
//        if mediaList.isEmpty,
//           let firstImage = ogImages.first {
//            
//            mediaList.append(
//                InstagramMedia(
//                    url: cleanInstagramURL(firstImage),
//                    isVideo: false
//                )
//            )
//        }
//        
//        return mediaList
//    }
//    
//    
//
//    private func extractUsername(
//        from html: String
//    ) -> String {
//        
//        let patterns = [
//            #"<meta property="og:title" content="([^"]+)""#,
//            #""username":"([^"]+)""#
//        ]
//        
//        for pattern in patterns {
//            
//            if let raw = extractMatches(
//                pattern: pattern,
//                from: html
//            ).first,
//               !raw.isEmpty {
//                
//                let cleaned =
//                cleanInstagramText(raw)
//                
//                if let username =
//                    cleaned.components(
//                        separatedBy: " on Instagram"
//                    ).first,
//                   !username.isEmpty {
//                    
//                    return username
//                }
//                
//                return cleaned
//            }
//        }
//        
//        return "Royal Enfield"
//    }
//    
//
//    
//    private func extractMatches(
//        pattern: String,
//        from text: String
//    ) -> [String] {
//        
//        do {
//            
//            let regex = try NSRegularExpression(
//                pattern: pattern,
//                options: [.dotMatchesLineSeparators]
//            )
//            
//            let range = NSRange(
//                text.startIndex...,
//                in: text
//            )
//            
//            return regex.matches(
//                in: text,
//                range: range
//            ).compactMap { match in
//                
//                // IMPORTANT
//                // CHECK CAPTURE GROUP EXISTS
//                
//                guard match.numberOfRanges > 1 else {
//                    return nil
//                }
//                
//                guard let matchRange = Range(
//                    match.range(at: 1),
//                    in: text
//                ) else {
//                    return nil
//                }
//                
//                return String(text[matchRange])
//            }
//            
//        } catch {
//            
//            print(
//                "REGEX ERROR:",
//                error.localizedDescription
//            )
//            
//            return []
//        }
//    }
//    
//
//    private func cleanInstagramURL(
//        _ url: String
//    ) -> String {
//        
//        return url
//            .replacingOccurrences(
//                of: "\\u0026",
//                with: "&"
//            )
//            .replacingOccurrences(
//                of: "\\/",
//                with: "/"
//            )
//            .replacingOccurrences(
//                of: "\\\\/",
//                with: "/"
//            )
//            .replacingOccurrences(
//                of: "&amp;",
//                with: "&"
//            )
//            .replacingOccurrences(
//                of: "\\u00253D",
//                with: "="
//            )
//    }
//    
//
//    private func cleanInstagramText(
//        _ text: String
//    ) -> String {
//        
//        return text
//            .replacingOccurrences(
//                of: "\\n",
//                with: "\n"
//            )
//            .replacingOccurrences(
//                of: "\\\"",
//                with: "\""
//            )
//            .replacingOccurrences(
//                of: "\\u0026",
//                with: "&"
//            )
//            .replacingOccurrences(
//                of: "\\/",
//                with: "/"
//            )
//            .replacingOccurrences(
//                of: "&amp;",
//                with: "&"
//            )
//            .replacingOccurrences(
//                of: "&quot;",
//                with: "\""
//            )
//            .replacingOccurrences(
//                of: "&#x27;",
//                with: "'"
//            )
//    }
//    
//    func fetchPostFromShortcode(
//        _ shortcode: String
//    ) async {
//        
//        isLoading = true
//        
//        posts.removeAll()
//        
//        let url =
//        "https://www.instagram.com/p/\(shortcode)/"
//        
//        if let post =
//            await fetchInstagramPost(url: url) {
//            
//            posts.append(post)
//        }
//        
//        isLoading = false
//    }
//    
//
//}
