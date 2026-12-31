enum QuestionCategory {
  behavioral('Behavioral'),
  technical('Technical'),
  systemDesign('System Design'),
  hr('HR & Culture');

  const QuestionCategory(this.label);
  final String label;
}

enum Difficulty {
  easy('Easy'),
  medium('Medium'),
  hard('Hard');

  const Difficulty(this.label);
  final String label;
}

class InterviewQuestion {
  const InterviewQuestion({
    required this.id,
    required this.title,
    required this.category,
    required this.difficulty,
    required this.hint,
    required this.sampleAnswer,
    required this.keyPoints,
  });

  final String id;
  final String title;
  final QuestionCategory category;
  final Difficulty difficulty;
  final String hint;
  final String sampleAnswer;
  final List<String> keyPoints;
}

const List<InterviewQuestion> sampleQuestions = [
  InterviewQuestion(
    id: 'q1',
    title: 'Tell me about a time you resolved a conflict within your team.',
    category: QuestionCategory.behavioral,
    difficulty: Difficulty.medium,
    hint: 'Use the STAR method: Situation, Task, Action, and Result.',
    sampleAnswer:
        'During a product launch, two teammates disagreed on the API schema. I facilitated a short alignment meeting focused on user needs, documented the trade-offs, and guided us to a hybrid approach. We shipped on time and cut integration bugs by 30%.',
    keyPoints: [
      'Stay neutral and focus on the problem',
      'Highlight active listening and collaboration',
      'End with a measurable positive outcome',
    ],
  ),
  InterviewQuestion(
    id: 'q2',
    title: 'Describe a project you are most proud of and your exact role.',
    category: QuestionCategory.behavioral,
    difficulty: Difficulty.easy,
    hint: 'Distinguish between what the team built and what you personally owned.',
    sampleAnswer:
        'I led the redesign of our onboarding flow, owning user interviews, prototyping, and rollout metrics. By simplifying five steps into two, activation improved by 22% within the first month.',
    keyPoints: [
      'Clearly state your individual contribution',
      'Mention one challenge you overcame',
      'Quantify the impact if possible',
    ],
  ),
  InterviewQuestion(
    id: 'q3',
    title: 'What is the difference between synchronous and asynchronous execution?',
    category: QuestionCategory.technical,
    difficulty: Difficulty.easy,
    hint: 'Compare blocking vs. non-blocking behavior with a practical example.',
    sampleAnswer:
        'Synchronous code executes tasks sequentially and waits for each to finish before continuing. Asynchronous code allows long-running operations like network calls to run without blocking the main thread, improving responsiveness.',
    keyPoints: [
      'Explain blocking vs. non-blocking',
      'Mention UI responsiveness or server throughput',
      'Give a concrete example (e.g., async/await)',
    ],
  ),
  InterviewQuestion(
    id: 'q4',
    title: 'How do you optimize a slow database query in production?',
    category: QuestionCategory.technical,
    difficulty: Difficulty.medium,
    hint: 'Start by measuring before adding indexes or caching.',
    sampleAnswer:
        'I first inspect the execution plan to find full table scans or expensive joins. Then I check indexing on filter and sort columns, eliminate unnecessary selected columns, and introduce pagination or caching where appropriate.',
    keyPoints: [
      'Use EXPLAIN / query plan analysis',
      'Check composite indexes and cardinality',
      'Consider pagination or read-through caching',
    ],
  ),
  InterviewQuestion(
    id: 'q5',
    title: 'Design a URL shortener service like Bitly.',
    category: QuestionCategory.systemDesign,
    difficulty: Difficulty.medium,
    hint: 'Cover read/write ratio, key generation, storage, and caching.',
    sampleAnswer:
        'Since redirects are heavily read-biased, I would use a base62-encoded unique ID generator for short codes, store mappings in a scalable key-value or SQL store, cache hot URLs in Redis, and serve 301/302 redirects behind a load balancer.',
    keyPoints: [
      'Clarify scale and read/write ratio',
      'Address collision handling and expiration',
      'Add caching and analytics asynchronously',
    ],
  ),
  InterviewQuestion(
    id: 'q6',
    title: 'How would you design a real-time notification system?',
    category: QuestionCategory.systemDesign,
    difficulty: Difficulty.hard,
    hint: 'Think about fan-out, retries, user preferences, and channels.',
    sampleAnswer:
        'Use an event producer feeding a message queue, with dedicated workers for push, email, and in-app channels. Respect user preferences, apply exponential backoff on failures, and deduplicate events with idempotency keys.',
    keyPoints: [
      'Decouple ingestion with a message queue',
      'Support multiple delivery channels',
      'Ensure reliability with retries and rate limits',
    ],
  ),
  InterviewQuestion(
    id: 'q7',
    title: 'Why do you want to work for this company?',
    category: QuestionCategory.hr,
    difficulty: Difficulty.easy,
    hint: 'Connect the company mission or product to your own strengths.',
    sampleAnswer:
        'I admire how your team simplifies complex workflows for everyday users. My background in building clean, reliable mobile experiences aligns well with your upcoming roadmap, and I want to contribute to products with real impact.',
    keyPoints: [
      'Reference something specific about the company',
      'Tie it directly to your skills and goals',
      'Keep the tone genuine and concise',
    ],
  ),
  InterviewQuestion(
    id: 'q8',
    title: 'Where do you see yourself growing over the next two years?',
    category: QuestionCategory.hr,
    difficulty: Difficulty.easy,
    hint: 'Show ambition while staying aligned with the role.',
    sampleAnswer:
        'In the next two years, I want to deepen my technical ownership, mentor newer teammates, and lead end-to-end features that deliver measurable customer value.',
    keyPoints: [
      'Align growth with the role you are interviewing for',
      'Balance skill mastery and team impact',
      'Stay realistic and focused',
    ],
  ),
];
