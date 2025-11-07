enum SignUpUIState: Equatable {
    case none
    case loading
    case goToHomeScreen
    case error(String)
}
