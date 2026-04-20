import 'dart:convert';
import 'dart:typed_data';

const kPlanInlineImagePrefix = 'plan_inline_b64:';

bool isPlanInlineImage(String stored) =>
    stored.startsWith(kPlanInlineImagePrefix);

Uint8List? decodePlanInlineImageBytes(String stored) {
  if (!isPlanInlineImage(stored)) return null;
  try {
    return base64Decode(stored.substring(kPlanInlineImagePrefix.length));
  } catch (_) {
    return null;
  }
}

String encodePlanInlineImage(Uint8List bytes) =>
    '$kPlanInlineImagePrefix${base64Encode(bytes)}';
