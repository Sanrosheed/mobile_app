# A Flutter Mobile App + Laravel REST API (Phase 1)

## Description

*A simple mobile application using Flutter, supported by a PHP Laravel REST API. This application demonstrates a successful communication between a mobile frontend and backend as well as data retrieval, form submission, validation, and basic error handling.*


## Project structure

```
mobile_app/
├── backend/   
├── mobile/    
└── README.md
```

## Requirements

- PHP 8.2+ and Composer
- SQLite (or MySQL)
- Flutter SDK 3.x and Android Studio (emulator) or a physical Android phone

## 1. Run the Laravel API

```bash
composer create-project laravel/laravel api
cd api
php artisan install:api      
```


```bash
php artisan migrate --seed
php artisan serve --host=0.0.0.0 --port=8000
```

## 2. Run the Flutter app

```bash
flutter create mobile
cd mobile
flutter pub add http
```

Then start an emulator and run:

```bash
flutter run
```

### API base URL

Set in `lib/services/api_service.dart`:

| Device | Base URL |
|---|---|
| Android emulator | `http://10.0.2.2:8000/api` |
| Physical phone (same Wi-Fi) | `http://<your-computer-IP>:8000/api` |

## API Endpoints

All responses are JSON in this format: `success`, `message`, and `data` (or `errors`).

### GET /api/items
Returns all items. Status: `200`.

```json
{
  "success": true,
  "message": "Items retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "Learn Flutter widgets",
      "description": "Go through StatelessWidget, StatefulWidget and basic layouts.",
      "category": "Flutter",
      "created_at": "2026-10-19T10:00:00.000000Z",
      "updated_at": "2026-10-19T10:00:00.000000Z"
    }
  ]
}
```

### GET /api/items/{id}
Returns one item. Status: `200`, or `404` if it does not exist.

```json
{ "success": false, "message": "Item not found", "data": null }
```

### POST /api/items
Body (JSON): `title` (required, max 255), `description` (required), `category` (required, max 100).

Success `201`:
```json
{
  "success": true,
  "message": "Item created successfully",
  "data": { "id": 4, "title": "New", "description": "Text", "category": "Flutter" }
}
```

Validation error `422`:
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": { "title": ["The title field is required."] }
}
```

Server error `500`:
```json
{ "success": false, "message": "Something went wrong on the server", "data": null }
```

Test with curl:
```bash
curl http://localhost:8000/api/items
curl -X POST http://localhost:8000/api/items \
  -H "Accept: application/json" -H "Content-Type: application/json" \
  -d '{"title":"Test","description":"Testing","category":"API"}'
```

## Features

- Home screen with total count and latest item from the API
- List screen with pull-to-refresh and empty state
- Details screen for a single record
- Add form with client-side and server-side validation
- Loading indicators, success messages and error messages (including no connection and timeout)
