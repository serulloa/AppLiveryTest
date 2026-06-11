//
//  FavoritesManagerTests.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import Combine
import Foundation
import Testing

@testable import AppLiveryTest

@MainActor
struct FavoritesManagerTests {
    private var repository = FavoriteRepositoryMock.mock
    @MainActor private var sut: FavoritesManager { .init(repository: repository) }

    @Test func testInitSuccess() async throws {
        let movieTest = Movie.mock

        repository._fetchAll = {
            return [movieTest]
        }

        let sut = sut
        for await loaded in sut.$isLoaded.values where loaded {
            break
        }

        #expect(repository.fetchAllCount == 1)
        #expect(sut.favorites.first?.id == movieTest.id)
        #expect(sut.ids.first == movieTest.id)
        #expect(sut.favorites.count == 1)
        #expect(sut.ids.count == 1)
    }

    @Test func testInitFail() async throws {
        repository._fetchAll = {
            throw DomainError.generic
        }

        let sut = sut
        for await loaded in sut.$isLoaded.values where loaded {
            break
        }

        #expect(repository.fetchAllCount == 1)
        #expect(sut.favorites.isEmpty)
        #expect(sut.ids.isEmpty)
    }

    @Test func addFavorite() async throws {
        let testMovie = Movie.mock

        repository._add = { movie in
            #expect(movie.id == testMovie.id)
        }

        let sut = sut
        for await loaded in sut.$isLoaded.values where loaded {
            break
        }
        try await sut.toggle(testMovie)

        #expect(sut.favorites.first?.id == testMovie.id)
        #expect(sut.ids.first == testMovie.id)
        #expect(repository.addCount == 1)
    }

    @Test func addFavoriteFail() async throws {
        let testMovie = Movie.mock

        repository._add = { movie in
            throw DomainError.generic
        }

        let sut = sut
        for await loaded in sut.$isLoaded.values where loaded {
            break
        }
        do {
            try await sut.toggle(testMovie)
        } catch DomainError.generic {
            #expect(true)
        }

        #expect(repository.addCount == 1)
    }

    @Test func removeFavorite() async throws {
        let movieTest = Movie.mock

        repository._fetchAll = {
            return [movieTest]
        }
        repository._remove = { id in
            #expect(id == movieTest.id)
        }

        let sut = sut
        for await loaded in sut.$isLoaded.values where loaded {
            break
        }
        try await sut.toggle(movieTest)

        #expect(sut.favorites.isEmpty)
        #expect(sut.ids.isEmpty)
        #expect(repository.removeCount == 1)
    }

    @Test func removeFavoriteFail() async throws {
        let movieTest = Movie.mock

        repository._fetchAll = {
            return [movieTest]
        }
        repository._remove = { id in
            throw DomainError.generic
        }

        let sut = sut
        for await loaded in sut.$isLoaded.values where loaded {
            break
        }

        do {
            try await sut.toggle(movieTest)
        } catch DomainError.generic {
            #expect(true)
        }

        #expect(sut.favorites.first?.id == movieTest.id)
        #expect(sut.ids.first == movieTest.id)
        #expect(repository.removeCount == 1)
    }
}
