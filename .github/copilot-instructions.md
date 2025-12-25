# Copilot / AI Agent Instructions for this repo

## Quick context
- Two-part project: a CodeIgniter 4 backend (PHP) and a Flutter frontend (`frontend_app`). Backend serves a small REST API for `mahasiswa` (student) resources consumed by the Flutter app.
- Backend entrypoint: `public/index.php` (dev server: `php spark serve` → default http://localhost:8080).

## Core architecture & patterns
- API controllers live under `app/Controllers/Api`. Example: `app/Controllers/Api/Mahasiswa.php`.
  - Controllers extend `CodeIgniter\RESTful\ResourceController` and use `ResponseTrait`.
  - They parse JSON payloads using `$this->request->getJSON(true)` and return standard JSON shapes:
    - Success: { status, message, data } (HTTP 200/201)
    - Not found / validation errors: appropriate HTTP codes (404, 400) with message and optional `errors` array.
- Models in `app/Models` (example: `MahasiswaModel.php`) declare:
  - `protected $table`, `protected $primaryKey`, `protected $allowedFields` (only these fields are writeable), timestamps and `$validationRules` / `$validationMessages`.
  - Use `is_unique[table.column,id,{id}]` pattern to allow updates without failing uniqueness checks.
- Routing: `app/Config/Routes.php` registers API resource routes (e.g. `$routes->group('api', ...); $routes->resource('mahasiswa', ...)`).
- CORS: `app/Filters/Cors.php` sets permissive headers for dev (`Allow-Origin: *`) and handles OPTIONS.

## Frontend integration specifics
- Flutter service: `frontend_app/lib/services/api_service.dart` expects the backend at `baseUrl = 'http://localhost:8080/api'` and expects responses with a `data` field.
  - For Android emulator use `10.0.2.2` instead of `localhost`.
  - For physical devices, use the host machine IP address.
- Model mapping: `frontend_app/lib/models/mahasiswa.dart` mirrors backend fields and handles `created_at` / `updated_at` optional fields.

## Important developer workflows & commands
- Backend:
  - Install dependencies: `composer install` (or `composer update` to update framework files).
  - Copy `env` → `.env` and adjust `database.*` and `CI_ENVIRONMENT` as needed. See `README.md` and `app/Config/Database.php` for defaults (MySQL, DB: `db_mahasiswa`).
  - Run dev server: `php spark serve` (default port 8080). Point web server to `public/` not project root.
  - Run tests: use PHPUnit (project contains `phpunit.xml.dist`). Typical: `vendor/bin/phpunit` or `php spark test` depending on local setup. Tests use the `tests` DB group (SQLite in-memory) when `ENVIRONMENT === 'testing'`.
- Frontend:
  - Install packages: `flutter pub get`.
  - Run app: `flutter run` (adjust `ApiService.baseUrl` to match device/emulator).

## Conventions and pitfalls to follow
- Always use `allowedFields` in models for writes — don't update DB columns that aren't listed.
- Model validation is authoritative: use `$model->errors()` to inspect validation failures and return them as `errors` in the response.
- Controller responses follow the { status, message, data } envelope — agents should keep this consistent for backward compatibility with the Flutter client.
- When adding a new resource:
  1. Create `app/Models/<Name>Model.php` with `$allowedFields` and validation rules.
  2. Create `app/Controllers/Api/<Name>.php` extending ResourceController and using `ResponseTrait`.
  3. Register resource in `app/Config/Routes.php` using `$routes->resource('<name>')`.
- Prefer `$this->request->getJSON(true)` over `getRawInput()` to parse JSON body easily.

## Files to reference when performing changes
- Backend: `app/Controllers/Api/Mahasiswa.php`, `app/Models/MahasiswaModel.php`, `app/Config/Routes.php`, `app/Filters/Cors.php`, `app/Config/Database.php`, `.env`.
- Frontend: `frontend_app/lib/services/api_service.dart`, `frontend_app/lib/models/mahasiswa.dart`.

## Examples (copy/paste snippets)
- Register a resource route:
```php
$routes->group('api', ['namespace' => 'App\Controllers\Api'], function($routes){
  $routes->resource('mahasiswa', ['controller' => 'Mahasiswa']);
});
```
- Parse JSON in controller:
```php
$input = $this->request->getJSON(true);
```
- Typical JSON success response (used in controllers):
```php
return $this->respond([
  'status' => 'success',
  'message' => '...'
  'data' => $data
], 200);
```

## When to ask the human
- If a change affects the API shape (remove/add top-level fields other than `data/message/status`), confirm with the frontend owner as Flutter relies on the envelope.
- When database schema changes are needed for production (no migrations present), confirm whether to add migrations/seeds and how to run them in deployment.

---
If any of these sections are unclear or you want more examples (e.g., a guide for adding a new resource with migrations and sample Flutter calls), tell me what you'd like clarified and I will iterate. ✅