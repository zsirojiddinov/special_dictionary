import 'package:flutter/foundation.dart';

@immutable
abstract class CabinetEvent {}

class MuallifEvent extends CabinetEvent {}

class PaymentsEvent extends CabinetEvent {}

class SalesEvent extends CabinetEvent {}

class LanguagesEvent extends CabinetEvent {}

class AboutAppEvent extends CabinetEvent {}

class FeedbacksEvent extends CabinetEvent {}
