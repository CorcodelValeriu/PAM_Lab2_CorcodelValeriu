import '../models/course.dart';

final mockCourses = <Course>[
  Course(
    id: 'c1',
    title: 'UI/UX Design Essentials',
    provider: 'TechInnovation University',
    thumbnail: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085?q=80&w=800',
    heroImage: 'https://images.unsplash.com/photo-1559028012-481c04fa702d?q=80&w=1600',
    rating: 4.7,
    enrolled: 3400,
    lectures: 65,
    duration: '6 Weeks',
    certificate: true,
    price: 29,
    progress: .79,
    description:
    'Un curs practic despre fundamentul designului de produs: cercetare, wireframes, prototipare, sistem de design și testare.',
    categories: ['User Interface', 'User Experience'],
    skills: ['Wireframing', 'Prototyping', 'Design systems', 'Figma'],
  ),
  Course(
    id: 'c2',
    title: 'Graphic Design Fundamentals',
    provider: 'Creative Arts Institute',
    thumbnail: 'https://images.unsplash.com/photo-1496307042754-b4aa456c4a2d?q=80&w=800',
    heroImage: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085?q=80&w=1600',
    rating: 4.7,
    enrolled: 1800,
    lectures: 52,
    duration: '5 Weeks',
    certificate: true,
    price: 25,
    progress: .35,
    description:
    'Învață compoziție, culoare, tipografie și branding cu exerciții hands-on și proiecte scurte.',
    categories: ['Graphic Design'],
    skills: ['Branding', 'Color theory', 'Layout', 'Typography'],
  ),
  Course(
    id: 'c3',
    title: 'Typography and Layout Design',
    provider: 'Visual Communication College',
    thumbnail: 'https://images.unsplash.com/photo-1524638431109-93d95c968f03?q=80&w=800',
    heroImage: 'https://images.unsplash.com/photo-1519389950473-47ba0277781c?q=80&w=1600',
    rating: 4.7,
    enrolled: 3400,
    lectures: 50,
    duration: '4 Weeks',
    certificate: true,
    price: 35,
    progress: 0.0,
    description:
    'Explorează arta și știința tipografiei și compoziției: ierarhie, aliniere, griduri și layouturi editoriale.',
    categories: ['Graphic Design'],
    skills: [
      'Typography',
      'Layout composition',
      'Branding',
      'Visual communication',
      'Editorial design'
    ],
  ),
];

final categories = <String>[
  'Graphic Design',
  'User Interface',
  'User Experience',
];

final topCourses = mockCourses + [
  Course(
    id: 'c4',
    title: 'Web Design and Development',
    provider: 'Web Development Lab',
    thumbnail: 'https://images.unsplash.com/photo-1518779578993-ec3579fee39f?q=80&w=800',
    heroImage: 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?q=80&w=1600',
    rating: 4.6,
    enrolled: 2100,
    lectures: 70,
    duration: '6 Weeks',
    certificate: true,
    price: 39,
    progress: 0,
    description: 'HTML/CSS/JS modern, accesibilitate, sisteme de design, performanță.',
    categories: ['Web'],
    skills: ['HTML', 'CSS', 'JS', 'Accessibility'],
  ),
];
