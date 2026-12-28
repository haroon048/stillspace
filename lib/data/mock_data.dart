// Mock content for StillSpace (same copy as the React reference version).
// In the Firebase phase this data can move to Firestore; the UI only
// depends on the model classes, so screens will not need to change.
import '../model/story.dart';
import '../model/sound_item.dart';
import '../model/exercise.dart';
import '../model/escape_scene.dart';
import '../model/sleep_story.dart';
import '../model/mood_suggestion.dart';
import '../model/info_item.dart';
import '../model/reflection.dart';

class MockData {
  MockData._();

  static const List<String> storyCategories = [
    "All",
    "Nature",
    "Calm Mind",
    "Gratitude",
    "Life Lessons",
    "Evening",
  ];

  static const List<Story> stories = [
    Story(
      id: "the-lake-at-dawn",
      title: "The Lake at Dawn",
      category: "Nature",
      excerpt:
          "Before the world wakes, the water holds the sky. A slow walk to the edge of stillness.",
      minutes: 4,
      image: "assets/images/lake-dock.jpg",
      featured: true,
      author: "StillSpace Studio",
      body: [
        "The path to the lake was still blue with early light when Mara reached the wooden dock. Her shoes made almost no sound on the boards, and for the first time in weeks, neither did her thoughts. The water was so still that the mountains seemed to be resting inside it, doubled and softened, as if the world had decided to keep a quieter copy of itself.",
        "She sat at the edge and let her feet hang above the surface. A thin mist moved across the lake the way breath moves across a mirror — slowly, and only just visible. Somewhere behind her, a bird tested a single note, then thought better of it. The silence that followed was not empty. It was full of everything that had not yet begun.",
        "Mara had come here carrying a list: messages unanswered, decisions unmade, a version of herself she kept failing to become. But the lake was not interested in her list. It simply reflected what was above it, without judging the clouds for passing. She watched a ripple widen from a rising fish and understood, without needing words, that movement and stillness could live in the same place.",
        "When the sun finally touched the far shore, the water turned the colour of warm honey. Mara stood, stretched, and walked back up the path. Nothing in her life had been solved. And yet everything felt slightly more possible — the way a room feels after a window has been opened.",
        "That is what dawn does, if you let it. It does not fix the day ahead. It simply reminds you that you are allowed to begin it slowly.",
      ],
    ),
    Story(
      id: "a-garden-keeps-its-own-time",
      title: "A Garden Keeps Its Own Time",
      category: "Life Lessons",
      excerpt:
          "Nothing in a garden hurries, and yet everything is accomplished. Notes from a patient gardener.",
      minutes: 5,
      image: "assets/images/flowers.jpg",
      featured: false,
      author: "StillSpace Studio",
      body: [
        "Old Tomas had tended the same small garden for forty years, and visitors always asked him the same question: how did everything grow so well? He would smile, wipe his hands on his trousers, and say, \"I stopped arguing with the seasons.\"",
        "In spring he planted and waited. In summer he watered and waited. In autumn he gathered what the year had decided to give, and in winter he let the beds sleep under their blanket of leaves, trusting that rest was also a kind of work. The garden never once rewarded his impatience. It only ever rewarded his attention.",
        "One year a young neighbour planted tomatoes and checked them every hour, pulling gently at the stems as if encouragement could be applied by hand. Tomas watched from the fence. \"You cannot pull a plant taller,\" he said kindly. \"You can only make the soil good, and then believe in the dark.\"",
        "We live surrounded by things that respond instantly — messages, numbers, notifications — and it is easy to forget that the most important growth still happens the old way: quietly, underground, on a schedule we do not control. Healing does this. Learning does this. Becoming yourself does this.",
        "So tend your soil. Water what matters. And when nothing seems to be happening, remember the garden in winter, doing its deepest work where no one can see.",
      ],
    ),
    Story(
      id: "the-art-of-doing-nothing",
      title: "The Art of Doing Nothing",
      category: "Calm Mind",
      excerpt:
          "Idleness is not the enemy of a good life. Sometimes it is the doorway back to one.",
      minutes: 4,
      image: "assets/images/meadow.jpg",
      featured: false,
      author: "StillSpace Studio",
      body: [
        "There is a particular guilt that arrives the moment we sit down without a reason. The phone is in another room, the tea is warm, the afternoon is open — and still a small voice asks, \"Shouldn't you be doing something?\"",
        "But watch a cat in a patch of sunlight. Watch clouds cross a field, or grass bend and recover in the wind. Nature is full of beings that rest without apology, and their rest is not wasted time. It is how they gather the strength to be alive.",
        "Doing nothing, done properly, is a practice. It means letting your eyes rest on something far away. It means tasting the tea instead of drinking it between tasks. It means allowing a thought to arrive and leave without chasing it, the way you would watch a train pass from a platform bench.",
        "The mind, like a field, cannot grow the same crop forever. It needs fallow seasons — empty, unproductive, quietly restoring. Many of our best ideas do not come when we push. They come in the shower, on a walk, in the minute after we finally stop.",
        "So today, schedule a small nothing. Ten minutes with no input and no output. Guard it the way you would guard an important meeting, because it is one — with yourself.",
      ],
    ),
    Story(
      id: "letters-from-the-forest",
      title: "Letters from the Forest",
      category: "Nature",
      excerpt:
          "The trees have been writing to us for centuries, in shade, in scent, in slow green patience.",
      minutes: 5,
      image: "assets/images/forest-path.jpg",
      featured: false,
      author: "StillSpace Studio",
      body: [
        "Walk into a forest on a warm afternoon and the first thing you notice is the temperature of the air — cooler, softer, smelling of earth and resin. The second thing is the sound, or rather the shape of the sound: birds far away, leaves close by, and underneath it all a hush that feels almost deliberate.",
        "Scientists can measure what the forest does to us. Breathing slows. Shoulders drop. The frantic scanning of the eyes relaxes into a gentler kind of looking. But long before there were measurements, there were people who simply knew that an hour among trees returned them to themselves.",
        "A forest is also a lesson in cooperation. Beneath the path, roots exchange sugar and signals through networks of fungi, older trees feeding younger ones in the shade. Nothing here survives by being the loudest. Everything survives by being connected.",
        "You do not need a wilderness to receive this letter. A single tree on your street is enough. Stand under it. Look up through the branches at the moving light. Notice that the tree is not performing for you, and yet it gives you shade anyway.",
        "Perhaps that is the forest's whole message: grow slowly, share quietly, and let your presence be a cooler, calmer place for others to stand.",
      ],
    ),
    Story(
      id: "thank-you-for-small-things",
      title: "Thank You for Small Things",
      category: "Gratitude",
      excerpt:
          "Gratitude does not need a grand occasion. It lives in warm cups, kind strangers, and ordinary light.",
      minutes: 3,
      image: "assets/images/book-coffee.jpg",
      featured: false,
      author: "StillSpace Studio",
      body: [
        "It is easy to be grateful on the big days — the promotion, the reunion, the good news. The harder and more life-changing practice is gratitude for the small, unremarkable mercies that carry an ordinary Tuesday.",
        "The first sip of a warm drink. A stranger holding a door. Sunlight arriving through a window at exactly the angle that makes dust look like gold. A song you loved at seventeen finding you again in a café. These are not small things, really. They are the texture of a life, and noticing them changes the weave.",
        "Gratitude is not pretending everything is fine. Some days are genuinely hard, and thanks should never be used to silence grief. It is simply the decision to also see what is holding you up — the friend who texted, the body that carried you, the roof, the rain that stopped.",
        "Try it tonight: name three small things, out loud or on paper, before sleep. Not achievements. Mercies. Watch how the day, reviewed this way, becomes a different day than the one you thought you had lived.",
      ],
    ),
    Story(
      id: "when-the-rain-came",
      title: "When the Rain Came",
      category: "Evening",
      excerpt:
          "A rainy window, a warm room, and permission to stay in and be still.",
      minutes: 4,
      image: "assets/images/rain-window.jpg",
      featured: false,
      author: "StillSpace Studio",
      body: [
        "The rain began just after six, first as a whisper on the leaves, then as a steady drumming on the roof. Plans dissolved the way sugar dissolves in tea — completely, and without resistance. The evening, which had been full of errands, became suddenly and gloriously empty.",
        "There is a special kind of peace that only rain can give: the peace of being excused. The world outside is wet and grey and in no hurry, so you do not have to be either. You make soup. You find the blanket. You watch droplets race each other down the glass and root, silently, for the slower one.",
        "Rain also tells the truth about feelings. It does not ask the sky to cheer up. It falls, it passes, it leaves everything washed and smelling of earth. Perhaps our own grey days deserve the same respect — not fixing, just weather, moving through.",
        "By ten, the drumming had softened to an occasional tap. The street outside shone like a river of lights. And inside, wrapped in warmth, it was possible to believe that staying in and doing very little was not a wasted evening at all, but a kept one.",
      ],
    ),
    Story(
      id: "the-quiet-power-of-mornings",
      title: "The Quiet Power of Mornings",
      category: "Calm Mind",
      excerpt:
          "The first hour of the day sets the weather for the rest. Here is how to make it gentle.",
      minutes: 4,
      image: "assets/images/sunrise-hills.jpg",
      featured: false,
      author: "StillSpace Studio",
      body: [
        "Before the notifications, before the news, before anyone needs anything from you — there is a small, unclaimed country called early morning. It belongs to whoever wakes up and refuses to hand it over immediately.",
        "You do not need a perfect routine. You need a gentle one. Light before screens. Water before coffee. A few slow breaths by a window while the sky decides what colour to be. These are tiny acts, but they send a message to your nervous system: we are not in danger; we can begin softly.",
        "The people who guard their mornings are not more disciplined than the rest of us. They have simply learned that the day is easier to carry when you pick it up slowly, the way you would lift something fragile and valuable.",
        "Tomorrow, try giving yourself twenty unhurried minutes. Stretch. Step outside and feel the actual temperature of the day. Write one line about how you want to feel, not what you need to do. Then let the world in — on your terms, at your pace.",
      ],
    ),
    Story(
      id: "what-the-ocean-teaches",
      title: "What the Ocean Teaches",
      category: "Nature",
      excerpt:
          "Waves arrive, waves withdraw. The shore does not chase them. A meditation on letting go.",
      minutes: 5,
      image: "assets/images/ocean-wave.jpg",
      featured: false,
      author: "StillSpace Studio",
      body: [
        "Stand at the edge of the ocean long enough and your breathing will change. It begins to follow the water: in as the wave gathers, out as it sighs back into itself. The body remembers rhythms older than language.",
        "The ocean is honest about impermanence. Every wave is unique and every wave ends, and yet the sea is never diminished. It teaches what our minds resist: that letting go is not losing. The water that leaves the shore is not gone. It is simply elsewhere, becoming the next wave.",
        "We hold on to so much — old conversations, old versions of ourselves, outcomes we cannot control. Watching the tide, it becomes possible to imagine setting some of it down. Not throwing it away in anger, just opening the hand and letting the water decide.",
        "And notice: the shore does not chase the waves. It stays, it receives, it is shaped slowly by everything that touches it, and it remains itself. There is a way of living like that — present, ungrasping, changed by life without being carried away by it.",
        "Next time your mind is loud, find water if you can — a river, a lake, even rain on a window — and borrow its rhythm for a while. In, and out. Arrive, and release.",
      ],
    ),
    Story(
      id: "an-evening-without-screens",
      title: "An Evening Without Screens",
      category: "Life Lessons",
      excerpt:
          "One family, one power cut, and the rediscovery of lamplight, stories, and each other.",
      minutes: 5,
      image: "assets/images/cabin-lake.jpg",
      featured: false,
      author: "StillSpace Studio",
      body: [
        "The power went out at half past seven, right in the middle of three separate screens. For a moment the house was full of small complaints. Then someone lit a candle, and the room changed its mind about what kind of evening it was going to be.",
        "Without the blue glow, faces looked softer. Conversation, which usually competed with a dozen feeds, found its way back to stories — the grandfather's first job, the summer the lake froze in May, the dog who once stole an entire roast chicken and was forgiven by morning.",
        "The children, after initial disbelief, built a fort and declared it a country. The adults drank tea that went cold because nobody was in a hurry to finish it. Time, which usually leaked away in scrolling, pooled gently in the room and stayed.",
        "When the lights flickered back on, nobody cheered. Someone said, \"Five more minutes,\" and they sat in the candlelight a little longer, reluctant to return to a brightness that asked so much of their attention.",
        "You do not need a power cut to have an evening like that. You only need a decision, a candle, and the courage to be briefly unreachable. The world will wait. It always does.",
      ],
    ),
    Story(
      id: "the-mountain-does-not-hurry",
      title: "The Mountain Does Not Hurry",
      category: "Evening",
      excerpt:
          "On patience, perspective, and the long view from a high, quiet place.",
      minutes: 4,
      image: "assets/images/mountains.jpg",
      featured: false,
      author: "StillSpace Studio",
      body: [
        "From the valley, the mountain looks like an obstacle. From halfway up, it looks like a teacher. From the top, on a clear evening with the light going amber, it looks like what it always was: a reminder of scale.",
        "The mountain has watched seasons argue and settle, rivers change their minds, forests burn and return. It is in no hurry because it knows that most things, given time, resolve themselves. Our urgencies feel smaller up here — not unimportant, just properly sized.",
        "Patience is often mistaken for passivity, but the mountain is not passive. It is simply working at the speed of stone. Some of the changes we want in our lives are like that: real, underway, and invisible to anyone checking every five minutes.",
        "So when you feel behind, borrow the mountain's perspective. You are not late. You are in a season. The view is coming, and the climbing — slow, ordinary, one step at a time — is not the price of the journey. It is the journey.",
      ],
    ),
  ];

