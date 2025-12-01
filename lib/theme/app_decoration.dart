import 'package:flutter/material.dart';
import '../core/app_export.dart';

class AppDecoration {
  // Fill decorations
  static BoxDecoration get fillLightBlueA => BoxDecoration(
        color: appTheme.lightBlueA400,
      );
  static BoxDecoration get fillOnPrimaryContainer => BoxDecoration(
        color: theme.colorScheme.onPrimaryContainer,
      );

  static BoxDecoration get fillWhiteA => BoxDecoration(
    color: appTheme.whiteA700,
  );
// Outline decorations
  static BoxDecoration get outlineGray => BoxDecoration(
    color: appTheme.whiteA700,
    boxShadow: [
      BoxShadow(
        color: appTheme.gray80028,
        spreadRadius: 2.h,
        blurRadius: 2.h,
        offset: Offset(
          -0.5,
          2,
        ),
      )
    ],
  );
  static BoxDecoration get outlineGray40002 => BoxDecoration(
    color: appTheme.whiteA700,
    border: Border.all(
      color: appTheme.gray40002,
      width: 1.h,
    ),
  );
// Outline decorations
  static BoxDecoration get outlineErrorContainer => BoxDecoration(
        color: theme.colorScheme.onPrimaryContainer,
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.errorContainer,
            spreadRadius: 2.h,
            blurRadius: 2.h,
            offset: Offset(
              0,
              -1,
            ),
          )
        ],
      );
  static BoxDecoration get outlineErrorContainer1 => BoxDecoration(
        color: theme.colorScheme.onPrimaryContainer,
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.errorContainer.withOpacity(0.16),
            spreadRadius: 2.h,
            blurRadius: 2.h,
            offset: Offset(
              0,
              -4,
            ),
          )
        ],
      );

  static BoxDecoration get outlineGrayB => BoxDecoration(
    color: appTheme.gray50,
    border: Border.all(
      color: appTheme.gray400B2,
      width: 1.h,
    ),
  );


  static BoxDecoration get outlineGray40001 => BoxDecoration(
        color: theme.colorScheme.onPrimaryContainer,
        border: Border.all(
          color: appTheme.gray40001,
          width: 1.h,
        ),
      );
  static BoxDecoration get outlineGray80028 => BoxDecoration(
        color: theme.colorScheme.onPrimaryContainer,
        boxShadow: [
          BoxShadow(
            color: appTheme.gray80028,
            spreadRadius: 2.h,
            blurRadius: 2.h,
            offset: Offset(
              -0.5,
              2,
            ),
          )
        ],
      );
// Row decorations
  static BoxDecoration get row3 => BoxDecoration();
}

class BorderRadiusStyle {
  // Custom borders
  static BorderRadius get customBorderTL40 => BorderRadius.vertical(
        top: Radius.circular(40.h),
      );
// Rounded borders
  static BorderRadius get roundedBorder10 => BorderRadius.circular(
        10.h,
      );
  static BorderRadius get roundedBorder30 => BorderRadius.circular(
        30.h,
      );
}
