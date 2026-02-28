// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get homeTitle => 'Главная';

  @override
  String get goToCreateOrder => 'Перейти к созданию заказа';

  @override
  String get createOrderTitle => 'Создание заказа';

  @override
  String get createOrderButton => 'Создать заказ';

  @override
  String get retryBtn => 'Повторить';

  @override
  String get orderSuccessMsg => 'Заказ успешно создан!';

  @override
  String get orderIdLabel => 'ID заказа';

  @override
  String get statusLabel => 'Статус';

  @override
  String get paymentUrlLabel => 'Ссылка на оплату';
}
