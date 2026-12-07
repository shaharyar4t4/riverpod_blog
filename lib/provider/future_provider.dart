import 'package:flutter_riverpod/flutter_riverpod.dart';

// the future is most for handly the api part it commit they will provide value in future

final futureProvider = FutureProvider<List<String>>((ref) async {
  await Future.delayed(const Duration(seconds: 2));
  // throw 'internet not working';
  return ['Sameer', 'Muneeb', 'Fahad', 'Hassan'];

});
