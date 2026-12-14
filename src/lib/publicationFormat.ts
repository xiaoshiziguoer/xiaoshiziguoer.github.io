import { Publication } from '@/types/publication';

// Builds the line under the authors, for example:
//   "Journal of X, 2026 · in press"   |   "2026 · Under review at Y"   |   "2027+"
export function formatVenueLine(pub: Publication): string {
  const venue = pub.journal || pub.conference;
  const year = pub.yearLabel || String(pub.year);
  const main = [venue, year].filter(Boolean).join(', ');
  return [main, pub.note].filter(Boolean).join(' · ');
}
