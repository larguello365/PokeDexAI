//
//  ResultObserver.swift
//  PokedexAI
//
//  Created by Lester Arguello on 4/28/25.
//

import Foundation
import SoundAnalysis

class ResultObserver: NSObject, SNResultsObserving {
    let onResult: (Result<SNClassificationResult, Error>) -> Void

    init(onResult: @escaping (Result<SNClassificationResult, Error>) -> Void) {
        self.onResult = onResult
    }

    func request(_ request: SNRequest, didProduce result: SNResult) {
        if let classificationResult = result as? SNClassificationResult {
            onResult(.success(classificationResult))
        }
    }

    func request(_ request: SNRequest, didFailWithError error: Error) {
        onResult(.failure(error))
    }
}
