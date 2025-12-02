//
//  DeviceInfoService.swift
//  Matech Test HieuNM
//
//  Created by Nguyễn Minh Hiếu on 2/12/25.
//

import RxSwift
import UIKit

struct DeviceInfoService {

    // Fetch  storage
    static func fetchFreeStorage() -> Single<String> {
        return Single.create { single in
            do {
                let attrs = try FileManager.default.attributesOfFileSystem(forPath: NSHomeDirectory())
                let free = attrs[.systemFreeSize] as? Int64 ?? 0
                let gb = Double(free) / 1_073_741_824
                single(.success(String(format: "%.2f GB", gb)))
            } catch {
                single(.failure(error))
            }
            return Disposables.create()
        }
    }

    // Fetch battery
    static func fetchBattery() -> Single<String> {
        return Single.create { single in
            UIDevice.current.isBatteryMonitoringEnabled = true
            let battery = Int(UIDevice.current.batteryLevel * 100)
            single(.success("\(battery)%"))
            return Disposables.create()
        }
    }

    // Upload data to server
    static func uploadToServer(_ data: [DeviceInfoEntry]) -> Single<Bool> {
        return Single.create { single in
            guard let url = URL(string: "https://692ef19b91e00bafccd601a5.mockapi.io/device-infor") else {
                single(.failure(DeviceInfoServiceError.invalidURL))
                return Disposables.create()
            }

            let request = DeviceInfoService.createRequest(url: url, data: data)
            let task = URLSession.shared.dataTask(with: request) { data, response, error in
                if let error = error {
                    single(.failure(error))
                    return
                }
                DeviceInfoService.handleResponse(data: data, response: response, error: error, single: single)
            }
            task.resume()

            return Disposables.create {
                task.cancel()
            }
        }
    }


    // Create URLRequest
    private static func createRequest(url: URL, data: [DeviceInfoEntry]) -> URLRequest {
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        let jsonArray = data.map { ["type": $0.type, "value": $0.value] }
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: jsonArray, options: [])
        } catch {
            // Handle JSON serialization failure
            print("Failed to serialize data: \(error.localizedDescription)")
        }

        return request
    }

    // Handle response from server
    private static func handleResponse(data: Data?, response: URLResponse?, error: Error?, single: @escaping (SingleEvent<Bool>) -> Void) {
        if let error = error {
            single(.failure(error))
            return
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            single(.failure(DeviceInfoServiceError.invalidResponse))
            return
        }

        switch httpResponse.statusCode {
        case 201:
            // Handle success (Created)
            if let data = data {
                parseResponseData(data)
            }
            single(.success(true))
        case 400...499:
            single(.failure(DeviceInfoServiceError.clientError(statusCode: httpResponse.statusCode)))
        case 500...599:
            single(.failure(DeviceInfoServiceError.serverError(statusCode: httpResponse.statusCode)))
        default:
            single(.failure(DeviceInfoServiceError.unknownError(statusCode: httpResponse.statusCode)))
        }
    }

    // Parse response data if needed (e.g., to extract ID)
    private static func parseResponseData(_ data: Data) {
        do {
            if let jsonResponse = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any], let id = jsonResponse["id"] as? String {
                Logger.log("Resource created with ID: \(id)")
            }
        } catch {
            print("Failed to create data: \(error.localizedDescription)")
        }
    }
}

// MARK: - Custom Error Types
enum DeviceInfoServiceError: Error {
    case invalidURL
    case invalidResponse
    case clientError(statusCode: Int)
    case serverError(statusCode: Int)
    case unknownError(statusCode: Int)
}

// MARK: - Logger
struct Logger {
    static func log(_ message: String) {
        print(message)
    }
}
