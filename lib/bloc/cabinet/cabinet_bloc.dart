import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:special_dictionary/bloc/cabinet/cabinet_event.dart';
import 'package:special_dictionary/bloc/cabinet/cabinet_state.dart';
import 'package:special_dictionary/ui/pages/about_app.dart';
import 'package:special_dictionary/ui/pages/feedback.dart';

import '../../ui/pages/muallif_page.dart';
import '../../ui/pages/payments_page.dart';
import '../../ui/pages/sales_page.dart';

class CabinetBloc extends Bloc<CabinetEvent, CabinetState2> {
  CabinetBloc() : super(SuccessState()) {
    on<MuallifEvent>(muallif);
    on<PaymentsEvent>(payments);
    on<SalesEvent>(sales);
    on<AboutAppEvent>(about);
    on<FeedbacksEvent>(feedback);
  }

  FutureOr<void> muallif(MuallifEvent event, Emitter<CabinetState2> emit) {
    Get.to(MuallifPage());
  }

  FutureOr<void> payments(PaymentsEvent event, Emitter<CabinetState2> emit) {
    Get.to(PaymentsPage());
  }

  FutureOr<void> sales(SalesEvent event, Emitter<CabinetState2> emit) {
    Get.to(SalesPage());
  }

  FutureOr<void> about(AboutAppEvent event, Emitter<CabinetState2> emit) {
    Get.to(AboutApp());
  }

  FutureOr<void> feedback(FeedbacksEvent event, Emitter<CabinetState2> emit) {
    Get.to(FeedbackPage());
  }
}
