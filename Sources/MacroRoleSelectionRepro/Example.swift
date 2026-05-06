/// A marker protocol used by the extension role.
public protocol MarkerProtocol {}

@attached(member, names: named(generated))
@attached(memberAttribute)
@attached(extension, conformances: MarkerProtocol)
@attached(peer)
public macro Example() =
  #externalMacro(module: "MacroRoleSelectionReproMacros", type: "ExampleMacro")
