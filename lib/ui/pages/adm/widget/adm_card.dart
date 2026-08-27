import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lean_production/ui/common/style/size_text.dart';

import '../../../../network/model/user_get_admin_entity.dart';
import '../../../common/style/standard_text.dart';
import '../../../common/style/title_text.dart';
import '../../../common/widgets/card.dart';
import '../../../common/widgets/custom_user_sphere.dart';

class AdmCard extends StatefulWidget {
  const AdmCard({
    super.key,
    required this.data,
    required this.dataIndex,
    required this.allRole,
    required this.allDivision,
    required this.allShift,
    required this.onPressed,
    required this.icon,
  });

  final Function() onPressed;
  final List data;
  final UserGetAdminAllUsesEntity dataIndex;
  final List<UserGetAdminAllRoleEntity> allRole;
  final List<UserGetAdminAllDivisionEntity> allDivision;
  final List<UserGetAdminAllShiftEntity> allShift;
  final SvgPicture icon;

  @override
  State<AdmCard> createState() => _AdmCardState();
}

class _AdmCardState extends State<AdmCard> {
  bool edit = false;

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      widths: double.infinity,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: CustomUserSphere(),
          ),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Expanded(child: TitleText(text: widget.dataIndex.fullName)),
                SizedBox(
                  width: getTextSize(40),
                  height: getTextSize(40),
                  child: IconButton(
                      onPressed: widget.onPressed, icon: widget.icon),
                )
              ]),
              StandardText(text: widget.dataIndex.division.name),
              StandardText(text: widget.dataIndex.role.name),
                const SizedBox(height: 10)
              ]))
        ]));
  }
}
