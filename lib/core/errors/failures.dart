abstract class Failures {
  final String message;

  Failures({required this.message});
}

class serverFailure extends Failures {
  serverFailure({required super.message});
}
