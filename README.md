# T-Store: Flutter E-Commerce App

> 🚧 **Work in progress.** This app is still being built. The main screens and UI are in place, and I'm adding new features and connecting it to real data step by step.

T-Store is a mobile shopping app built with Flutter. It takes the user through the whole shopping journey, from onboarding and signing in to browsing products, adding them to the cart and checking out. It supports both light and dark mode.

## Features so far

**Getting started**
- Onboarding screens with page indicator and skip option
- Login and sign up
- Email verification and success screens
- Forgot password and reset password

**Shopping**
- Home screen with promo banner carousel, categories and popular products
- Store screen with featured brands and category tabs
- All brands, brand products and sub-categories
- All products list with sorting
- Product details with image slider, variations, ratings and reviews
- Wishlist

**Cart and checkout**
- Cart with add and remove buttons
- Checkout with coupon code, payment method, shipping address and order summary
- My Orders

**Account**
- Profile screen
- Settings menu
- Saved addresses and add new address

**Design**
- Light and dark theme that follows the phone's system setting
- Reusable widgets for product cards, headers, chips, images and more
- Poppins font throughout

## Built with

- [Flutter](https://flutter.dev/) and Dart
- [GetX](https://pub.dev/packages/get) for state management and navigation
- [GetStorage](https://pub.dev/packages/get_storage) for local storage
- [http](https://pub.dev/packages/http) for API requests
- [carousel_slider](https://pub.dev/packages/carousel_slider), [smooth_page_indicator](https://pub.dev/packages/smooth_page_indicator), [flutter_rating_bar](https://pub.dev/packages/flutter_rating_bar), [readmore](https://pub.dev/packages/readmore) and [Iconsax](https://pub.dev/packages/iconsax) for the UI
- [flutter_native_splash](https://pub.dev/packages/flutter_native_splash) for the splash screen

## Project structure

```
lib/
├── main.dart              # App entry point
├── app.dart               # App setup and themes
├── navigation_menu.dart   # Bottom navigation: Home, Store, Wishlist, Profile
├── common/                # Shared widgets and styles
├── features/
│   ├── authentication/    # Onboarding, login, sign up, password reset
│   ├── shop/              # Home, store, products, cart, checkout, orders
│   └── personalization/   # Profile, settings, addresses
├── data/                  # Repositories and services (in progress)
└── utils/                 # Constants, theme, helpers, validators, formatters
```

## Getting started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.

```bash
git clone https://github.com/rdaiban98-hash/e-commerce-app.git
cd e-commerce-app
flutter pub get
flutter run
```

## What's next

- [ ] Connect sign in and sign up to a real backend
- [ ] Load products, brands and categories from a database instead of sample data
- [ ] Make the cart, wishlist and orders save real data
- [ ] Add payment integration
- [ ] Testing and performance improvements
