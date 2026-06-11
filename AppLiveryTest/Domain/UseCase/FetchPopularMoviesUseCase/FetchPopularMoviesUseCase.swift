//
//  FetchPopularMoviesUseCase.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

protocol FetchPopularMoviesUseCase {
    func execute(page: Int) async throws -> ([Movie], Int)
}

// MARK: - Preview
struct FetchPopularMoviewUseCaseMock: FetchPopularMoviesUseCase {
    func execute(page: Int) async throws -> ([Movie], Int) {
        ([.mock, .mock, .mock, .mock], 2)
    }
}
