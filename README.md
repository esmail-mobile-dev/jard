# Jard

An inventory and sales app built with Flutter that sells by scanning barcodes. Data is stored locally on the device.

![Jard](assets/screenshots/jard_1_cover.png)

## Features

- **Sell by scanning:** scan products to add them to an invoice with a running total.
- **Inventory management:** organize products into categories, add them by barcode scan, and edit them.
- **Sales history:** every invoice is saved and can be opened to see its items.
- **Excel import and export:** move your data in and out of the app.
- **Language switching:** change the app language from the inventory menu.

## Screenshots

<p>
  <img src="assets/screenshots/jard_2_selling.png" width="32%" alt="Selling by scanning">
  <img src="assets/screenshots/jard_3_inventory.png" width="32%" alt="Inventory">
  <img src="assets/screenshots/jard_4_history.png" width="32%" alt="Sales history">
</p>

## Tech stack

| Purpose | Tool |
|---|---|
| Framework | Flutter (Dart) |
| Architecture | Clean Architecture |
| State management | BLoC |
| Local database | sqflite |
| Preferences | SharedPreferences |

## Architecture

The project follows Clean Architecture, separating responsibilities into layers:

- **Presentation:** screens, widgets and BLoCs.
- **Domain:** entities, use cases and repository contracts.
- **Data:** repository implementations and local data sources (sqflite, SharedPreferences).

## Database

The SQLite database (`dintest.db`) has four tables: `Category`, `Products`, `Sales` and `SaleItem`.

## Getting started

You need the Flutter SDK and a physical device with a camera for barcode scanning.

```bash
git clone <https://github.com/esmail-mobile-dev/jard.git>
flutter pub get
flutter run
```

## 👨‍💻 Developer


ESMAIL ALFAHAD

Flutter Developer | Mobile Developer

LinkedIn: www.linkedin.com/in/esmail-alfahad
