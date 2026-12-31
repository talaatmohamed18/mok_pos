import 'package:bloc/bloc.dart';
import 'package:material_ui/material_ui.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<String?> {
  CategoryCubit() : super(null);

  void select(String? category) => emit(category);
}