  static const List<SoundItem> sounds = [
    SoundItem(
      id: "rain",
      name: "Gentle Rain",
      description: "Soft rainfall on leaves and rooftops",
      image: "assets/images/rain-window.jpg",
      audioAsset: "assets/audio/rain.wav",
    ),
    SoundItem(
      id: "ocean",
      name: "Ocean Waves",
      description: "Slow waves arriving and withdrawing",
      image: "assets/images/ocean-wave.jpg",
      audioAsset: "assets/audio/ocean.wav",
    ),
    SoundItem(
      id: "forest",
      name: "Forest Morning",
      description: "Birdsong and leaves in early light",
      image: "assets/images/forest.jpg",
      audioAsset: "assets/audio/forest.wav",
    ),
    SoundItem(
      id: "wind",
      name: "Meadow Wind",
      description: "A light breeze moving through grass",
      image: "assets/images/field.jpg",
      audioAsset: "assets/audio/wind.wav",
    ),
    SoundItem(
      id: "fireplace",
      name: "Cabin Fireplace",
      description: "Warm crackling beside a lake cabin",
      image: "assets/images/cabin-lake.jpg",
      audioAsset: "assets/audio/fireplace.wav",
    ),
    SoundItem(
      id: "night",
      name: "Night Sky",
      description: "Crickets and deep evening stillness",
      image: "assets/images/night-stars.jpg",
      audioAsset: "assets/audio/night.wav",
    ),
  ];

