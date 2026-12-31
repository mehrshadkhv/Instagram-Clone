<div dir="rtl" align="right">

[English](README.md) | [فارسی](README.fa.md)

# کلون اینستاگرام (Moodinger)

رابط کاربری یک کلون اینستاگرام با تم تیره که با فلاتر و دارت پیاده‌سازی شده است. این پروژه جریان کامل فرانت‌اند برنامه را از صفحه اسپلش و فرم‌های ثبت‌نام و ورود گرفته تا فید اصلی، اکسپلور، ثبت پست، بخش فعالیت‌ها، پروفایل کاربر و تغییر اکانت پوشش می‌دهد.

<div dir="ltr" align="left">

![Flutter](https://img.shields.io/badge/Flutter-3.50.0-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.12.0-0175C2?logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green.svg)

</div>

## دموی برنامه

<p align="center">
  <img src="assets/screenshots/app_demo.gif" alt="دموی اجرای برنامه" width="260" />
</p>

## اسکرین‌شات‌ها

### شروع برنامه و احراز هویت

| آیکون برنامه | صفحه اسپلش | ثبت‌نام | ورود |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/application_logo.png" alt="آیکون برنامه" width="200" /> | <img src="assets/screenshots/splash_screen.png" alt="صفحه اسپلش" width="200" /> | <img src="assets/screenshots/signup_screen.png" alt="صفحه ثبت‌نام" width="200" /> | <img src="assets/screenshots/login_screen.png" alt="صفحه ورود" width="200" /> |

### فید اصلی، اشتراک‌گذاری، جستجو و افزودن پست

| صفحه خانه | شیت اشتراک‌گذاری | جستجو و اکسپلور | افزودن محتوا |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/home_screen.png" alt="صفحه خانه" width="200" /> | <img src="assets/screenshots/share_bottomsheet.png" alt="شیت اشتراک‌گذاری" width="200" /> | <img src="assets/screenshots/search_screen.png" alt="صفحه جستجو" width="200" /> | <img src="assets/screenshots/add_content_screen.png" alt="صفحه افزودن محتوا" width="200" /> |

### فعالیت‌ها و تغییر اکانت

| فعالیت‌ها (Following) | فعالیت‌ها (You) | تغییر اکانت |
| :---: | :---: | :---: |
| <img src="assets/screenshots/activity_screen_following.png" alt="تب Following در فعالیت‌ها" width="200" /> | <img src="assets/screenshots/activity_screen_you.png" alt="تب You در فعالیت‌ها" width="200" /> | <img src="assets/screenshots/switch_account_screen.png" alt="صفحه تغییر اکانت" width="200" /> |

### پروفایل کاربر

| هدر پروفایل | تب پست‌ها | تب ذخیره‌شده‌ها |
| :---: | :---: | :---: |
| <img src="assets/screenshots/user_profile_screen.png" alt="صفحه پروفایل کاربر" width="200" /> | <img src="assets/screenshots/user_profile_screen_posts.png" alt="تب پست‌ها در پروفایل" width="200" /> | <img src="assets/screenshots/user_profile_screen_bookmarks.png" alt="تب ذخیره‌شده‌ها در پروفایل" width="200" /> |

## ویژگی‌های اصلی

- **جریان شروع و احراز هویت:** برنامه با `SplashScreen` باز می‌شود و بعد از ۲ ثانیه به `SignUpScreen` می‌رود. کاربر می‌تواند بین ثبت‌نام و ورود جابه‌جا شود و پس از تایید فرم، با پاک شدن تاریخچه صفحات قبلی وارد `MainScreen` می‌شود.
- **فرم‌های ثبت‌نام و ورود با اعتبارسنجی:** پیاده‌سازی با `Form`، `GlobalKey<FormState>` و ویجت مشترک `CustomTextFormField`. فرم ثبت‌نام نام کامل، فرمت نام کاربری، ایمیل، حداقل طول رمز عبور، تطابق تکرار رمز و تیک پذیرش قوانین را بررسی می‌کند و دکمه نمایش/مخفی‌سازی رمز عبور و حذف فاصله‌های اضافه ورودی را هم دارد.
- **فید خانه و استوری‌ها:** لیست افقی استوری‌ها با کادر نقطه‌چین صورتی، همراه با کارت پست‌ها و نوار ابزار شیشه‌ای (`BackdropFilter`) برای لایک، کامنت، اشتراک‌گذاری و ذخیره.
- **شیت اشتراک‌گذاری کشیدنی:** با زدن آیکون اشتراک‌گذاری روی پست، یک `DraggableScrollableSheet` با افکت تار (Blur)، فیلد جستجو، گرید ۴ ستونه کاربران و دکمه ارسال باز می‌شود.
- **جستجو و اکسپلور:** نوار جستجو همراه با آیکون اسکن، تگ‌های افقی دسته‌بندی و گرید نامتقارن تصاویر با `SliverQuiltedGridDelegate`.
- **صفحه افزودن محتوا:** نمایش پیش‌نمایش بزرگ تصویر انتخاب‌شده، گرید ۳ ستونه گالری و نوار پایین برای بخش‌های Draft، Gallery و Take.
- **بخش فعالیت‌ها (Activity):** دارای دو تب `Following` و `You` با دسته‌بندی زمانی (`New`، `Today` و `This week`) که بسته به مقدار `ActivityStatus` دکمه `Follow`، `Message` یا تصویر بندانگشتی پست را نمایش می‌دهد.
- **پروفایل کاربر:** هدر بازشونده با `SliverAppBar`، اطلاعات و بیوگرافی کاربر، دکمه‌های Follow و Message، لیست هایلایت‌ها و دو تب پین‌شده Posts و Bookmarks داخل `NestedScrollView`.
- **تغییر اکانت (Switch Account):** با نگه داشتن طولانی روی آیکون پروفایل در نوار پایین (`BottomNavigationBar`) صفحه تغییر اکانت با کارت شیشه‌ای باز می‌شود که امکان تایید اکانت فعلی یا رفتن به `LoginScreen` را می‌دهد.

## ساختار فنی و معماری

پروژه از ساختار ساده و صفحه‌محور (Screen-first) استفاده می‌کند و وابسته به پکیج خارجی برای State Management نیست. مدیریت وضعیت‌های داخلی مثل تب فعال در نوار پایین، تب‌ها، وضعیت فرم‌ها و نمایش رمز عبور با `StatefulWidget`، `IndexedStack`، `TabController` و `DefaultTabController` انجام شده است. رنگ‌های برنامه به‌صورت متمرکز در `constants.dart` تعریف شده‌اند و فیلدهای ورودی از ویجت `CustomTextFormField` استفاده می‌کنند.

### ساختار پوشه‌ها

<div dir="ltr" align="left">

```text
lib/
├── main.dart
├── constants/
│   └── constants.dart
├── model/
│   └── enums/
│       └── activity_type_enum.dart
├── screens/
│   ├── splash_screen.dart
│   ├── sign_up_screen.dart
│   ├── login_screen.dart
│   ├── main_screen.dart
│   ├── home_screen.dart
│   ├── share_bottomsheet.dart
│   ├── search_screen.dart
│   ├── add_content_screen.dart
│   ├── activity_screen.dart
│   ├── user_profile_screen.dart
│   └── switch_account_screen.dart
└── widgets/
    └── custom_text_form_field.dart
```

</div>

### پکیج‌های اصلی

| پکیج | کاربرد |
| :--- | :--- |
| `material_ui` | ویجت‌ها و تم‌های Material Design (`^1.11.0`) |
| `flutter_staggered_grid_view` | گرید نامتقارن تصاویر در صفحات جستجو و پروفایل (`^0.7.0`) |
| `dotted_border` | کادر نقطه‌چین گرد دور آواتار استوری‌ها (`^3.1.0`) |
| `cupertino_icons` | مجموعه آیکون‌های Cupertino (`^1.0.8`) |
| `flutter_lints` | قوانین تحلیل استاتیک کد (`^6.0.0`، در بخش dev) |

### فونت‌ها

در `pubspec.yaml` خانواده فونت **Gilroy** (`GR`، `GM`، `GB`، `GEB` و `GH`) برای متن‌های انگلیسی رابط کاربری و فونت **Shabnam Medium** (`SM`) برای متن‌های فارسی بخش پروفایل و بیوگرافی اضافه شده است.

## راه‌اندازی و اجرا

### پیش‌نیازها

- نصب بودن Flutter SDK نسخه `3.50.0` و دسترسی به دستور `flutter` در `PATH`
- Dart SDK نسخه `^3.12.0`
- شبیه‌ساز اندروید، iOS یا دستگاه فیزیکی متصل

### نصب و اجرا

۱. کلون کردن مخزن:

<div dir="ltr" align="left">

```bash
git clone https://github.com/mehrshadkhv/Instagram-Clone.git
cd Instagram-Clone
```

</div>

۲. دریافت وابستگی‌ها:

<div dir="ltr" align="left">

```bash
flutter pub get
```

</div>

۳. اجرای برنامه:

<div dir="ltr" align="left">

```bash
flutter run
```

</div>

## لایسنس

این پروژه تحت لایسنس MIT منتشر شده است. برای جزئیات بیشتر فایل [LICENSE](LICENSE) را ببینید.

</div>
