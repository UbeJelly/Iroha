# Iroha

A simple Uesugi cipher using a 7x7 grid of 48 characters from Iroha syllabary.

!["output_preview.png"](.github/img/output_preview.png)

## Usage

You can copy the `Iroha.gd` script to your project, instance it, and use its functions.

- `check_input(e: InputEvent) -> void` - checks for inputs of numpad numbers from 0 to 9, and the Enter key. It mainly sorts the valid numbers and prints necessary data on terminal.

- `list_valid_numbers(numbers: PackedStringArray) -> String` - just as its name suggests, it lists all valid numbers from submitted user input. It returns then returns the numbers with even spacing in-between them.

- `list_the_syllables(numbers: PackedStringArray) -> String` - as its name states, it lists all syllables from converting the inputted numbers. Then, it returns the syllables with even spacing in-between them.

- `make_uesugi_cipher(numbers: PackedStringArray) -> String` - it encodes the inputted numbers as Uesugi cipher with the use of 48 Iroha characters. It returns an entire cipher without any spaces in it.