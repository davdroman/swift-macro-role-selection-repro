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

Applying it to declarations where only the peer role is applicable should be valid because the peer role can produce declarations alongside them and the other roles are not applicable there.

SE-0389 says non-applicable roles are ignored when another role applies:

> If a macro is attached to a declaration, the macro will only be expanded for those roles that are applicable to a declaration.

Instead, the compiler rejects these use sites because of the non-applicable roles:

```swift
@Example
func globalFunction() {}

@Example
let globalValue = 1

struct Container {
  @Example
  let property = 2

  @Example
  func method() {}
}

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
'extension' macro cannot be attached to global function ('globalFunction')
'memberAttribute' macro cannot be attached to global function ('globalFunction')
'member' macro cannot be attached to global function ('globalFunction')

'extension' macro cannot be attached to let ('globalValue')
'memberAttribute' macro cannot be attached to let ('globalValue')
'member' macro cannot be attached to let ('globalValue')

'extension' macro cannot be attached to property ('property')
'memberAttribute' macro cannot be attached to property ('property')
'member' macro cannot be attached to property ('property')

'extension' macro cannot be attached to instance method ('method')
'memberAttribute' macro cannot be attached to instance method ('method')
'member' macro cannot be attached to instance method ('method')

'extension' macro cannot be attached to enum case ('value')
'memberAttribute' macro cannot be attached to enum case ('value')
'member' macro cannot be attached to enum case ('value')
```
