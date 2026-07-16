# Auth, Upload, Token, And JSON Renderer Requests

Trix has multiple request paths. Keep their token behavior consistent.

## Normal API Requests

Normal API calls go through `trix/src/service/request`.

Important files:

- `trix/src/service/request/adapter.ts`
- `trix/src/service/request/index.ts`
- `trix/src/store/modules/auth/shared.ts`
- `trix/src/store/modules/auth/index.ts`

The token is stored through the local storage helper, not by raw `localStorage.getItem()` calls. Avoid hard-coding storage names in feature code.

## JSON Renderer Requests

Schema-driven pages use the JSON renderer config:

- `trix/src/config/json-renderer.ts`
- `trix/src/plugins/json-renderer.ts`
- `trix/src/plugins/json-renderer-auth.ts`

`jsonRendererConfig` controls:

- `baseURL`
- `defaultHeaders`
- response data paths/formats
- `withToken`
- `tokenKey`
- `tokenHeaderName`
- `tokenPrefix`

When schema fetches, init APIs, UI APIs, downloads, or upload components need auth, prefer shared helpers from this layer instead of duplicating token lookup.

## Upload Auth

`NUpload` is wrapped by the Trix upload auth plugin:

- `trix/src/plugins/upload-auth.ts`
- tests: `trix/test/plugins/upload-auth.test.ts`

Expected behavior:

- Upload headers should use the same token getter as JSON renderer requests.
- If a host app stores the token under a configured key such as `TRIX_token`, upload must still work.
- Do not solve upload auth by disabling backend auth unless the upload endpoint is intentionally public.

## Thinkrix Upload APIs

When adding upload endpoints in Thinkrix:

1. Decide whether the endpoint is public or authenticated.
2. If authenticated, use the normal admin guard/token middleware.
3. Ensure frontend schema upload config uses the AuthUpload/NUpload wrapper.
4. Verify the request includes the configured `Authorization` header.

The Thinkrix image upload endpoint is `POST {api_prefix}/upload/image` (`UploadController::image`, authenticated). It returns `success(__t('upload.ok'), ['url' => ..., 'path' => ..., 'name' => ..., 'size' => ..., 'mime' => ...])`, so the uploaded URL is at `data.url`.

## Writing The Uploaded URL Back To The Form

naive-ui's `onFinish` callback file object has **no** `response` field; the server response is only on the XHR event. So read the URL from `$event.event.target.response` (a raw JSON string) and parse it:

```php
Upload::make()
    ->action($uploadAction)
    ->showFileList(false)
    ->props(['name' => 'file'])
    ->on('finish', [
        // NOT $event.file.response (does not exist in naive-ui onFinish)
        ['set' => 'formData.logo', 'value' => '{{ JSON.parse($event.event.target.response)?.data?.url || "" }}'],
        ['call' => '$methods.$message.success', 'args' => [__t('upload.ok')]],
    ]);
```

Prefer the `OneImgUp` business component (see `references/schema-ui.md`) instead of hand-wiring `Upload` for single images; it already reads the URL from the XHR response, handles empty/hover/delete, and centers the preview.

## Common Bugs

- Upload works in normal API code but fails in `NUpload`: the upload component is bypassing shared token helpers.
- Browser storage contains `TRIX_token`, but upload looks for `token`: token key is hard-coded.
- Schema API requests work but upload fails: JSON renderer auth and upload auth are not using the same helper.
- Uploaded image URL is never saved: schema reads `$event.file.response?...` which is always empty in naive-ui `onFinish`. Read `$event.event.target.response` and `JSON.parse` it instead (or use `OneImgUp`).
