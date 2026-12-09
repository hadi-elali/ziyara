import type { CityBiography } from '@/domain/types';

export const cityBiographies: readonly CityBiography[] = [
  {
    slug: 'imam-ali',
    city: 'Najaf',
    name: { de: 'Imam Ali (a.)', en: 'Imam Ali (a.)', ar: 'الإمام علي (ع)' },
    cover: require('@/assets/biography-covers/Imam_Ali_Biografie_.jpg'),
    pdf: require('../../pdfs/Imam_Ali_Biografie_.pdf'),
    verificationStatus: 'needs_review',
  },
  {
    slug: 'imam-hussain',
    city: 'Karbala',
    name: { de: 'Imam Hussain (a.)', en: 'Imam Hussain (a.)', ar: 'الإمام الحسين (ع)' },
    cover: require('@/assets/biography-covers/Imam_Husain_Biografie.jpg'),
    pdf: require('../../pdfs/Imam_Husain_Biografie.pdf'),
    verificationStatus: 'needs_review',
  },
  {
    slug: 'imam-musa-al-kadhim',
    city: 'Kadhimayn',
    name: { de: 'Imam Musa al-Kadhim (a.)', en: 'Imam Musa al-Kadhim (a.)', ar: 'الإمام موسى الكاظم (ع)' },
    cover: require('@/assets/biography-covers/Imam_Musa_al_Kadhim_Biografie.jpg'),
    pdf: require('../../pdfs/Imam_Musa_al_Kadhim_Biografie.pdf'),
    verificationStatus: 'needs_review',
  },
  {
    slug: 'imam-muhammad-al-jawad',
    city: 'Kadhimayn',
    name: { de: 'Imam Muhammad al-Jawad (a.)', en: 'Imam Muhammad al-Jawad (a.)', ar: 'الإمام محمد الجواد (ع)' },
    cover: require('@/assets/biography-covers/Imam_Muhammad_al_Jawad_Biografie.jpg'),
    pdf: require('../../pdfs/Imam_Muhammad_al_Jawad_Biografie.pdf'),
    verificationStatus: 'needs_review',
  },
  {
    slug: 'imam-ali-al-hadi',
    city: 'Samarra',
    name: { de: 'Imam Ali al-Hadi (a.)', en: 'Imam Ali al-Hadi (a.)', ar: 'الإمام علي الهادي (ع)' },
    cover: require('@/assets/biography-covers/Imam_Ali_al_Hadi_Biografie.jpg'),
    pdf: require('../../pdfs/Imam_Ali_al_Hadi_Biografie.pdf'),
    verificationStatus: 'needs_review',
  },
  {
    slug: 'imam-hasan-al-askari',
    city: 'Samarra',
    name: { de: 'Imam Hasan al-Askari (a.)', en: 'Imam Hasan al-Askari (a.)', ar: 'الإمام الحسن العسكري (ع)' },
    cover: require('@/assets/biography-covers/Imam_Hasan_al_Askari_Biografie.jpg'),
    pdf: require('../../pdfs/Imam_Hasan_al_Askari_Biografie.pdf'),
    verificationStatus: 'needs_review',
  },
];
