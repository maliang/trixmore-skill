# Actions, Expressions, And Security

Use this reference when modifying action execution, expression evaluation, templates, fetch behavior, WebSocket behavior, clipboard actions, or script execution.

## Source Areas

- `src/expression`: `{{ }}` templates, safety checks, and expression evaluation.
- `src/event`: action execution such as set, call, emit, fetch, WebSocket, if, script, and copy behavior.
- `src/fetch`: request configuration, base URL, response format, interceptors, loading behavior.
- `src/state`: reactive state, computed values, watchers, scoped runtime context.

## Security Boundary

vschema-ui can execute trusted schema behavior. It must not be described or treated as a sandbox for arbitrary untrusted schemas.

Script-style actions may execute JavaScript through dynamic functions. Only accept trusted schemas for that capability, or disable it at the product integration layer.

## Evaluation Notes

Not every action argument is evaluated the same way. Before changing behavior, inspect the owning action implementation and add tests for the exact argument shape being changed.

Keep recursive template evaluation generic. Product-specific request headers, auth tokens, and response normalization belong in Trix.
