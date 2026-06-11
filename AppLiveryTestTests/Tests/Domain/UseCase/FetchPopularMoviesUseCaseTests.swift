//
//  FetchPopularMoviesUseCaseTests.swift
//  AppLiveryTestTests
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import Testing
@testable import AppLiveryTest

@MainActor
struct FetchPopularMoviesUseCaseTests {
    private var repository = MovieRepositoryMock.mock

    @MainActor private var sut: FetchPopularMoviesUseCaseImpl {
        .init(repository: repository)
    }

    @Test func testSuccess() async throws {
        let testPage = 1
        let movie = Movie.mock
        let pageResult = 2

        repository._fetchPopularMovies = { page in
            #expect(page == testPage)
            return ([movie], pageResult)
        }

        let result = try await sut.execute(page: testPage)

        #expect(result.0.first?.id == movie.id)
        #expect(result.0.count == 1)
        #expect(result.1 == pageResult)
        #expect(repository.fetchPopularMoviesCount == 1)
    }

    @Test func testError() async throws {
        repository._fetchPopularMovies = { _ in
            throw DomainError.generic
        }

        do {
            _ = try await sut.execute(page: 1)
        } catch DomainError.generic {
            #expect(true)
        }

        #expect(repository.fetchPopularMoviesCount == 1)
    }
}
