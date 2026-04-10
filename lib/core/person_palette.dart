const kPersonColorArgb = <int>[
  0xFF0D9488,
  0xFFD97706,
  0xFF6366F1,
  0xFFDB2777,
  0xFF16A34A,
  0xFF2563EB,
  0xFFCA8A04,
  0xFF7C3AED,
];

int colorForPersonIndex(int index) =>
    kPersonColorArgb[index % kPersonColorArgb.length];
