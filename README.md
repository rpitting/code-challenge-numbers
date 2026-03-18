# iOS Code Challenge: Numbers & Values

<image src="screenshot.png" align="right" width="300" style="margin-left: 15px;" />

This repository contains my approach to an iOS coding challenge for a job interview.

**Notes to my solution**

- The original timeframe for the challenge was approximately one day. I invested an additional day in refining and improving parts of the code.
- I also tried alternative implementations which could have been discussed in a follow-up conversation.
- Rather than showing off elaborate Swift syntax and heavy use of e.g. extensions and generics, I adhered to the KISS principle (“Keep it simple, stupid”), specifically:
    - APIs are assumed to return valid data for the given spec, so no defensive checks are implemented for mismatched types (e.g. receiving an `Int` instead of a `UInt8`).
    - While `Item` could conform to `RawRepresentable` with `UInt8` as its `RawValue`, this would limit the ability to throw specific errors (e.g., `invalidSection`). Therefore, parsing is handled separately, making it easier to adapt (e.g. for new APIs or bit patterns), testable, and capable of producing custom parsing errors.
    - `Item`s parsed from the `NumbersAPI` are a UUID to easily match them with entries from `InputsAPI`.
    - There is no composite object combining numbers/items and inputs. This keeps static `Item`s and dynamic `Computation`s seperate, mirroring the structure of the APIs, and provides grerater flexibility for future extensions.
    - Wherever possible, I avoid introducing unnecessary view models if the underlying data objects are sufficient for display. However, the challenge included specific constraints—for example, sorting items based on both their value and an asynchronously computed result—which justified additional abstraction.
- In general, I benefit significantly from using Swift Testing, as it helps me shape, validate and change the API design throughout development.

------------------------------------------------------------------------

## Overview

The objective is to build a simple application that retrieves JSON data
from two HTTP endpoints, processes it, and displays the results in a list.

The focus of this exercise is usage of Swift APIs, not visual design.

The application should:

1.  Fetch data from two REST endpoints
2.  Parse and process the returned values
3.  Perform a computation for each entry
4.  Display the results in a list

The UI can be simple. A polished interface is **not required**.

------------------------------------------------------------------------

## API Endpoints

Two endpoints provide the necessary data.

### Numbers Endpoint

    https://company.com/numbers.json

Response example:

``` json
{
  "numbers": [4, 150, 12, 21, 136, 16, 3]
}
```

The array contains **byte values (0--255)**.

------------------------------------------------------------------------

### Inputs Endpoint

    https://company.com/inputs.json

Response example:

``` json
{
  "computation_input": [10, 25, 17, 39, 1, 76, 4123]
}
```

The array are 16bit integer values, and each value corresponds to the **number at the same index**.

------------------------------------------------------------------------

## Important Notes

-   The endpoints should be **mocked during development**.
-   Both endpoints return **all currently available values**.
-   Arrays may be **truncated by the server**.
-   If no values exist, an **empty array** will be returned.
-   Missing values may appear as **nil**.
-   Implement a mechanism to **switch between mock data and real endpoints**.

------------------------------------------------------------------------

## Number Parsing

Each number (byte) must be interpreted using bit parsing.

Structure of the byte:

    [ result_bit | item_value_bits | section_bits ]

### Section Index

The **two least significant bits** determine the section.

  Value   Section
  ------- -----------
  0       SECTION 1
  1       SECTION 2
  2       SECTION 3
  3       SECTION 4

------------------------------------------------------------------------

### Item Value

The middle bits represent the item value.

  Value   Item
  ------- --------
  0       Item 1
  1       Item 2
  2       Item 3
  3       Item 4
  4       Item 5
  5       Item 6

------------------------------------------------------------------------

### Result Bit

The **most significant bit** indicates whether a computed result should
be shown.

  Bit   Behavior
  ----- -----------------------
  0     Do not display result
  1     Display result

------------------------------------------------------------------------

# Input Value Processing

Each input value requires a simulated computation.

The real computation would normally take **a few milliseconds or longer**.
For this challenge:

For the sake of the demo, the computation just returns **the last two digits of the input number**.

Example:

    4123 -> 23
    76   -> 76
    39   -> 39

------------------------------------------------------------------------

# Display Requirements

Results should be displayed in a list grouped by section.

Example:

    -----------------------
    SECTION 1
    -----------------------
    Item 4
    -----------------------
    Item 4        result=03
    -----------------------
    Item 4        result=12
    -----------------------
    Item 5
    -----------------------
    SECTION 2
    -----------------------
    Item 2        result=01
    -----------------------

### Ordering Rules

-   Sections must appear in **section order**
-   Items should be **sorted by item value and result**

------------------------------------------------------------------------

## Technical Requirements

-   Use **Swift / SwiftUI**
-   Use **Xcode 26.x**
-   Use **modern Apple frameworks**
-   **No third‑party libraries** allowed
-   Apple Swift packages may be used

------------------------------------------------------------------------

