import type { Place, RecommendedAct } from '@/domain/types';

function twoRakatPrayerAct(
  id: string,
  recommendedAtPlaceId: string,
  priority = 1,
): RecommendedAct {
  return {
    id,
    title: 'Gebet mit zwei Rakʿah verrichten',
    type: 'prayer',
    shortInstruction:
      'Verrichte an diesem Schrein ein Gebet mit zwei Rakʿah als empfohlene Handlung.',
    recommendedAtPlaceId,
    priority,
    sourceReferences: ['editorial-review-required'],
    verificationStatus: 'needs_review',
  };
}

export const recommendedActs: RecommendedAct[] = [
  twoRakatPrayerAct('act-two-rakat-imam-hussain', 'place-imam-hussain'),
  twoRakatPrayerAct('act-two-rakat-abul-fadhl-abbas', 'place-abul-fadhl-abbas'),
  twoRakatPrayerAct('act-two-rakat-hur', 'place-hur'),
  {
    id: 'act-ziyarah-imam-ali',
    title: 'Ziyarat Ameenallah über duas.org prüfen',
    type: 'ziyarah',
    shortInstruction: 'Quelle: duas.org. Volltext erst nach Rechte- und Inhaltsprüfung offline ergänzen.',
    contentId: 'ziyarah-imam-ali-placeholder',
    recommendedAtPlaceId: 'place-imam-ali',
    priority: 1,
    sourceReferences: ['duas-ziyarat-ameenallah'],
    verificationStatus: 'needs_review',
  },
  twoRakatPrayerAct('act-two-rakat-imam-ali', 'place-imam-ali', 2),
  twoRakatPrayerAct('act-two-rakat-kumayl-ibn-ziyad', 'place-kumayl-ibn-ziyad'),
  twoRakatPrayerAct('act-two-rakat-kadhimayn', 'place-kadhimayn'),
  twoRakatPrayerAct('act-two-rakat-sayyid-muhammad', 'place-sayyid-muhammad'),
  twoRakatPrayerAct('act-two-rakat-askari', 'place-askari'),
];

export function getRecommendedActsForPlace(place: Pick<Place, 'id' | 'category'>) {
  const acts = recommendedActs.filter((act) => act.recommendedAtPlaceId === place.id);

  if (place.category === 'shrine' && !acts.some((act) => act.type === 'prayer')) {
    acts.push(twoRakatPrayerAct(`act-two-rakat-${place.id}`, place.id));
  }

  return acts.sort((a, b) => a.priority - b.priority);
}