  static const List<Exercise> exercises = [
    Exercise(
      id: "calm-breathing",
      title: "Calm Breathing",
      kind: "Breathing",
      minutes: 5,
      description:
          "A gentle 4-4-6 rhythm that lengthens the exhale and tells your body it is safe to soften.",
      image: "assets/images/yoga-sunset.jpg",
      patternId: "calm",
      steps: [
        "Sit comfortably and let your shoulders drop.",
        "Breathe in slowly through your nose for 4 counts.",
        "Hold softly for 4 counts — no strain.",
        "Exhale through your mouth for 6 counts, like fogging a mirror.",
        "Repeat, letting each exhale be a little more complete.",
      ],
    ),
    Exercise(
      id: "box-breathing",
      title: "Box Breathing",
      kind: "Breathing",
      minutes: 4,
      description:
          "The steady 4-4-4-4 pattern used to find focus and composure under pressure.",
      image: "assets/images/lake-dock.jpg",
      patternId: "box",
      steps: [
        "Picture a square. You will breathe around its four sides.",
        "Inhale for 4 counts.",
        "Hold for 4 counts.",
        "Exhale for 4 counts.",
        "Hold empty for 4 counts, then begin again.",
      ],
    ),
    Exercise(
      id: "sleep-breathing",
      title: "4-7-8 Wind Down",
      kind: "Breathing",
      minutes: 3,
      description:
          "A slower pattern for evenings — long holds and longer exhales to prepare for sleep.",
      image: "assets/images/milky-way.jpg",
      patternId: "478",
      steps: [
        "Rest your tongue gently behind your front teeth.",
        "Exhale completely through your mouth.",
        "Inhale quietly through your nose for 4 counts.",
        "Hold for 7 counts.",
        "Exhale slowly for 8 counts. Repeat up to four cycles.",
      ],
    ),
    Exercise(
      id: "mindfulness",
      title: "Mindful Body Scan",
      kind: "Mindfulness",
      minutes: 8,
      description:
          "Travel attention slowly from head to toe, releasing tension wherever you find it.",
      image: "assets/images/spa.jpg",
      patternId: "calm",
      steps: [
        "Lie down or sit with your back supported.",
        "Bring attention to the top of your head. Notice, do not judge.",
        "Move slowly down — face, shoulders, arms, hands.",
        "Continue through chest, belly, hips, legs, feet.",
        "Rest for a moment in the feeling of the whole body breathing.",
      ],
    ),
    Exercise(
      id: "five-minute-reset",
      title: "Five-Minute Reset",
      kind: "Quick Reset",
      minutes: 5,
      description:
          "For the middle of a busy day: breathe, look far away, unclench, begin again.",
      image: "assets/images/light-leaves.jpg",
      patternId: "box",
      steps: [
        "Step away from your screen. Stand if you can.",
        "Take five slow breaths, longer out than in.",
        "Look at the furthest point you can see for 20 seconds.",
        "Roll your shoulders, unclench your jaw, shake out your hands.",
        "Choose one next task. Only one. Begin.",
      ],
    ),
    Exercise(
      id: "gratitude-pause",
      title: "Gratitude Pause",
      kind: "Mindfulness",
      minutes: 3,
      description:
          "Three breaths, three small mercies. A tiny practice with an outsized effect.",
      image: "assets/images/flowers.jpg",
      patternId: "calm",
      steps: [
        "Breathe in and think of a person who has helped you.",
        "Breathe out and silently thank them.",
        "Breathe in and think of a place where you feel safe.",
        "Breathe out and rest there for a moment.",
        "Breathe in and think of one thing your body did for you today. Thank it.",
      ],
    ),
  ];

