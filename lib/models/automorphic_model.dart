class AutomorphicModel {
  bool isAutomorphic(int num) {
    int square = num * num;
    return square.toString().endsWith(num.toString());
  }
}