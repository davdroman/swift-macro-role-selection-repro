# Swift Macro Role Selection Repro

This is a minimal reproduction for an attached macro role-selection issue.

`@Example` is declared with multiple attached roles:

```swift
@attached(member, names: named(generated))
@attached(memberAttribute)
@attached(extension, conformances: MarkerProtocol)
@attached(peer)
public macro Example()
```

Applying it to an enum case should be valid because the peer role applies to enum cases and the other roles are not applicable there.

SE-0389 says non-applicable roles are ignored when another role applies:

> If a macro is attached to a declaration, the macro will only be expanded for those roles that are applicable to a declaration.

Instead, the compiler rejects the use site because of the non-applicable roles:

```swift
enum Sample {
  @Example
  case value
}
```

## Reproduce

```bash
swift build
```

Expected diagnostics include:

```text
'extension' macro cannot be attached to enum case ('value')
'member' macro cannot be attached to enum case ('value')
'memberAttribute' macro cannot be attached to enum case ('value')
```