  static const List<EscapeScene> escapes = [
    EscapeScene(
      id: "mountain-sunrise",
      title: "Mountain Sunrise",
      place: "High alpine lake",
      description: "First light over still water and silent peaks.",
      image: "assets/images/hero-mountain-lake.jpg",
      soundId: "wind",
    ),
    EscapeScene(
      id: "rainy-window",
      title: "Rainy Window",
      place: "A quiet room, somewhere green",
      description: "Rain on glass, warmth inside, nowhere to be.",
      image: "assets/images/rain-window.jpg",
      soundId: "rain",
    ),
    EscapeScene(
      id: "peaceful-beach",
      title: "Peaceful Beach",
      place: "Soft sand, slow tide",
      description: "Waves arriving like slow, kind sentences.",
      image: "assets/images/beach.jpg",
      soundId: "ocean",
    ),
    EscapeScene(
      id: "forest-cabin",
      title: "Forest Cabin",
      place: "Beside a mirror lake",
      description: "Pine trees, woodsmoke, and a fire waiting inside.",
      image: "assets/images/cabin-lake.jpg",
      soundId: "fireplace",
    ),
    EscapeScene(
      id: "night-sky",
      title: "Night Sky",
      place: "Under the Milky Way",
      description: "A billion quiet lights and all the time in the world.",
      image: "assets/images/milky-way.jpg",
      soundId: "night",
    ),
    EscapeScene(
      id: "forest-path",
      title: "Forest Path",
      place: "Morning among tall trees",
      description: "Green shade, birdsong, and a path that asks nothing.",
      image: "assets/images/forest-path.jpg",
      soundId: "forest",
    ),
  ];

