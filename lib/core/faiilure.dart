abstract class Failure {
  final String message;
  Failure(this.message);
}

class CachFailure extends Failure {
  CachFailure(super.message);
}

class RequetsTimeFailure extends Failure {
  RequetsTimeFailure(super.message);
}
