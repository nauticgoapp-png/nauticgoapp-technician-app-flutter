import 'package:flutter/services.dart';
import 'package:technician/utils/export_files.dart';

class CommonTextField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode? currentFocus, nextFocus;
  final String? hintText, errorMessage;
  final int? maxLine, maxLength;
  final dynamic icon;
  final dynamic suffixIcon;
  final TextInputType? textInputType;
  final commanStyle;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;
  final bool? readOnly;
  final Color? fillColor;
  final List<TextInputFormatter>? textInputFormatter;
  const CommonTextField({super.key, required this.controller, this.currentFocus, this.nextFocus,required this.hintText, this.maxLine, this.icon,
    this.errorMessage, this.textInputType, this.maxLength, this.textInputFormatter, this.commanStyle, this.readOnly, this.suffixIcon, this.fillColor, this.textInputAction, this.onFieldSubmitted, this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: currentFocus,
      textInputAction: textInputAction,
      maxLines: maxLine??1,
      maxLength: maxLength,
      textCapitalization: TextCapitalization.words,
      cursorColor: ColorHelper.primaryColor,
      keyboardType: textInputType??TextInputType.text,
      inputFormatters: textInputFormatter??[],
      readOnly: readOnly ?? false,
      style: commanStyle ??  const TextStyle(color: ColorHelper.primaryColor,
          fontWeight: FontHelper.medium, fontSize: FontHelper.size_18),
      cursorHeight: DimensHelper.dimens_20,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_30,vertical: DimensHelper.dimens_16),
        fillColor: fillColor ?? ColorHelper.grey200,
        // fillColor: currentFocus != null ?  ColorHelper.whiteColor : ColorHelper.grey200,
        filled: true,
        // fillColor: readOnly==true ? ColorHelper.grey200 : Colors.transparent,
        // filled: true,
        hintText: hintText,
        counter: const Offstage(),
        hintStyle: commanStyle ?? const TextStyle(color: ColorHelper.greyColor,
            fontWeight: FontHelper.medium, fontSize: FontHelper.size_14),
        prefixIcon: icon,
        suffixIcon: suffixIcon,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.grey300),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.grey300),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.grey300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.primaryColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.redColor),
        ),
      ),
      onFieldSubmitted: onFieldSubmitted ?? (String v){
        FocusScope.of(context).requestFocus(nextFocus);
      },
      validator: validator ??  (val) {
        if(errorMessage?.isNotEmpty??false){
          if(maxLength == null){
            if (val!.isEmpty) {
              return errorMessage;
            }else{
              return null;
            }
          }
          else{
            if(maxLength != controller.text.length){
              return errorMessage;
            }
          }

        }
        return null;
      },
    );
  }
}

class EmailTextField extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode? currentFocus, nextFocus;
  final bool? readOnly;
  const EmailTextField({super.key, required this.controller, this.currentFocus, this.nextFocus, this.readOnly});

  @override
  State<EmailTextField> createState() => _EmailTextFieldState();
}

class _EmailTextFieldState extends State<EmailTextField> {

  @override
  void initState() {
    // widget.currentFocus?.addListener(() => setState(() {}));
    super.initState();
  }

  @override
  void dispose() {
    // widget.currentFocus?.removeListener;
    // widget.currentFocus?.dispose();
    widget.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: widget.currentFocus,
      readOnly: widget.readOnly??false,
      cursorColor: ColorHelper.primaryColor,
      keyboardType: TextInputType.emailAddress,
      style: const TextStyle(color: ColorHelper.primaryColor,
          fontWeight: FontHelper.medium,
          fontSize: FontHelper.size_18),
      cursorHeight: DimensHelper.dimens_20,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_30,vertical: DimensHelper.dimens_16),
        fillColor: ColorHelper.grey200,
        // widget.readOnly==true ? ColorHelper.grey200 : Colors.transparent,
        filled: true,
        hintText: AppString.enterEmailAddress,
        hintStyle: const TextStyle(color: ColorHelper.greyColor,
            fontWeight: FontHelper.medium, fontSize: FontHelper.size_14),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(DimensHelper.dimens_12),
          child: Image.asset(AppImages.emailIcon,
              color: widget.currentFocus!.hasFocus
                  ? ColorHelper.primaryColor
                  : ColorHelper.greyColor,
              width: DimensHelper.dimens_1,height: DimensHelper.dimens_1,fit: BoxFit.contain
          ),
        ),
        // const Icon(Icons.email_outlined),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.grey300),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.grey300),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.grey300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.primaryColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.redColor),
        ),
      ),
      onFieldSubmitted: (String v){
        FocusScope.of(context).requestFocus(widget.nextFocus);
      },
      validator: (val) {
        if (val!.isEmpty) {
          return AppString.enterEmailAddress;
        } else if (!val.contains('@') && !val.contains('.com')){
          return AppString.enterValidEmailAddress;
        }else{
          return null;
        }
      },
    );
  }
}