  static const List<String> dailyThoughts = [
    "You do not have to earn rest. Rest is part of the work of being human.",
    "Slow is not the opposite of progress. Slow is often how progress actually happens.",
    "Your attention is your life. Spend it on what you would like more of.",
    "Nature never hurries, yet everything is accomplished.",
    "A calm mind is not an empty mind. It is a mind that can watch weather pass.",
    "You are allowed to be a work in progress and a masterpiece at the same time.",
    "What you practice grows stronger — including peace.",
    "The present moment is the only place where life actually happens.",
    "Be where your feet are.",
    "Gentleness is strength that has learned patience.",
    "You cannot pour from an empty cup. Fill yours first, without apology.",
    "Small steps, taken daily, quietly become a different life.",
    "Let today be enough. Let you be enough.",
    "Breathe in calm. Breathe out hurry.",
  ];

  static const List<String> affirmations = [
    "I am allowed to move at my own pace.",
    "I release what I cannot control and tend what I can.",
    "My worth is not measured by my productivity.",
    "I am becoming someone I am proud of, one small day at a time.",
    "I deserve rest, kindness, and a quiet mind.",
    "I trust the timing of my life.",
    "I can begin again, as many times as I need.",
  ];

  static const List<String> gratitudePrompts = [
    "Name one person who made your life easier recently. What exactly did they do?",
    "What is something your body did for you today that you usually take for granted?",
    "Recall a small pleasure from the last 24 hours — a taste, a sound, a patch of light.",
    "What is one ordinary object in your home that quietly serves you every day?",
    "Think of a difficulty that taught you something you now value.",
    "Who believed in you before you believed in yourself?",
    "What part of your daily routine would you miss if it disappeared?",
  ];

