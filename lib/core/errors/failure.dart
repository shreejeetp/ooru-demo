import 'package:equatable/equatable.dart';

/// A user-presentable error. Blocs convert thrown errors into this.
sealed class Failure extends Equatable {
  const Failure(this.message);
  final String message;

  factory Failure.from(Object error) => switch (error) {
        Failure f => f,
        UnimplementedError e => NotImplementedFailure(
            e.message ?? 'This feature is not implemented for this backend yet.',
          ),
        _ => UnexpectedFailure(error.toString()),
      };

  @override
  List<Object?> get props => [message];
}

/// Raised by Real* stubs until the FastAPI backend is wired in.
class NotImplementedFailure extends Failure {
  const NotImplementedFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.message);
}

/// Message for Real* stubs, pointing at the file to implement.
String notImplemented(String member, String file) =>
    '$member is not implemented yet (BACKEND=real). Implement it in $file.';
