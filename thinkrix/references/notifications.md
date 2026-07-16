# Notifications, Badges, Realtime, And Behavior Actions

Thinkrix uses Trix notification runtime code, not the HeaderNotification component, to own realtime polling/WebSocket behavior.

## Realtime Config

Backend config shape:

```php
'realtime' => [
    'enabled' => true,
    'driver' => 'polling',
    'polling' => [
        'interval' => 15000,
        'api' => '/notifications/poll',
    ],
    'websocket' => [
        'url' => '',
    ],
    'behaviors' => [],
],
```

This is injected into frontend config as `window.__LARTRIX_CONFIG__.realtime`.

Frontend service:

- `trix/src/service/notification/realtime.ts`
- `useNotificationRealtime().start(config.realtime)`
- starts after login and app bootstrap
- stops on logout/reset

Only unread messages should trigger toasts/behaviors. The poll query `RealtimeService::getNewMessages()` filters `where('is_read', false)` (in addition to `id > since_id`), so already-read messages are never returned by `/notifications/poll` and therefore never re-notified — even on the first poll (`since_id=0`) where historical messages would otherwise be pulled in. Keep this filter aligned with `getUnreadCount()`.

## Notification Message Shape

```json
{
  "id": "audit-1001",
  "title": "Audit pending",
  "content": "Please review",
  "type": "audit.pending",
  "isRead": false,
  "createdAt": "2026-06-28T10:00:00+08:00",
  "extra": {}
}
```

The `type` drives badges and behavior actions.

## Badge Counts

Menu route meta:

```json
{
  "badge": {
    "source": "notification",
    "types": ["audit.pending"],
    "mode": "count",
    "max": 99
  }
}
```

Custom header item:

```php
'custom_items' => [
    [
        'icon' => 'mdi:clipboard-check-outline',
        'tooltip' => '待审核',
        'badge' => [
            'source' => 'notification',
            'types' => ['audit.pending'],
            'mode' => 'count',
            'max' => 99,
        ],
        'click' => 'link',
        'click_target' => '/admin/audit',
    ],
],
```

Badge source options:

- `notification`: count unread messages in the notification store.
- `static`: show a fixed `value`.

When an audit is completed, mark the corresponding notification read. The badge count will decrease because it reads from the notification store.

## Behavior Actions

Do not use legacy `sound` or `playTimes` directly under a behavior. Use `actions`.

Config-level actions:

```php
'behaviors' => [
    'audit.pending' => [
        'actions' => [
            ['type' => 'sound', 'src' => '/sounds/audit.mp3', 'times' => 3],
            ['type' => 'notification', 'title' => '新的审核任务'],
        ],
    ],
],
```

Message-level override:

```json
"extra": {
  "actions": [
    { "type": "sound", "src": "/sounds/audit-important.mp3", "times": 3 }
  ]
}
```

If `extra.actions` exists, it overrides the configured actions for that message.

Built-in actions:

- `sound`: `src`, `times`
- `notification`: `title`, `content`, `duration`

Custom action registration:

```ts
import { useNotificationRealtime } from '@/service/notification';

useNotificationRealtime().registerBehaviorAction('custom-audit', async (action, message) => {
  console.log(action, message);
});
```

Matching config:

```php
['type' => 'custom-audit', 'payload' => ['level' => 'urgent']]
```

Each message id runs behavior actions once, even if a later poll returns the same message again.
