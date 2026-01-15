class AuthenticationState {
  final bool isAuthenticated;
  final bool isUnauthenticated;
  final bool isLoading;
  final String? error;
  final bool passwordResetEmailSent;

  AuthenticationState({
    required this.isAuthenticated,
    required this.isUnauthenticated,
    required this.isLoading,
    this.error,
    required this.passwordResetEmailSent,
  });

  factory AuthenticationState.initial() {
    return AuthenticationState(
      isAuthenticated: false,
      isUnauthenticated: false,
      isLoading: false,
      error: null,
      passwordResetEmailSent: false,
    );
  }

  AuthenticationState copyWith({
    bool? isAuthenticated,
    bool? isUnauthenticated,
    bool? isLoading,
    String? error,
    bool? passwordResetEmailSent,
  }) {
    return AuthenticationState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isUnauthenticated: isUnauthenticated ?? this.isUnauthenticated,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      passwordResetEmailSent:
      passwordResetEmailSent ?? this.passwordResetEmailSent,
    );
  }
}
