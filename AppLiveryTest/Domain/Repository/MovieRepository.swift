//
//  MovieRepository.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

protocol MovieRepository {
    func fetchPopularMovies(page: Int) async throws -> ([Movie], Int)
}
