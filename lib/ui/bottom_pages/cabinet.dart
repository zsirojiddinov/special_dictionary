import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:special_dictionary/bloc/cabinet/cabinet_bloc.dart';
import 'package:special_dictionary/bloc/cabinet/cabinet_event.dart';
import 'package:special_dictionary/bloc/cabinet/cabinet_state.dart';
import 'package:special_dictionary/style/colors.dart';
import 'package:special_dictionary/style/text_style.dart';
import 'package:special_dictionary/utils/dimens.dart';

class CabinetPage extends StatefulWidget {
  const CabinetPage({Key? key}) : super(key: key);

  @override
  State<CabinetPage> createState() => _CabinetPageState();
}

class _CabinetPageState extends State<CabinetPage> {
  late CabinetBloc bloc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (ctx) => CabinetBloc(),
      child: BlocBuilder<CabinetBloc, CabinetState2>(
        builder: (ctx, state) {
          bloc = BlocProvider.of<CabinetBloc>(ctx);
          return Scaffold(
            appBar: AppBar(
              backgroundColor: MyColor.backColor,
              elevation: 0,
              centerTitle: true,
              title: Text(
                "Sozlamalar",
                style: titleStyle,
              ),
            ),
            body: Container(
              padding: EdgeInsets.symmetric(horizontal: Dimens.width10),
              width: double.infinity,
              height: double.infinity,
              color: MyColor.backColor,
              child: Column(
                children: [
                  _item(
                    text: "Sirojiddinov Ziyoviddin",
                    onTap: () {},
                    icon: FluentIcons.person_20_regular,
                    isProfile: true,
                  ),
                  Gap(Dimens.height10),
                  Container(
                    height: Dimens.height10 / 10,
                    color: MyColor.lineColor,
                  ),
                  Gap(Dimens.height10),
                  _item(
                    text: "Mualliflar",
                    onTap: () => bloc.add(MuallifEvent()),
                    icon: FluentIcons.person_accounts_20_regular,
                  ),
                  _item(
                    text: "To'lovlar",
                    onTap: () => bloc.add(PaymentsEvent()),
                    icon: FluentIcons.payment_16_regular,
                  ),
                  _item(
                    text: "Chegirmalar",
                    onTap: () => bloc.add(SalesEvent()),
                    icon: FluentIcons.shopping_bag_arrow_left_20_regular,
                  ),
                  _item(
                    text: "Interfeys tili",
                    onTap: () {},
                    icon: FluentIcons.local_language_16_regular,
                  ),
                  _item(
                    text: "Dastur haqida",
                    onTap: () => bloc.add(AboutAppEvent()),
                    icon: FluentIcons.apps_20_regular,
                  ),
                  _item(
                    text: "Muroja'at qilish",
                    onTap: () =>bloc.add(FeedbacksEvent()),
                    icon: FluentIcons.person_feedback_16_regular,
                  ),
                  Text(
                    "Ilova versiyasi 1.0.0(1)",
                    style: descriptionStyle,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  _item({
    required String text,
    required Function onTap,
    required IconData icon,
    bool isProfile = false,
  }) {
    return GestureDetector(
      onTap: () => onTap(),
      child: Column(
        children: [
          Row(
            children: [
              isProfile ? Container() : Gap(Dimens.width10 / 2),
              CircleAvatar(
                backgroundColor: MyColor.iconBack,
                radius: isProfile ? Dimens.radius30 : Dimens.radius25,
                child: Icon(
                  icon,
                  color: MyColor.iconColor,
                  size: Dimens.iconSize16 * 2,
                ),
              ),
              Gap(isProfile ? Dimens.width10 : Dimens.width15),
              Text(
                text,
                style: textStyle,
              ),
              const Spacer(),
              Icon(
                Icons.arrow_forward_ios_outlined,
                color: MyColor.mainColor,
                size: isProfile ? Dimens.iconSize20 : Dimens.iconSize16,
              ),
            ],
          ),
          Gap(Dimens.height10),
        ],
      ),
    );
  }
}
