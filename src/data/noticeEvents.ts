export type TabKey = 'always' | 'season';

export interface NoticeEvent {
  id: number;
  tab: TabKey;
  title: string;
  thumbnail: string;
  contentImages: string[];
  hidden?: boolean;
}

export const ALWAYS: NoticeEvent[] = [
  {
    id: 1, tab: 'always',
    title: '고객맞춤 상시혜택 프로그램',
    thumbnail: '/이벤트/1.png',
    contentImages: ['/이벤트/1.1.png', '/이벤트/1.2-nov2026.png', '/이벤트/1.3.png'],
  },
  {
    id: 2, tab: 'always',
    title: '제증명 수수료 · 비급여 치료 금액안내',
    thumbnail: '/이벤트/2.png',
    contentImages: ['/이벤트/2.1-dec2026.png'],
  },
  {
    id: 8, tab: 'always',
    title: '울쎄라피 프라임',
    thumbnail: '/이벤트/8.png',
    contentImages: ['/이벤트/8.1.png'],
  },
];

export const SEASON: NoticeEvent[] = [
  {
    id: 3, tab: 'season',
    title: '평일 이벤트',
    thumbnail: '/이벤트/3.png',
    contentImages: ['/이벤트/3.1.png'],
    hidden: true,
  },
  {
    id: 4, tab: 'season',
    title: '시즌 이벤트',
    thumbnail: '/이벤트/4.png',
    contentImages: ['/이벤트/4.1-nov2026.png', '/이벤트/4.2.png', '/이벤트/4.3.png'],
  },
  {
    id: 7, tab: 'season',
    title: '12월 연말 케어 컬렉션',
    thumbnail: '/이벤트/dec2026-care.png',
    contentImages: ['/이벤트/dec2026-care.png'],
  },
  {
    id: 10, tab: 'season',
    title: '12월 연말 어워즈 이벤트',
    thumbnail: '/이벤트/dec2026-awards.png',
    contentImages: ['/이벤트/dec2026-awards.png'],
  },
  {
    id: 9, tab: 'season',
    title: '탄력 리프팅 · 울쎄라피 프라임 이벤트',
    thumbnail: '/이벤트/9.png',
    contentImages: ['/이벤트/9.1-ongoing.png'],
  },
];

export const ALL_EVENTS = [...ALWAYS, ...SEASON];
