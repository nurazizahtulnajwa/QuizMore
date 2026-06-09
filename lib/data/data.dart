import 'package:quizmore_app/model/model.dart';

class Data {
  static List<Category> categories = [

    // ==================== BIOLOGY ====================
    Category(
      name: 'Biology',
      image: 'assets/images/biology.png',
      quizSets: [
        QuizSet(
          name: 'Cell & Genetics',
          questions: [
            Question(
              'Which organelle is responsible for producing ATP through cellular respiration?',
              ['A) Nucleus', 'B) Ribosome', 'C) Mitochondria', 'D) Vacuole'],
              2,
            ),
            Question(
              'In DNA, which base pairs with Adenine (A)?',
              ['A) Cytosine', 'B) Guanine', 'C) Uracil', 'D) Thymine'],
              3,
            ),
            Question(
              'A trait that is expressed ONLY when two copies of the allele are present is called:',
              ['A) Dominant', 'B) Co-dominant', 'C) Recessive', 'D) Polygenic'],
              2,
            ),
            Question(
              'Which phase of mitosis do chromosomes line up along the cell\'s equator?',
              ['A) Prophase', 'B) Metaphase', 'C) Anaphase', 'D) Telophase'],
              1,
            ),
            Question(
              'A person with blood type O can donate blood to which blood types?',
              ['A) Only type O', 'B) Only type AB', 'C) All blood types (A, B, AB, O)', 'D) Type A and B only'],
              2,
            ),
          ],
        ),
        QuizSet(
          name: 'Ecosystem & Body Systems',
          questions: [
            Question(
              'Which process do plants use to produce glucose using sunlight?',
              ['A) Respiration', 'B) Transpiration', 'C) Photosynthesis', 'D) Digestion'],
              2,
            ),
            Question(
              'In a food chain, which organism is the PRIMARY PRODUCER?',
              ['A) Lion', 'B) Rabbit', 'C) Grass', 'D) Frog'],
              2,
            ),
            Question(
              'What is the function of the nephron in the kidney?',
              ['A) Produce insulin', 'B) Filter blood and produce urine', 'C) Carry oxygen', 'D) Digest proteins'],
              1,
            ),
            Question(
              'The movement of water from high concentration to low concentration through a membrane is called:',
              ['A) Active Transport', 'B) Diffusion', 'C) Osmosis', 'D) Endocytosis'],
              2,
            ),
            Question(
              'Which vitamin is produced when skin is exposed to sunlight?',
              ['A) Vitamin A', 'B) Vitamin B12', 'C) Vitamin C', 'D) Vitamin D'],
              3,
            ),
          ],
        ),
      ],
    ),

    // ==================== CHEMISTRY ====================
    Category(
      name: 'Chemistry',
      image: 'assets/images/chemistry.png',
      quizSets: [
        QuizSet(
          name: 'Atoms & Bonding',
          questions: [
            Question(
              'The number of protons in an atom is known as its:',
              ['A) Mass Number', 'B) Atomic Number', 'C) Neutron Number', 'D) Valence Number'],
              1,
            ),
            Question(
              'Which type of bond forms when electrons are SHARED between atoms?',
              ['A) Ionic Bond', 'B) Metallic Bond', 'C) Covalent Bond', 'D) Hydrogen Bond'],
              2,
            ),
            Question(
              'Elements in the same GROUP of the periodic table have the same:',
              ['A) Mass number', 'B) Number of protons', 'C) Number of electron shells', 'D) Number of valence electrons'],
              3,
            ),
            Question(
              'What is the molar mass of H₂SO₄ (Sulphuric Acid)? [H=1, S=32, O=16]',
              ['A) 49 g/mol', 'B) 80 g/mol', 'C) 98 g/mol', 'D) 64 g/mol'],
              2,
            ),
            Question(
              'When iron rusts, it undergoes which type of reaction?',
              ['A) Decomposition', 'B) Oxidation', 'C) Neutralisation', 'D) Reduction'],
              1,
            ),
          ],
        ),
        QuizSet(
          name: 'Reactions & Acids',
          questions: [
            Question(
              'A solution with pH = 3 is:',
              ['A) Strongly alkaline', 'B) Weakly alkaline', 'C) Neutral', 'D) Strongly acidic'],
              3,
            ),
            Question(
              'Which gas is produced when a metal reacts with hydrochloric acid?',
              ['A) Oxygen', 'B) Carbon Dioxide', 'C) Hydrogen', 'D) Nitrogen'],
              2,
            ),
            Question(
              'A reaction that RELEASES heat to the surroundings is called:',
              ['A) Endothermic', 'B) Exothermic', 'C) Isothermic', 'D) Photosynthetic'],
              1,
            ),
            Question(
              'Which of these is a PHYSICAL change?',
              ['A) Burning wood', 'B) Iron rusting', 'C) Ice melting', 'D) Cooking an egg'],
              2,
            ),
            Question(
              'Boyle\'s Law states that for a fixed amount of gas at constant temperature, pressure and volume are:',
              ['A) Directly proportional', 'B) Inversely proportional', 'C) Equal', 'D) Independent'],
              1,
            ),
          ],
        ),
      ],
    ),


    // ==================== MATHEMATICS ====================
    Category(
      name: 'Mathematics',
      image: 'assets/images/mathematics.png',
      quizSets: [
        QuizSet(
          name: 'Algebra & Numbers',
          questions: [
            Question(
              'Solve: 3x - 7 = 14. What is the value of x?',
              ['A) 5', 'B) 6', 'C) 7', 'D) 8'],
              2,
            ),
            Question(
              'Factorise: x² - 9',
              ['A) (x - 3)²', 'B) (x + 3)(x - 3)', 'C) (x - 9)(x + 1)', 'D) (x + 9)(x - 1)'],
              1,
            ),
            Question(
              'What is 15% of 240?',
              ['A) 24', 'B) 30', 'C) 36', 'D) 48'],
              2,
            ),
            Question(
              'The gradient (slope) of a straight line passing through (2, 3) and (6, 11) is:',
              ['A) 1', 'B) 2', 'C) 3', 'D) 4'],
              1,
            ),
            Question(
              'A car travels 180 km in 3 hours. What is its average speed?',
              ['A) 50 km/h', 'B) 60 km/h', 'C) 70 km/h', 'D) 80 km/h'],
              1,
            ),
          ],
        ),
        QuizSet(
          name: 'Geometry & Statistics',
          questions: [
            Question(
              'The area of a circle with radius 7 cm is: [use π ≈ 22/7]',
              ['A) 44 cm²', 'B) 154 cm²', 'C) 176 cm²', 'D) 308 cm²'],
              1,
            ),
            Question(
              'In a right-angled triangle, if the two shorter sides are 6 cm and 8 cm, the hypotenuse is:',
              ['A) 9 cm', 'B) 10 cm', 'C) 12 cm', 'D) 14 cm'],
              1,
            ),
            Question(
              'The mean of 5, 8, 12, 15, and 10 is:',
              ['A) 8', 'B) 10', 'C) 12', 'D) 15'],
              1,
            ),
            Question(
              'The volume of a cuboid with length 5 cm, width 4 cm, and height 3 cm is:',
              ['A) 47 cm³', 'B) 60 cm³', 'C) 48 cm³', 'D) 120 cm³'],
              1,
            ),
            Question(
              'If sin θ = 0.6 and θ is an acute angle, what is cos θ?',
              ['A) 0.4', 'B) 0.6', 'C) 0.8', 'D) 1.0'],
              2,
            ),
          ],
        ),
      ],
    ),

    // ==================== CODING ====================
    Category(
      name: 'Coding',
      image: 'assets/images/coding.png',
      quizSets: [
        QuizSet(
          name: 'Flutter & Dart',
          questions: [
            Question(
              'What programming language is Flutter written in?',
              ['A) Java', 'B) Kotlin', 'C) Dart', 'D) Swift'],
              2,
            ),
            Question(
              'Which Flutter widget is used for efficiently displaying a scrollable list?',
              ['A) Column', 'B) ListView.builder', 'C) Row', 'D) Stack'],
              1,
            ),
            Question(
              'What is the function of the pubspec.yaml file in a Flutter project?',
              ['A) Writing business logic', 'B) Managing packages/dependencies', 'C) Designing UI layouts', 'D) Debugging errors'],
              1,
            ),
            Question(
              'Which widget in Flutter is used to create a button that the user can tap?',
              ['A) Container', 'B) Text', 'C) ElevatedButton', 'D) Scaffold'],
              2,
            ),
            Question(
              'What does Navigator.push() do in Flutter?',
              ['A) Removes the current screen', 'B) Adds a new screen to the navigation stack', 'C) Refreshes the current screen', 'D) Creates a new app instance'],
              1,
            ),
          ],
        ),
        QuizSet(
          name: 'Web & Programming Basics',
          questions: [
            Question(
              'What does HTML stand for?',
              ['A) High Text Markup Language', 'B) Hyper Text Markup Language', 'C) Hyper Tabular Markup Language', 'D) Hyper Transfer Markup Language'],
              1,
            ),
            Question(
              'Which CSS property changes the background colour of an element?',
              ['A) color', 'B) fill', 'C) background-color', 'D) bgcolor'],
              2,
            ),
            Question(
              'In programming, what is a "loop" used for?',
              ['A) Storing data permanently', 'B) Repeating a block of code', 'C) Connecting to the internet', 'D) Detecting errors'],
              1,
            ),
            Question(
              'Which of these is NOT a programming language?',
              ['A) Python', 'B) Java', 'C) HTML', 'D) Actually HTML is a markup language, but among these: Bootstrap'],
              3,
            ),
            Question(
              'What does "debugging" mean in programming?',
              ['A) Writing new code', 'B) Finding and fixing errors in code', 'C) Designing the user interface', 'D) Publishing an app'],
              1,
            ),
          ],
        ),
      ],
    ),

  ];
}