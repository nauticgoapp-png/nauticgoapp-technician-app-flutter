import 'package:flutter/services.dart';

/// A [TextInputFormatter] that formats a date string as MM/YY.
/// It automatically inserts the '/' separator after the second digit.
///
/// Handles edge cases to prevent "Range start is out of text of length" assertion.
class ValidityDateFormatter extends TextInputFormatter {
  final String separator;

  /// Creates a [ValidityDateFormatter] with a custom [separator].
  /// Defaults to '/'.
  ValidityDateFormatter({this.separator = '/'});

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    String newText = newValue.text;
    String oldText = oldValue.text;

    // --- Step 1: Handle Deletion (Backspace/Cut) ---
    // If the new text is shorter than the old one, it means characters were deleted.
    // In this case, we typically want to allow the deletion and not re-format immediately
    // unless the structure is explicitly broken and needs fixing.
    // The default behavior of newValue often handles cursor position correctly here.
    if (newText.length < oldText.length) {
      // If the old text was "10/" and new text is "10", or "10/2" and new is "10/"
      // we need to be careful with selection.
      // Simply returning newValue here is often the safest bet for deletions,
      // as Flutter's internal logic usually handles the cursor correctly.
      return newValue;
    }

    // --- Step 2: Extract only digits from the new input ---
    String digitsOnly = newText.replaceAll(RegExp(r'\D'), ''); // Remove all non-digits

    String formattedText = '';
    int selectionOffset = newValue.selection.end; // Default cursor position

    if (digitsOnly.length > 0) {
      if (digitsOnly.length <= 2) {
        // Month part (MM)
        formattedText = digitsOnly;
        // If 2 digits typed, and separator is not already there, add it
        if (digitsOnly.length == 2 && !newText.contains(separator)) {
          formattedText += separator;
          // If cursor was at the end of 2 digits, move it past the separator
          if (selectionOffset == 2) {
            selectionOffset = 3;
          }
        }
      } else {
        // Month and Year part (MM/YY)
        String month = digitsOnly.substring(0, 2);
        String year = digitsOnly.substring(2);

        // Limit year to 2 digits
        if (year.length > 2) {
          year = year.substring(0, 2);
        }

        formattedText = '$month$separator$year';

        // Adjust selection offset for newly added separator if applicable
        if (oldText.length < 3 && formattedText.length >= 3 && newText.length >= 2 && newText[2] != separator) {
          // This case handles typing the 3rd character which should trigger the slash.
          // If the cursor was at index 2 (after month), it should now be at index 3 (after slash).
          if (newValue.selection.end == 2) {
            selectionOffset = 3;
          } else if (newValue.selection.end > 2) {
            // If cursor was already past index 2, ensure it stays correctly
            selectionOffset = newValue.selection.end + 1; // account for new slash
            if (selectionOffset > formattedText.length) {
              selectionOffset = formattedText.length;
            }
          }
        }
      }
    }

    // --- Step 3: Enforce max length of 5 characters (MM/YY) ---
    if (formattedText.length > 5) {
      formattedText = formattedText.substring(0, 5);
    }

    // --- Step 4: Ensure cursor position is valid ---
    // The selectionOffset must not exceed the length of the new formatted text.
    selectionOffset = selectionOffset.clamp(0, formattedText.length);


    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: selectionOffset),
    );
  }
}