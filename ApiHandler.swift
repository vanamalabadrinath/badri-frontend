import Foundation

class APIHandler {
    
    static let shared = APIHandler()
    
    private init() {}
    
    // MARK: - GET API
    func getAPIValues<T: Codable>(
        type: T.Type,
        apiUrl: String,
        onCompletion: @escaping (Result<T, Error>) -> Void
    ) {
        
        guard let url = URL(string: apiUrl) else {
            onCompletion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        URLSession.shared.dataTask(with: request) { data, _, error in
            
            if let error = error {
                onCompletion(.failure(error))
                return
            }
            
            guard let data = data else {
                onCompletion(.failure(NSError(domain: "No Data", code: 1)))
                return
            }
            
            // Debugging
            if let jsonString = String(data: data, encoding: .utf8) {
                print("Response for \(apiUrl): \(jsonString)")
            }
            
            do {
                let decoded = try JSONDecoder().decode(type, from: data)
                onCompletion(.success(decoded))
            } catch {
                print("Decoding error: \(error)")
                onCompletion(.failure(error))
            }
            
        }.resume()
    }
    
    // MARK: - POST FORM-DATA (application/x-www-form-urlencoded)
    func postAPIValues<T: Codable>(
        type: T.Type,
        apiUrl: String,
        formData: [String: Any],
        onCompletion: @escaping (Result<T, Error>) -> Void
    ) {
        
        guard let url = URL(string: apiUrl) else {
            onCompletion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        
        // SAFE FORM-DATA ENCODING
        var bodyString = ""
        for (key, value) in formData {
            let escapedValue = "\(value)"
                .addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            bodyString += "\(key)=\(escapedValue)&"
        }
        bodyString = String(bodyString.dropLast())
        
        request.httpBody = bodyString.data(using: .utf8)
        
        URLSession.shared.dataTask(with: request) { data, _, error in
            
            if let error = error {
                DispatchQueue.main.async {
                    onCompletion(.failure(error))
                }
                return
            }
            
            guard let data = data else {
                DispatchQueue.main.async {
                    onCompletion(.failure(NSError(domain: "No Data", code: 1)))
                }
                return
            }
            
            // Debugging: Print response string
            if let jsonString = String(data: data, encoding: .utf8) {
                print("Response for \(apiUrl): \(jsonString)")
            }
            
            do {
                let decoded = try JSONDecoder().decode(type, from: data)
                DispatchQueue.main.async {
                    onCompletion(.success(decoded))
                }
            } catch {
                DispatchQueue.main.async {
                    print("Decoding error: \(error)")
                    onCompletion(.failure(error))
                }
            }
            
        }.resume()
    }

    
    // MARK: - POST MULTIPART (for image upload)
    func postMultipart<T: Codable>(
        type: T.Type,
        apiUrl: String,
        params: [String: String],
        image: Data?,
        imageKey: String,
        onCompletion: @escaping (Result<T, Error>) -> Void
    ) {
        
        guard let url = URL(string: apiUrl) else {
            onCompletion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        let boundary = "Boundary-\(UUID().uuidString)"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        var body = Data()
        
        // Params
        for (key, value) in params {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n".data(using: .utf8)!)
            body.append("\(value)\r\n".data(using: .utf8)!)
        }
        
        // Image
        if let imageData = image {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"\(imageKey)\"; filename=\"image.jpg\"\r\n".data(using: .utf8)!)
            body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
            body.append(imageData)
            body.append("\r\n".data(using: .utf8)!)
        }
        
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        request.httpBody = body
        
        URLSession.shared.dataTask(with: request) { data, _, error in
            
            if let error = error {
                DispatchQueue.main.async { onCompletion(.failure(error)) }
                return
            }
            
            guard let data = data else {
                DispatchQueue.main.async { onCompletion(.failure(NSError(domain: "No Data", code: 1))) }
                return
            }
            
            if let jsonString = String(data: data, encoding: .utf8) {
                print("Response for \(apiUrl): \(jsonString)")
            }
            
            do {
                let decoded = try JSONDecoder().decode(type, from: data)
                DispatchQueue.main.async { onCompletion(.success(decoded)) }
            } catch {
                DispatchQueue.main.async {
                    print("Decoding error: \(error)")
                    onCompletion(.failure(error))
                }
            }
            
        }.resume()
    }
}