class PasswordTextField extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode? currentFocus, nextFocus;
  final String? hintText;

  const PasswordTextField({
    super.key,
    required this.controller,
    this.currentFocus,
    this.nextFocus,
    this.hintText,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  ValueNotifier<bool> obSecurePassword = ValueNotifier(true);
  // FocusNode? currentFocus;



  @override
  void initState() {
    // widget.currentFocus?.addListener(() => setState(() {}));
    super.initState();
  }

  @override
  void dispose() {
    // widget.currentFocus?.removeListener;
    // widget.currentFocus?.dispose();
    obSecurePassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: obSecurePassword,
      builder: (context, value, child) {
        return TextFormField(
          controller: widget.controller,
          focusNode: widget.currentFocus,
          obscureText: obSecurePassword.value,
          cursorColor: ColorHelper.primaryColor,
          keyboardType: TextInputType.text,
          obscuringCharacter: "*",
          style: const TextStyle(
            color: ColorHelper.primaryColor,
            fontWeight: FontHelper.medium,
            fontSize: FontHelper.size_18,
          ),
          cursorHeight: DimensHelper.dimens_20,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_30,vertical: DimensHelper.dimens_16),
            hintText: widget.hintText ?? AppString.enterPassword,
            hintStyle: const TextStyle(
              color: ColorHelper.greyColor,
              fontWeight: FontHelper.medium,
              fontSize: FontHelper.size_14,
            ),
            filled: true,
            fillColor: ColorHelper.grey200,
            prefixIcon: Padding(
              padding: const EdgeInsets.all(DimensHelper.dimens_12),
              child: Image.asset(
                AppImages.passWordIcon,
                color: widget.currentFocus!.hasFocus
                    ? ColorHelper.primaryColor
                    : ColorHelper.greyColor,
                width: DimensHelper.dimens_1,
                height: DimensHelper.dimens_1,
                fit: BoxFit.contain,
              ),
            ),
            suffixIcon: IconButton(
              onPressed: () {
                obSecurePassword.value = !obSecurePassword.value;
              },
              icon: Icon(
                obSecurePassword.value ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                color: ColorHelper.greyIcon2Color,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
              borderSide: const BorderSide(color: ColorHelper.grey300),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
              borderSide: const BorderSide(color: ColorHelper.grey300),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
              borderSide: const BorderSide(color: ColorHelper.grey300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
              borderSide: const BorderSide(color: ColorHelper.primaryColor),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
              borderSide: const BorderSide(color: ColorHelper.redColor),
            ),
          ),
          onFieldSubmitted: (String v){
            FocusScope.of(context).requestFocus(widget.nextFocus);
          },
          validator: (val) {
            if (val!.isEmpty) {
              return AppString.pleaseEnterPassword;
            } else {
              return null;
            }
          },
        );
      },
    );
  }
}


class PhoneNumberTextField extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode? focusNode, nextFocus;
  final bool? readOnly;
  final String? hintText;
  const PhoneNumberTextField({super.key, required this.controller, this.focusNode, this.readOnly, this.nextFocus, this.hintText});

  @override
  State<PhoneNumberTextField> createState() => _PhoneNumberTextFieldState();
}

class _PhoneNumberTextFieldState extends State<PhoneNumberTextField> {


  @override
  void initState() {
    // widget.focusNode?.addListener(() => setState(() {}));
    super.initState();
  }


  @override
  void dispose() {
    // widget.focusNode?.removeListener;
    // widget.focusNode?.dispose();
    widget.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      cursorColor: ColorHelper.primaryColor,
      readOnly: widget.readOnly ?? false,
      keyboardType: TextInputType.phone,
      inputFormatters: [
        LengthLimitingTextInputFormatter(12),
        FilteringTextInputFormatter.digitsOnly
      ],
      style: const TextStyle(color: ColorHelper.primaryColor,
          fontWeight: FontHelper.medium, fontSize: FontHelper.size_18),
      onFieldSubmitted: (String v){
        FocusScope.of(context).requestFocus(widget.nextFocus);
      },
      cursorHeight: DimensHelper.dimens_20,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_30,vertical: DimensHelper.dimens_16),
        fillColor: ColorHelper.grey200,
        filled: true,
        hintText: widget.hintText ?? AppString.enterContactNumber,
        hintStyle: const TextStyle(color: ColorHelper.greyColor,
            fontWeight: FontHelper.medium, fontSize: FontHelper.size_14),
        // prefixIcon: Padding(
        //   padding: const EdgeInsets.all(DimensHelper.dimens_10),
        //   child: Image.asset(AppImages.phoneIcon,
        //       color: widget.focusNode!.hasFocus
        //           ? ColorHelper.primaryColor
        //           : ColorHelper.greyColor,
        //       width: DimensHelper.dimens_1,height: DimensHelper.dimens_1,fit: BoxFit.contain
        //   ),
        // ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.grey300),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.grey300),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.grey300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_30),
          borderSide:  BorderSide(color:  widget.readOnly==true ? ColorHelper.grey300 :ColorHelper.primaryColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          borderSide: const BorderSide(color: ColorHelper.redColor),
        ),
      ),
      validator: (val) {
        if (val!.isEmpty) {
          return AppString.pleaseEnterPhoneNumber;
        }
          // else if (val.length != 12){
        //   return AppString.enterValidPhoneNumber;
        // }
        else{
          return null;
        }
      },
    );
  }
}
