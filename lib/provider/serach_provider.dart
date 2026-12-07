import 'package:flutter_riverpod/legacy.dart';

// mostly it helps to handly the complex states.
final serachProvider = StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  return SearchNotifier();
});

class SearchNotifier extends StateNotifier<SearchState> {
  // super -->> ka mtlab jo ap kiya parent child me ha wo yehe aajya ga "<SearchNotifier, String>"  
  SearchNotifier() : super(SearchState(search: '', ischange: false)); // add the seachState is hoa ye kiya jo kam below fnu karha tha is ko hum separate class me shift kardaya ha or get waha se get kiya ha

  void serach(String query){
    state = state.copyWith(search: query);
     // state is automatically show as a string q kiya humrhi current state hum na string initialize kiya ha 

  }

  void onChange(bool ischange){
    state = state.copyWith(ischange: ischange);
  }
}

class SearchState {
  final String search;
  final bool ischange;

  SearchState({required this.search, required this.ischange});

  SearchState copyWith({ String? search, bool? ischange}){ // copywith is just share in new instance genrate karta ha 
    return SearchState(

      search: search ?? this.search,
      ischange: ischange ?? this.ischange
    );
  }

}
