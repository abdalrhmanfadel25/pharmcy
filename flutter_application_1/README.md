# Flutter Pharmacy Application

This project is a Flutter application designed for managing pharmacy-related tasks, including user registration, product listing, and cart management. It features a clean architecture with separate files for models, screens, widgets, and utilities.

## Project Structure

```
flutter_application_1
├── lib
│   ├── main.dart                  # Entry point of the application
│   ├── core
│   │   ├── enums.dart             # Defines user roles
│   │   └── wave_clipper.dart      # Custom clipper for curved headers
│   ├── models
│   │   └── product_item.dart      # Represents a product item
│   ├── screens
│   │   ├── home_screen.dart       # Main screen with bottom navigation
│   │   ├── product_list_screen.dart# Displays a list of products
│   │   ├── profile_screen.dart     # User profile management
│   │   ├── signup_screen.dart      # User registration screen
│   │   ├── verification_screen.dart # User verification process
│   │   └── vendor_cart_screen.dart  # Cart management for users
│   ├── widgets
│   │   ├── discount_banner.dart     # Promotional banner widget
│   │   ├── product_card.dart        # Displays product information
│   │   └── product_list_item.dart   # Represents a product in the list
│   └── utils
│       └── validators.dart          # Utility functions for input validation
├── pubspec.yaml                    # Flutter project configuration
└── README.md                       # Project documentation
```

## Setup Instructions

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd flutter_application_1
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the application:**
   ```bash
   flutter run
   ```

## Usage

- **User Registration:** Users can sign up by providing their details on the signup screen.
- **Verification:** After signing up, users will receive a verification code to confirm their registration.
- **Product Listing:** Users can browse through a list of products, filter them, and search for specific items.
- **Cart Management:** Users can add products to their cart and manage their selections.
- **Profile Management:** Users can view and edit their profile information.

## Contributing

Contributions are welcome! Please open an issue or submit a pull request for any enhancements or bug fixes.

## License

This project is licensed under the MIT License. See the LICENSE file for more details.