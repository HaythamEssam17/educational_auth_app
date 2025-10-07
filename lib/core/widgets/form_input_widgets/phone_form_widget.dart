import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../text_field_utils/common_text_form_field_widget.dart';

class PhoneFormWidget extends StatelessWidget {
  final TextEditingController phoneController;
  final String? Function(String?)? phoneOnChanged;
  final String? hintKey;
  const PhoneFormWidget({
    super.key,
    required this.phoneController,
    required this.phoneOnChanged,
    this.hintKey,
  });

  @override
  Widget build(BuildContext context) {
    return CommonTextFormField(
      controller: phoneController,
      hintKey: hintKey,
      keyboardType: TextInputType.phone,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(11),
      ],
      // prefixIcon: CommonAssetSvgImageWidget(
      //   imageString: IconPath.iPhoneIcon,
      //   imageColor: context.textColors.lightGrey,
      // ),
      validator: (value) {
        if (value!.isEmpty) {
          return 'Phone number field is empty';
        } else if (value.length != 11) {
          return 'Phone number length is less than 11';
        } else {
          return null;
        }
      },
      onChanged: phoneOnChanged,
    );
  }
}
