# Auth, Upload, And Tokens

Use this reference for Lartrix authentication, token access, and file uploads.

## Auth Stack

Lartrix should use Laravel-native auth pieces:

- Laravel guards/providers in `config/auth.php`
- Sanctum for API tokens
- Eloquent `AdminUser`
- Spatie Permission for roles and permissions

Do not replace these with Thinkrix custom token/RBAC logic unless the request explicitly asks for a contract change.

## Uploads

Upload endpoints should be authenticated when they modify admin-owned resources. For schema-rendered uploads, ensure Trix `NUpload` gets the same auth headers as normal API requests. Token lookup should use Trix shared auth helpers, not hard-coded browser storage keys.

## Logo Upload

For system settings logo upload, prefer `OneImgUp` or the local single-image component pattern. The field should:

- bind to `formData.logo`
- upload to the configured admin upload endpoint
- show preview in the upload area
- save the resulting URL/path into settings and theme config

## Request Shape

Keep upload responses simple and frontend-friendly:

```json
{
  "url": "/uploads/...",
  "path": "/uploads/...",
  "name": "logo.png"
}
```

If the response is wrapped in `data`, make sure the schema component reads the wrapped path.
