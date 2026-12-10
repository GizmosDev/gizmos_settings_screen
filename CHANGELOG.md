
## 0.0.1-alpha.1 - 2021/01/25

* Initial pre-release


## 0.1.0-nullsafety.1 - 2021/05/08

* Null-safety
* Minor API tweaks:
    * `sectionHeader` and `sectionFooter` moved their string parameters into optional named parameters instead
        ```dart
        Widget sectionHeader(BuildContext context, {Key? key, String? header, Map<String, dynamic>? extraInfo})
        Widget sectionFooter(BuildContext context, {Key? key, String? footer, Map<String, dynamic>? extraInfo})
        ```


## 0.1.0-nullsafety.2 - 2021/05/10

* Added a missing `?`
* Minor code/comment clean up


## 0.3.0 - 2025/05/30

### Notes:
  * Updated required SDK version: `>=3.6.0 <4.0.0`
  * Updated required Flutter version: `>=3.27.0`
  * Updated dependencies
  * Updated various deprecated API's to their current replacements
  * Updated build scripts (Gradle etc)
  * Dropped `-nullsafety` pre-release tag in the version number

### Additions:

#### Extensions:


## 0.4.0 - 2025/05/30

### Notes:
  * Static analyis updates/clean up
  * [Breaking] Changed enum members to be lowerCamelCase (see: https://dart.dev/tools/linter-rules/constant_identifier_names)

### Additions:

#### Extensions:


## 0.5.0 - 2025/10/15

### Notes:
  * Bumped dependencies
  * Bumped sdk requirements to `>=3.8.0 <4.0.0`

### Additions:

#### Extensions:


## 0.6.0 - 2026/12/10

### Notes:
  * [Breaking] Migrated to Flutter 3.50: replaced the deprecated `package:flutter/material.dart` and `package:flutter/cupertino.dart` imports with [`material_ui`](https://pub.dev/packages/material_ui) and [`cupertino_ui`](https://pub.dev/packages/cupertino_ui). Apps using this package must migrate to `material_ui`/`cupertino_ui` at the same time, since their `ThemeData`, `Theme` and widgets are different types from `flutter/material`'s.
  * Added `material_ui: ^1.11.1` and `cupertino_ui: ^1.1.7` dependencies
  * Bumped requirements: sdk `>=3.14.0 <4.0.0`, flutter `>=3.50.0`
  * Replaced the deprecated `Switch.activeColor` with `activeThumbColor`

### Additions:

#### Extensions:
