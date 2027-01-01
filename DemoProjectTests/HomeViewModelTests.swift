//
//  HomeViewModelTests.swift
//  DemoProject
//
//  Created by Farrukh on 31/12/2026.
//
@testable import DemoProject
import Testing
import Networking

class HomeViewModelTests {
    
    let movieRepo = MockMovieListingRepository()
    let profileRepo = MockProfileRepository()
    let session = UserSession()

    func makeSUT(movies: [MovieModel] = []) -> HomeViewModel {
        HomeViewModel(
            listOfMoviesUseCase: FetchListOfMoviesUseCase(service: movieRepo),
            profileUseCase: FetchProfileUseCase(service: profileRepo, userSession: session),
            movies: movies)
    }

    // ①
    @Test func loadFillsMovies() async {
        movieRepo.moviesToReturn = [.fixture(id: 1), .fixture(id: 2)]   // data visible HERE
        let sut = makeSUT()

        await sut.load()

        #expect(sut.movies == [.fixture(id: 1), .fixture(id: 2)])
        #expect(sut.errorMessage.isEmpty)
    }

    // ②
    @Test func loadFillsUserSession() async {
        profileRepo.profileToReturn = ProfileModel(username: "farrukh", id: 42)
        let sut = makeSUT()

        await sut.load()

        #expect(session.id == 42)
        #expect(session.name == "farrukh")
    }
    
    @Test func loadStillFillsMoviesWhenProfileFails() async {
        profileRepo.errorToThrow = APIError.networkError
        movieRepo.moviesToReturn = [.fixture(id: 1)]
        let sut = makeSUT()

        await sut.load()

        #expect(sut.movies == [.fixture(id: 1)])
    }
}



