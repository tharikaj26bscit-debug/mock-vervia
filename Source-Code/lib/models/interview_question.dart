enum QuestionCategory {
  hr('HR'),
  technical('Technical'),
  coding('Coding'),
  groupDiscussion('Group Discussion'),
  communication('Communication'),
  aptitude('Aptitude');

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
  // HR (Beginner-Friendly Common Questions)
  InterviewQuestion(
    id: 'q1',
    title: 'Tell me about yourself.',
    category: QuestionCategory.hr,
    difficulty: Difficulty.easy,
    hint: 'Use a simple Present → Past → Future structure in under 60 seconds.',
    sampleAnswer:
        'I am a final-year IT student passionate about building clean mobile apps. Recently, I developed a study planner project using Flutter and learned how to collaborate with teammates on Git. I am excited to apply these skills in an entry-level developer role and keep growing.',
    keyPoints: [
      'Keep it professional and relevant to the role',
      'Highlight one project or achievement',
      'End with why you are excited about this opportunity',
    ],
  ),
  InterviewQuestion(
    id: 'q2',
    title: 'Why do you want to work for this company?',
    category: QuestionCategory.hr,
    difficulty: Difficulty.easy,
    hint: 'Connect the company mission or product to your own strengths.',
    sampleAnswer:
        'I admire how your team simplifies complex workflows for everyday users. My background in building clean, reliable mobile experiences aligns well with your upcoming roadmap.',
    keyPoints: [
      'Reference something specific about the company',
      'Tie it directly to your skills and goals',
      'Keep the tone genuine and concise',
    ],
  ),
  InterviewQuestion(
    id: 'q13',
    title: 'What are your greatest strengths and weaknesses?',
    category: QuestionCategory.hr,
    difficulty: Difficulty.easy,
    hint: 'Pick one real strength with an example and one weakness you are actively improving.',
    sampleAnswer:
        'One of my strengths is staying organized under deadlines—breaking big projects into daily tasks helped my team deliver our capstone on time. A weakness I am working on is spending too long perfecting small details; I now set time limits to keep moving forward.',
    keyPoints: [
      'Back up your strength with a short example',
      'Choose a genuine, non-critical weakness',
      'Show the steps you take to improve it',
    ],
  ),
  InterviewQuestion(
    id: 'q14',
    title: 'Tell me about a time you resolved a conflict within your team.',
    category: QuestionCategory.hr,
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
    id: 'q15',
    title: 'Where do you see yourself in five years?',
    category: QuestionCategory.hr,
    difficulty: Difficulty.easy,
    hint: 'Show steady growth, learning, and commitment to the field.',
    sampleAnswer:
        'In five years, I hope to be a confident software engineer who has built impactful products, deepened my technical foundation, and started mentoring new graduates joining the team.',
    keyPoints: [
      'Align your goals with the role and industry',
      'Focus on skill growth and contribution',
      'Keep your answer realistic and positive',
    ],
  ),
  InterviewQuestion(
    id: 'q16',
    title: 'Do you have any questions for us?',
    category: QuestionCategory.hr,
    difficulty: Difficulty.easy,
    hint: 'Always prepare 1–2 thoughtful questions about the team or learning curve.',
    sampleAnswer:
        'Yes! What does a successful first 90 days look like for someone in this role, and how does the team usually mentor new hires?',
    keyPoints: [
      'Never say "No, I am good" — show curiosity',
      'Ask about team culture, growth, or expectations',
      'Avoid leading with salary or leave in the first round',
    ],
  ),
  // Technical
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
  // Coding
  InterviewQuestion(
    id: 'q5',
    title: 'How would you check if two strings are anagrams in O(n) time?',
    category: QuestionCategory.coding,
    difficulty: Difficulty.easy,
    hint: 'Use a frequency map or fixed-size character count array.',
    sampleAnswer:
        'First verify both strings have equal length. Then count character frequencies for the first string and decrement for the second. If every count returns to zero, the strings are anagrams in O(n) time and O(1) space for fixed alphabets.',
    keyPoints: [
      'Handle unequal lengths immediately',
      'Clarify case sensitivity and whitespace rules',
      'State time and space complexity clearly',
    ],
  ),
  InterviewQuestion(
    id: 'q6',
    title: 'Find the first non-repeating character in a string.',
    category: QuestionCategory.coding,
    difficulty: Difficulty.medium,
    hint: 'Make two passes: count occurrences, then find the first count of 1.',
    sampleAnswer:
        'Use a hash map to count the frequency of each character in one pass. In a second pass over the original string, return the first character whose count is 1, or indicate none exists.',
    keyPoints: [
      'Preserve original order with a second pass',
      'Check edge cases like empty or all-duplicate strings',
      'Discuss O(n) time complexity',
    ],
  ),
  // Group Discussion
  InterviewQuestion(
    id: 'q7',
    title: 'Will AI replace entry-level software jobs or transform them?',
    category: QuestionCategory.groupDiscussion,
    difficulty: Difficulty.medium,
    hint: 'Take a balanced stance supported by 2 clear examples.',
    sampleAnswer:
        'AI automates repetitive boilerplate and accelerates debugging, but problem framing, system trade-offs, and user empathy remain human strengths. Entry-level roles are shifting toward faster iteration and stronger review skills.',
    keyPoints: [
      'Acknowledge both perspectives respectfully',
      'Invite quieter participants into the discussion',
      'Summarize the main takeaway at the end',
    ],
  ),
  InterviewQuestion(
    id: 'q8',
    title: 'Is remote work better than working from an office for fresh graduates?',
    category: QuestionCategory.groupDiscussion,
    difficulty: Difficulty.easy,
    hint: 'Compare mentorship and collaboration against flexibility.',
    sampleAnswer:
        'In-office or hybrid models help fresh graduates build mentorship and team habits quickly, while remote work offers focus and flexibility. A structured hybrid schedule often delivers the best of both worlds.',
    keyPoints: [
      'Stay structured with clear opening and closing points',
      'Support arguments with practical workplace examples',
      'Avoid interrupting others',
    ],
  ),
  // Communication
  InterviewQuestion(
    id: 'q9',
    title: 'How do you explain a complex technical issue to a non-technical stakeholder?',
    category: QuestionCategory.communication,
    difficulty: Difficulty.easy,
    hint: 'Avoid jargon and focus on user impact and next steps.',
    sampleAnswer:
        'I summarize what happened in plain language, explain how it affects users, and outline the fix and timeline. If needed, I use a simple everyday analogy instead of deep implementation details.',
    keyPoints: [
      'Lead with the impact, not the code',
      'Use clear analogies and concise sentences',
      'Confirm understanding before closing',
    ],
  ),
  InterviewQuestion(
    id: 'q10',
    title: 'Walk me through a time you gave constructive feedback to a peer.',
    category: QuestionCategory.communication,
    difficulty: Difficulty.medium,
    hint: 'Focus on specific behavior and supportive tone.',
    sampleAnswer:
        'I spoke privately, acknowledged what was going well, and pointed to one concrete example where code reviews were delayed. We agreed on a checklist and turnaround time, which improved our sprint flow.',
    keyPoints: [
      'Give feedback privately and respectfully',
      'Be specific about behavior, not personality',
      'Offer actionable suggestions',
    ],
  ),
  // Aptitude
  InterviewQuestion(
    id: 'q11',
    title: 'A train 120m long passes a pole in 6 seconds. What is its speed in km/h?',
    category: QuestionCategory.aptitude,
    difficulty: Difficulty.easy,
    hint: 'Speed = Distance / Time, then multiply m/s by 18/5.',
    sampleAnswer:
        'Speed = 120m / 6s = 20 m/s. Converting to km/h: 20 × (18/5) = 72 km/h.',
    keyPoints: [
      'Distance equals train length when passing a pole',
      'Convert units carefully using × 18/5',
      'Double-check arithmetic quickly',
    ],
  ),
  InterviewQuestion(
    id: 'q12',
    title: 'If 4 workers complete a task in 12 days, how many days will 6 workers take?',
    category: QuestionCategory.aptitude,
    difficulty: Difficulty.easy,
    hint: 'Total work stays constant (inverse proportion).',
    sampleAnswer:
        'Total work = 4 × 12 = 48 worker-days. With 6 workers, time = 48 / 6 = 8 days.',
    keyPoints: [
      'Calculate total worker-days first',
      'Recognize inverse proportionality',
      'Verify reasonableness (more workers = fewer days)',
    ],
  ),
];
