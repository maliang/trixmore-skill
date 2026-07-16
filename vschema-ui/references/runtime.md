# Runtime Responsibilities

Use this reference when modifying renderer behavior or deciding where a feature belongs.

## Generic In vschema-ui

- parse schema objects into renderable runtime structures
- evaluate expressions without assuming a backend framework
- dispatch events from schema-defined handlers
- manage renderer state and scoped context
- register and resolve components without knowing a concrete UI library
- fetch generic remote data from schema configuration
- expose Vue plugin/composable APIs

## Product-Specific In Trix

- Naive UI component names and model adapters
- Lartrix or Thinkrix API prefixes
- auth token storage, headers, and refresh rules
- upload URL/header conventions
- admin route and menu metadata
- notification, badge, and theme conventions

If a proposed change names a backend, route convention, browser storage key, or Naive UI component, it probably belongs in Trix.