  static const List<String> reflectionQuestions = [
    "What would today look like if it were allowed to be simple?",
    "What are you carrying that is not actually yours to carry?",
    "When did you last feel truly at peace — and what made that moment possible?",
    "What is one thing you can let go of before the day ends?",
    "If your future self could send you one sentence, what would it say?",
    "What does \"enough\" look like for you this week?",
    "Where in your life could you trade hurry for care?",
  ];

  static const List<String> walkingGuide = [
    "Leave the phone in your pocket — or better, at home. Walk for ten minutes with no destination.",
    "Match your steps to your breath: in for four steps, out for four steps. Let the rhythm settle you.",
    "Notice five things you can see, four you can hear, three you can feel, two you can smell, one you can taste.",
    "Walk slowly enough to notice details: a leaf, a shadow, the temperature of the air on your face.",
    "When thoughts rush in, label them gently — \"planning\", \"remembering\" — and return to your footsteps.",
    "Finish standing still for three breaths. Carry the quiet back with you.",
  ];

  static const List<SleepStory> sleepStories = [
    SleepStory(
      id: "the-lighthouse-keepers-cat",
      title: "The Lighthouse Keeper's Cat",
      minutes: 6,
      image: "assets/images/night-stars.jpg",
      body: [
        "On a small island where the sea met the sky, there stood a lighthouse painted white and red, and in the lighthouse lived an old keeper named Elias, and a cat named Miso who believed the light was lit each evening purely for her benefit.",
        "Every night, Elias climbed the ninety-nine steps slowly, Miso weaving between his feet, and together they watched the beam sweep across the dark water. Ships passed far away, small and steady, and Elias would nod to each one, the way you nod to neighbours on an evening walk.",
        "Miso's favourite place was the warm windowsill beside the lamp, where the glass held the day's last sunshine long after dark. She would curl into a perfect circle, tail over nose, and purr in time with the turning light — sweep, and rest; sweep, and rest.",
        "One stormy night the wind shook the tower and the rain drummed like fingers on the roof. Elias made tea. Miso, unimpressed by weather, slept through all of it, because she knew the oldest secret of the lighthouse: the light does not stop the storm. It simply keeps turning, calmly, until the storm is finished.",
        "By morning the sea was glass, the gulls were gossiping, and Miso stretched in a stripe of sunlight, entirely rested. And if you listen tonight, somewhere between waking and sleep, you might hear that slow turning too — sweep, and rest; sweep, and rest — until your own eyes close.",
      ],
    ),
    SleepStory(
      id: "the-night-train-to-the-valley",
      title: "The Night Train to the Valley",
      minutes: 7,
      image: "assets/images/milky-way.jpg",
      body: [
        "The night train left the city at nine, carrying twelve sleepy passengers, one conductor with a kind face, and a dining car that smelled of cinnamon. Outside the windows, the lights of the town thinned into villages, then into single farmhouse windows, then into stars.",
        "In carriage four, a grandmother knitted something blue and endless. In carriage five, a young musician rested his violin case like a sleeping child. The train rocked them all with the same gentle rhythm — over the bridge, through the pine forest, along the river that shone like a ribbon of moonlight.",
        "The conductor walked the corridor dimming lamps, whispering \"next stop, the valley\" to no one in particular. Blankets appeared. Tea appeared. Somewhere a baby sighed in its sleep and settled deeper, soothed by the wheels counting out their slow, even numbers.",
        "When the train finally sighed into the valley station, the sky was beginning to pale at the edges, and the mountains stood around the little platform like patient friends who had waited up all night. The passengers stepped down into cool, pine-scented air, rested in a way that beds at home rarely managed.",
        "Because that is the secret of the night train: it carries you while you rest. You do not have to steer, or hurry, or even stay awake. You only have to trust the rhythm, and let it rock you, mile by gentle mile, toward morning.",
      ],
    ),
    SleepStory(
      id: "a-cabin-in-the-pines",
      title: "A Cabin in the Pines",
      minutes: 5,
      image: "assets/images/cabin-lake.jpg",
      body: [
        "The cabin sat where the forest met the lake, with a porch facing the water and a woodpile stacked as neatly as books on a shelf. Inside: a kettle, a quilt, a chair by the fire, and silence of the very best kind — the kind with soft edges.",
        "In the evening, the lake turned to glass and held the whole sky without spilling a drop. A loon called once, far away, and the sound travelled across the water like a slow ripple. The fire settled into embers that glowed and dimmed, glowed and dimmed, like the cabin itself was breathing.",
        "Whoever stayed here learned the cabin's rules quickly. No clocks. Tea at any hour. Books read slowly, with pauses to watch the light change. And when night came down through the pines, you did not fight sleep — you welcomed it the way you welcome rain after a dry week.",
        "The quilt was heavy in the good way. The pillow was cool. Outside, an owl asked its soft question to the dark, and the dark, kindly, did not answer. There was nothing left to do, nowhere left to be. The day had been fully lived and could now be fully set down.",
        "So rest now, the way the cabin rests — warm inside, quiet outside, held by trees and water and stars. Morning will come when it comes. It always does, and it never needs your help.",
      ],
    ),
    SleepStory(
      id: "the-moonlight-bakery",
      title: "The Moonlight Bakery",
      minutes: 6,
      image: "assets/images/books.jpg",
      body: [
        "In a lane too small for cars, between a bookshop and a florist, there was a bakery that only opened at night. Its sign was a small silver moon, and its baker, Madame Lune, believed that bread baked under moonlight rose more gently and tasted of dreams.",
        "Her customers were the night people: nurses coming off shift, astronomers, new parents walking restless babies, poets who had been awake too long. She knew them all, and she never hurried any of them. \"Sit,\" she would say. \"The croissants are resting. So should you.\"",
        "The bakery smelled of butter and vanilla and warm sugar. The ovens ticked as they cooled. Outside, the street was blue and quiet, and the moon moved slowly across the rooftops like a kind supervisor checking that everyone was properly asleep.",
        "Madame Lune's rule was simple: no one left the bakery in a hurry, and no one left carrying the whole weight they came in with. Some weight, she insisted, could be left on the counter, next to the tip jar, to be swept away with the flour dust at dawn.",
        "And so, if tonight your mind is busy with lists and worries, imagine setting them down on that counter. Take a warm roll. Sit by the window. Watch the moon do its slow rounds. Sleep, when it comes, will find you already resting.",
      ],
    ),
  ];

