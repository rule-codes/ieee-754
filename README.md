# ieee-754

Use this package when you need the IEEE 754 operations Swift doesn't spell out for Float and Double: reading and writing their binary32 and binary64 bytes, the standard's minimum and maximum, total order, signaling comparisons, NaN payloads, and exception flags.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ieee-754", branch: "main")`
- `.product(name: "IEEE 754", package: "ieee-754")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IEEE 754` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IEEE_754

- `Double.IEEE754` (struct)
- `Float.Exception` (enum)
- `Float.Exception.State` (struct)
- `Float.IEEE754` (struct)
- `IEEE.754` (enum)
- `IEEE.754.Arithmetic` (enum)
- `IEEE.754.Binary128` (enum)
- `IEEE.754.Binary128.SpecialValuesDocumentation` (enum)
- `IEEE.754.Binary16` (enum)
- `IEEE.754.Binary16.SpecialValues` (enum)
- `IEEE.754.Binary256` (enum)
- `IEEE.754.Binary256.SpecialValuesDocumentation` (enum)
- `IEEE.754.Binary32` (enum)
- `IEEE.754.Binary32.SpecialValues` (enum)
- `IEEE.754.Binary64` (enum)
- `IEEE.754.Binary64.SpecialValues` (enum)
- `IEEE.754.Classification` (enum)
- `IEEE.754.Classification.NumberClass` (enum)
- `IEEE.754.Classification.NumberClass.Finite` (enum)
- `IEEE.754.Classification.NumberClass.NaN` (enum)
- `IEEE.754.Comparison` (enum)
- `IEEE.754.Comparison.Predicate` (enum)
- `IEEE.754.Comparison.Predicate.EqualityMode` (enum)
- `IEEE.754.Comparison.Predicate.OrderingMode` (enum)
- `IEEE.754.Comparison.Signaling` (enum)
- `IEEE.754.Conversions` (enum)
- `IEEE.754.Exceptions` (enum)
- `IEEE.754.Exceptions.Flag` (enum)
- `IEEE.754.Exceptions.Raised` (struct)
- `IEEE.754.MinMax` (enum)
- `IEEE.754.MinMax.Operation` (enum)
- `IEEE.754.MinMax.Operation.Mode` (enum)
- `IEEE.754.NextOperations` (enum)
- `IEEE.754.NextOperations.Direction` (enum)
- `IEEE.754.NextOperations.Direction.Target` (enum)
- `IEEE.754.Payload` (enum)
- `IEEE.754.Payload.NaNType` (enum)
- `IEEE.754.Rounding` (enum)
- `IEEE.754.Rounding.Direction` (enum)
- `IEEE.754.Rounding.Direction.Sign` (enum)
- `IEEE.754.Rounding.Direction.TieBreaking` (enum)
- `IEEE.754.RoundingControl` (enum)
- `IEEE.754.RoundingControl.Error` (enum)
- `IEEE.754.RoundingControl.Mode` (enum)
- `IEEE.754.Scaling` (enum)
- `IEEE.754.SignOperations` (enum)
