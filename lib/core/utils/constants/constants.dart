import 'package:t_cars/core/utils/cubits/theme/theme_cubit.dart';
import 'package:t_cars/core/utils/constants/translations.dart';

TranslationModel appTranslation() =>
    ThemeCubit().translationModel ?? TranslationModel.fromJson({});
