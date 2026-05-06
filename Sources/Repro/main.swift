import MacroRoleSelectionRepro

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

globalFunction()
print(globalValue)
print(Container().property)
Container().method()
print(Sample.value)
