import Foundation
import Vision
import AppKit
for path in CommandLine.arguments.dropFirst() {
 let url = URL(fileURLWithPath:path)
 let req = VNRecognizeTextRequest()
 req.recognitionLevel = .accurate
 req.recognitionLanguages = ["ko-KR", "en-US"]
 try VNImageRequestHandler(url:url).perform([req])
 let rows = (req.results ?? []).compactMap{$0.topCandidates(1).first?.string}
 print("FILE: \(path)\n" + rows.joined(separator:"\n") + "\n")
}
