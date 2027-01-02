import Foundation

final class Sender: NSObject, URLSessionDownloadDelegate {
    private let base = "http://10.0.2.2:8354"
    private var session: URLSession!
    private var socket: URLSessionWebSocketTask?

    func start() {
        let configuration = URLSessionConfiguration.default
        configuration.httpAdditionalHeaders = ["X-Session-Name": "Zoë’s"]
        session = URLSession(configuration: configuration, delegate: self, delegateQueue: nil)
        for (path, name) in [("accents", "Ünïcödé"), ("quote", "Visal’s iPhone"), ("emoji", "👍🏽👍🏽👍🏽")] {
            URLSession.shared.dataTask(with: request("/kit/data/" + path, name: name)) { _, response, _ in
                print((response as? HTTPURLResponse)?.statusCode ?? 0)
            }.resume()
            session.downloadTask(with: request("/kit/download/" + path, name: name)).resume()
            var upload = request("/kit/upload/" + path, name: name)
            upload.httpMethod = "POST"
            session.uploadTask(with: upload, from: Data("{}".utf8)).resume()
        }
        socket = URLSession.shared.webSocketTask(with: request("/kit/socket/accents", name: "Ünïcödé’s"))
        socket?.resume()
    }

    private func request(_ path: String, name: String) -> URLRequest {
        var request = URLRequest(url: URL(string: base + path)!)
        request.setValue("Bearer \(name)", forHTTPHeaderField: "Authorization")
        request.setValue(name, forHTTPHeaderField: "X-Device-Name")
        return request
    }

    func urlSession(_ session: URLSession, downloadTask: URLSessionDownloadTask, didFinishDownloadingTo location: URL) {
        print("downloaded")
    }
}
