
# Weather App Blueprint

## Overview

A vibrant and clean weather forecast app for Lutzville, South Africa, using the OpenWeather One Call API.

## Features

*   **Current Weather:** Displays the current temperature, weather condition, and an icon representing the condition.
*   **5-Day Forecast:** A horizontally scrollable list of the next 5 days' weather forecast.
*   **Detailed Daily Metrics:** Users can tap on a day in the forecast to view more detailed information, such as humidity, wind speed, and UV index.
*   **Theme Toggle:** A button to switch between light and dark themes.

## Design

*   **Color Scheme:** A modern and sharp color scheme with gradients and shadows to create a "shiny" effect.
*   **Typography:** Expressive and clean fonts using `google_fonts`.
*   **Iconography:** Weather-specific icons to make the UI intuitive.
*   **Layout:** A clean, modern layout with good spacing and a clear visual hierarchy.
*   **Interactivity:** Subtle animations and a theme toggle to make the app more engaging.

## Plan for UI Enhancement

1.  **Add `provider` dependency:** Add the `provider` package for state management of the theme.
2.  **Create `ThemeProvider`:** Implement a `ThemeProvider` class to manage the app's theme.
3.  **Update `main.dart`:**
    *   Wrap the app in a `ChangeNotifierProvider`.
    *   Create new `ThemeData` for both light and dark modes with a more modern and "shiny" look. This will include:
        *   Gradients in the background.
        *   Shadows on UI elements to give them a "lifted" feel.
        *   A new, more expressive font from `google_fonts`.
    *   Add a theme toggle `IconButton` to the `AppBar`.
    *   Incorporate animations to make the UI more dynamic.
4.  **Refine `weather_forecast.dart`:** Update the UI of the weather forecast items to match the new design and add interactive feedback on tap.
