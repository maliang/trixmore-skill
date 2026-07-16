# Notifications, Realtime, Badges, And Header Items

Use this reference for notification center, polling/WebSocket, behavior actions, custom header items, and badge counts.

## Public Payloads

Keep these payload shapes aligned with Thinkrix and Trix:

- `realtime.enabled`
- `realtime.driver`
- `realtime.polling.api`
- `realtime.polling.interval`
- `realtime.websocket.url`
- `realtime.behaviors`
- menu/header `badge`

## Laravel Implementation

Implement backend behavior with Laravel services, Eloquent models, config, events/jobs/listeners when appropriate. Do not copy ThinkPHP services or ORM patterns.

## Badges

Badge counts should not depend on the current notification page. Count unread records with a query, filtered by user/guard/type as needed.

Menu and header badge config should use `badge` config, not deprecated `badge_api` or `badge_color` conventions.

## Behavior Actions

Frontend behavior actions live in Trix. Backend should expose behavior config and notification message types. A message type such as `audit.pending` can trigger actions such as sound and notification if configured.