  static const Map<String, MoodSuggestion> moodSuggestions = {
    "stressed": MoodSuggestion(
      label: "Stressed",
      message:
          "Your nervous system is asking for a longer exhale. A few minutes of box breathing can steady things quickly.",
      cta: "Start box breathing",
      route: "breathing",
      argument: "box",
    ),
    "tired": MoodSuggestion(
      label: "Tired",
      message:
          "Rest is not a reward — it is a need. Drift toward the Sleep Corner for a story and soft night sounds.",
      cta: "Visit Sleep Corner",
      route: "sleep",
      argument: "",
    ),
    "anxious": MoodSuggestion(
      label: "Anxious",
      message:
          "Grounding helps: slow rain, a warm story, and nowhere to rush. Let the sounds do the holding for a while.",
      cta: "Listen to rain",
      route: "sounds",
      argument: "",
    ),
    "sad": MoodSuggestion(
      label: "Low",
      message:
          "Be gentle with yourself today. A short gratitude story and one kind sentence in your journal can be enough.",
      cta: "Read a gratitude story",
      route: "story",
      argument: "thank-you-for-small-things",
    ),
    "calm": MoodSuggestion(
      label: "Calm",
      message:
          "Beautiful — protect this feeling. A virtual escape or a peaceful story will help it last a little longer.",
      cta: "Take a virtual escape",
      route: "escape",
      argument: "",
    ),
    "focused": MoodSuggestion(
      label: "Focused",
      message:
          "Channel that clarity. A timed focus session with screen-free breaks will carry you far.",
      cta: "Start a focus session",
      route: "detox",
      argument: "",
    ),
  };

