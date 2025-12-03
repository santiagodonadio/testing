//
//  WhiteboardAPI.swift
//  wb1
//
//  Created by Santiago Donadio on 12/2/25.
//

import Foundation

enum WhiteboardAPIError: Error {
    case invalidURL
    case badResponse
    case decodingFailed
}

final class WhiteboardAPI {
    static let shared = WhiteboardAPI()
    
    // Update if you later use a custom domain
    private let baseURL = "https://9uktc8fhod.execute-api.us-east-2.amazonaws.com"
    
    private init() {}
    
    // ---------------------------------------------------------
    // MARK: - Fetch ALL Whiteboards
    // GET /whiteboards
    // Expected JSON:
    // { "boards": [ { "boardId": "...", "name": "...", "shared": false, "createdAt": "..." }, ... ] }
    // ---------------------------------------------------------
    func fetchBoards() async throws -> [Whiteboard] {
        guard let url = URL(string: "\(baseURL)/whiteboards") else {
            throw WhiteboardAPIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw WhiteboardAPIError.badResponse
        }
        
        do {
            let decoded = try JSONDecoder().decode(FetchBoardsResponse.self, from: data)
            return decoded.boards
        } catch {
            print("Decoding boards error:", error)
            throw WhiteboardAPIError.decodingFailed
        }
    }
    
    // ---------------------------------------------------------
    // MARK: - Create Whiteboard
    // POST /whiteboards
    // Body: { "name": "...", "shared": Bool }
    // Response: { "boardId": "...", "name": "...", "shared": Bool, "createdAt": "..." }
    // ---------------------------------------------------------
    func createWhiteboard(name: String, shared: Bool) async throws -> Whiteboard {
        guard let url = URL(string: "\(baseURL)/whiteboards") else {
            throw WhiteboardAPIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        
        struct Body: Codable {
            let name: String
            let shared: Bool
        }
        
        let body = Body(name: name, shared: shared)
        request.httpBody = try JSONEncoder().encode(body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw WhiteboardAPIError.badResponse
        }
        
        do {
            let board = try JSONDecoder().decode(Whiteboard.self, from: data)
            return board
        } catch {
            print("Decoding create board error:", error)
            throw WhiteboardAPIError.decodingFailed
        }
    }
    
    // ---------------------------------------------------------
    // MARK: - Fetch Items for a Board
    // GET /whiteboards/{boardId}/items
    // ---------------------------------------------------------
    func fetchItems(for boardId: String) async throws -> [WhiteboardItem] {
        guard let url = URL(string: "\(baseURL)/whiteboards/\(boardId)/items") else {
            throw WhiteboardAPIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw WhiteboardAPIError.badResponse
        }
        
        do {
            let decoded = try JSONDecoder().decode(FetchItemsResponse.self, from: data)
            return decoded.items
        } catch {
            print("Decoding items error:", error)
            throw WhiteboardAPIError.decodingFailed
        }
    }
    
    // ---------------------------------------------------------
    // MARK: - Add Item to a Board
    // POST /whiteboards/{boardId}/items
    // Body: { "content": "..." }
    // ---------------------------------------------------------
    func addItem(to boardId: String, content: String) async throws -> WhiteboardItem {
        guard let url = URL(string: "\(baseURL)/whiteboards/\(boardId)/items") else {
            throw WhiteboardAPIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body: [String: String] = [
            "content": content
        ]
        
        request.httpBody = try JSONEncoder().encode(body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw WhiteboardAPIError.badResponse
        }
        
        do {
            let decoded = try JSONDecoder().decode(AddItemResponse.self, from: data)
            return WhiteboardItem(
                boardId: decoded.boardId,
                itemId: decoded.itemId,
                content: decoded.content,
                createdAt: decoded.createdAt
            )
        } catch {
            print("Decoding add item error:", error)
            throw WhiteboardAPIError.decodingFailed
        }
    }
}

// Wrapper for GET /whiteboards
struct FetchBoardsResponse: Codable {
    let boards: [Whiteboard]
}
