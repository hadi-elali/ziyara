import type { Place, RecommendedAct } from '@/domain/types';

export const maqamPrayerActIdPrefix = 'act-two-rakat-maqam-';

export const maqamPrayerInstructions = {
  de: 'Verrichte an jedem Maqam ein Gebet mit zwei Rakʿah (Gebetsabschnitten).',
  en: 'Offer a prayer of two rakʿahs at each maqam.',
  ar: 'صلِّ ركعتين عند كل مقام.',
};

const placesWithMaqams = new Set(['place-masjid-kufa', 'place-masjid-sahlah']);

function twoRakatPrayerAct(
  id: string,
  recommendedAtPlaceId: string,
  priority = 1,
): RecommendedAct {
  return {
    id,
    title: 'Gebet mit zwei Rakʿah verrichten',
    type: 'prayer',
    shortInstruction: id.startsWith(maqamPrayerActIdPrefix)
      ? maqamPrayerInstructions.de
      : 'Verrichte an diesem Schrein ein Gebet mit zwei Rakʿah.',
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
  twoRakatPrayerAct('act-two-rakat-imam-ali', 'place-imam-ali', 2),
  twoRakatPrayerAct('act-two-rakat-kumayl-ibn-ziyad', 'place-kumayl-ibn-ziyad'),
  twoRakatPrayerAct('act-two-rakat-kadhimayn', 'place-kadhimayn'),
  twoRakatPrayerAct('act-two-rakat-sayyid-muhammad', 'place-sayyid-muhammad'),
  twoRakatPrayerAct('act-two-rakat-askari', 'place-askari'),
];

export function getRecommendedActsForPlace(place: Pick<Place, 'id' | 'category'>) {
  const acts = recommendedActs.filter((act) => act.recommendedAtPlaceId === place.id);
  const isMaqamVisit = place.category === 'maqam' || placesWithMaqams.has(place.id);

  if ((isMaqamVisit || place.category === 'shrine') && !acts.some((act) => act.type === 'prayer')) {
    const idPrefix = isMaqamVisit ? maqamPrayerActIdPrefix : 'act-two-rakat-';
    acts.push(twoRakatPrayerAct(`${idPrefix}${place.id}`, place.id));
  }

  return acts.sort((a, b) => a.priority - b.priority);
}