  static const List<InfoItem> detoxIdeas = [
    InfoItem(
      title: "The 20-20-20 rule",
      text:
          "Every 20 minutes, look at something 20 feet away for 20 seconds. Your eyes will thank you.",
      minutes: 0,
    ),
    InfoItem(
      title: "Phone in another room",
      text:
          "Charge your phone outside the bedroom tonight. Mornings change when the feed is not the first thing you see.",
      minutes: 0,
    ),
    InfoItem(
      title: "One-screen meals",
      text:
          "Eat one meal today with no screen at all. Taste it properly. It takes ten minutes.",
      minutes: 0,
    ),
    InfoItem(
      title: "Notification audit",
      text:
          "Turn off every notification that is not a real human trying to reach you. Keep the humans, drop the noise.",
      minutes: 0,
    ),
    InfoItem(
      title: "Grey-scale hour",
      text:
          "Switch your phone to greyscale for an hour. Colour is half the hook; without it, scrolling loses its shine.",
      minutes: 0,
    ),
    InfoItem(
      title: "Analog first hour",
      text:
          "Spend the first hour after waking offline — light, water, movement, paper. Then let the world in.",
      minutes: 0,
    ),
  ];

  static const List<InfoItem> mentalBreaks = [
    InfoItem(
      title: "Window gazing",
      text:
          "Stand at a window. Watch clouds, birds, or people below. Let your eyes rest at a distance.",
      minutes: 2,
    ),
    InfoItem(
      title: "Cold water reset",
      text:
          "Run cold water over your wrists and face. A small physical reset for a busy mind.",
      minutes: 1,
    ),
    InfoItem(
      title: "Stretch & sigh",
      text:
          "Reach tall, fold forward, roll your shoulders. End each stretch with an audible sigh.",
      minutes: 3,
    ),
    InfoItem(
      title: "Tea ceremony",
      text:
          "Make a warm drink slowly and drink it without a screen. That is the whole exercise.",
      minutes: 5,
    ),
    InfoItem(
      title: "Doodle break",
      text:
          "Paper, pen, no goal. Draw spirals, leaves, or the view. Ugly is welcome here.",
      minutes: 4,
    ),
    InfoItem(
      title: "Step outside",
      text:
          "Fresh air and daylight, even briefly, reset more than another scroll ever will.",
      minutes: 5,
    ),
  ];

  static const List<InfoItem> faqs = [
    InfoItem(
      title: "Is StillSpace free to use?",
      text:
          "Yes. This frontend release is free, with no account required to read, breathe, listen, journal, or reflect. An optional account system arrives with the Firebase phase so your journal and favorites can sync across devices.",
    ),
    InfoItem(
      title: "Where is my journal saved?",
      text:
          "Right now, entries, favorites, and preferences are saved only in your browser on this device (localStorage). Nothing is uploaded anywhere. When Firebase integration launches, you will be able to opt in to secure cloud sync.",
    ),
    InfoItem(
      title: "Do the nature sounds really play?",
      text:
          "Yes — sounds are generated live in your browser with the WebAudio API, so rain, ocean, forest, wind, fireplace, and night ambience genuinely play and can be layered with the mixer. No audio files are downloaded.",
    ),
    InfoItem(
      title: "Can I use StillSpace offline?",
      text:
          "Once the page has loaded, reading, breathing, journaling, and generated sounds continue to work without a connection for that session. A full offline mode is on the roadmap.",
    ),
    InfoItem(
      title: "Is StillSpace a replacement for therapy?",
      text:
          "No. StillSpace offers gentle self-care practices for everyday calm. If you are struggling with anxiety, depression, or sleep problems, please reach out to a qualified professional or a trusted support line in your country.",
    ),
  ];

  /// Bundled sample reflections, built from the lists above so the
  /// Daily Reflection screen and Firestore share one model.
  static List<Reflection> get reflections {
    final count = dailyThoughts.length;
    return [
      for (int i = 0; i < count; i++)
        Reflection(
          id: 'sample-reflection-$i',
          thought: dailyThoughts[i],
          affirmation: affirmations[i % affirmations.length],
          gratitudePrompt: gratitudePrompts[i % gratitudePrompts.length],
          question: reflectionQuestions[i % reflectionQuestions.length],
        ),
    ];
  }
}
