import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _wordList = [
  'about','above','abuse','actor','acute','admit','adopt','adult','after','again',
  'agent','agree','ahead','alarm','album','alert','alike','align','alive','alley',
  'allow','alone','along','alter','angel','anger','angle','angry','anime','ankle',
  'annex','apart','apple','apply','arena','argue','arise','array','aside','asked',
  'atlas','attic','audio','audit','aught','aunts','avail','avoid','awake','award',
  'aware','awful','badly','baker','basic','basis','batch','beach','began','begin',
  'being','below','bench','bible','birth','black','blade','blame','bland','blank',
  'blast','blaze','bleed','blend','bless','blind','block','blood','bloom','blown',
  'board','bonus','boost','booth','bound','brain','brand','brave','break','breed',
  'bribe','brick','bride','brief','bring','broad','broke','brook','brown','brush',
  'buddy','build','built','bunch','burns','burnt','burst','buyer','cabin','cable',
  'cache','camel','candy','cargo','carry','catch','cause','cease','chain','chair',
  'chalk','chaos','charm','chart','chase','cheap','check','cheek','chess','chest',
  'chief','child','china','chips','chord','civil','claim','clash','class','clean',
  'clear','clerk','click','cliff','climb','cling','clock','clone','close','cloud',
  'coach','comet','comic','comma','coral','count','cover','crack','craft','crane',
  'crash','cream','crime','crisp','crops','cross','crowd','crown','cruel','crush',
  'curve','cycle','daily','dance','datum','deals','dealt','death','debut','decry',
  'delay','delta','demon','dense','depot','depth','derby','devil','digit','dirty',
  'disco','dolly','donor','doubt','dough','draft','drain','drama','drank','drawn',
  'dream','dress','drink','drive','drops','drove','drums','drunk','dryer','dying',
  'eager','eagle','early','earth','eight','elect','elite','emery','empty','ended',
  'enemy','enjoy','enter','entry','equal','error','ethos','event','every','exact',
  'extra','fable','faced','faith','false','fancy','fatal','fault','feast','fence',
  'fetch','field','fifth','fifty','fight','filed','fills','final','first','fixed',
  'fjord','flame','flare','flask','fleet','flesh','float','flood','floor','flour',
  'fluid','focal','focus','force','forge','forge','forth','forum','found','frame',
  'fraud','fresh','front','froze','fruit','funny','gauge','ghost','giant','given',
  'glass','gloom','gloss','glove','glyph','grace','grade','grain','grand','grant',
  'graph','grasp','grass','great','green','grill','grind','groan','gross','group',
  'grove','guard','guest','guide','guile','guise','gusto','happy','harsh','heart',
  'heavy','helps','hinge','hippo','honey','honor','horse','hotel','hours','human',
  'humor','hurry','hyper','ideal','image','imply','inbox','index','indie','inept',
  'infer','inner','input','inter','intro','issue','ivory','japan','jewel','joint',
  'judge','juice','juicy','jumpy','juror','kayak','kneel','knelt','knife','knock',
  'label','lance','large','laser','later','laugh','layer','learn','lease','least',
  'leave','legal','lemon','level','light','limit','linen','liner','liner','liner',
  'liver','llama','local','lodge','logic','login','loose','lover','lower','lucky',
  'lumpy','lunch','lusty','lying','magic','major','maker','manga','manor','maple',
  'march','media','mercy','merit','metal','might','minor','minus','mirky','mixed',
  'model','money','month','moose','moral','motor','mouse','mouth','moved','movie',
  'music','nadir','naive','nasty','naval','nerve','night','ninja','noble','noise',
  'north','noted','novel','nymph','oasis','occur','ocean','offer','often','olive',
  'omega','onset','order','organ','other','outer','ounce','outdo','oxide','ozone',
  'paint','panic','paper','patch','pause','peace','pearl','pedal','penny','phase',
  'phone','photo','piano','pilot','pinch','pixel','pizza','place','plain','plane',
  'plant','plate','plaza','plead','plumb','plume','point','polar','posit','power',
  'press','price','pride','prime','print','prior','prize','probe','prone','proof',
  'prose','proud','prove','psalm','pulse','punch','puree','purse','queen','quest',
  'queue','quick','quiet','quota','quote','radar','radio','raise','rally','ranch',
  'range','rapid','ratio','reach','ready','realm','rebel','reign','relax','repay',
  'repel','reply','rerun','reset','resin','revel','ridge','right','risky','rival',
  'river','robot','rocky','rouge','rough','round','route','royal','ruler','rural',
  'sadly','saint','salad','sauce','scale','scare','scene','scone','scope','score',
  'scout','sense','seize','serve','setup','seven','shall','shape','share','sharp',
  'shear','sheen','sheer','shelf','shell','shift','shine','shirt','shock','shoot',
  'shore','short','shout','shrug','sight','sigma','since','sixth','sixty','sized',
  'skill','skull','slack','slave','sleek','sleep','sleet','slick','slide','slight',
  'slope','smart','smell','smile','smith','smoke','solar','solve','sorry','south',
  'space','spark','spawn','speak','spear','speed','spill','spine','spite','split',
  'spoke','spoon','sport','squad','stack','staff','stage','stain','stale','stall',
  'stamp','stand','stare','stark','start','state','stays','steal','steam','steel',
  'steep','stern','stick','stiff','still','stock','stomp','stone','store','storm',
  'stove','strap','straw','strip','strum','stuck','study','style','sugar','suite',
  'super','surge','swamp','swear','sweet','swept','swift','swing','swirl','synth',
  'table','taste','teach','tense','tenth','terms','tests','thank','their','theme',
  'there','thick','thing','think','third','thorn','those','three','threw','throw',
  'thumb','tidal','tiger','tight','timer','tired','title','toast','today','token',
  'total','touch','tough','tower','toxic','track','trade','trail','train','trait',
  'tramp','trash','treat','trend','trial','tribe','trick','tried','troop','trove',
  'truce','truly','trump','trunk','trust','truth','tumor','tuner','twist','tying',
  'ultra','umbra','under','union','unity','until','upper','upset','urban','utter',
  'valid','value','vapor','vault','vicar','vigor','viral','virus','visit','vista',
  'vital','vivid','vocal','vodka','voice','voter','vying','waste','watch','water',
  'weary','weave','wedge','weird','whale','wheat','wheel','where','which','while',
  'whirl','white','whole','whose','wider','witty','women','woods','world','worry',
  'worse','worst','worth','would','write','wrote','yacht','yearn','yield','young',
  'youth','zebra','zesty','zonal',
];

const _maxAttempts = 6;
const _wordLen = 5;

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late String _target;
  final List<String> _guesses = [];
  String _current = '';
  bool _won = false;
  bool _lost = false;
  String? _message;
  int _bestStreak = 0;
  int _streak = 0;
  final _rng = Random();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestStreak = prefs.getInt('game_09_bestscore') ?? 0);
  }

  Future<void> _saveBest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_09_bestscore', _bestStreak);
  }

  void _newGame() {
    _target = _wordList[_rng.nextInt(_wordList.length)].toUpperCase();
    _guesses.clear();
    _current = '';
    _won = false;
    _lost = false;
    _message = null;
  }

  void _onKey(String letter) {
    if (_won || _lost) return;
    if (_current.length < _wordLen) {
      setState(() => _current += letter);
    }
  }

  void _onDelete() {
    if (_current.isNotEmpty) setState(() => _current = _current.substring(0, _current.length - 1));
  }

  void _onEnter() {
    if (_current.length < _wordLen) {
      setState(() => _message = 'Not enough letters');
      return;
    }
    final word = _current.toLowerCase();
    if (!_wordList.contains(word)) {
      setState(() => _message = 'Not in word list');
      return;
    }
    setState(() {
      _message = null;
      _guesses.add(_current);
      if (_current == _target) {
        _won = true;
        _streak++;
        if (_streak > _bestStreak) {
          _bestStreak = _streak;
          _saveBest();
        }
      } else if (_guesses.length >= _maxAttempts) {
        _lost = true;
        _streak = 0;
      }
      _current = '';
    });
  }

  // Returns list of colors per letter: 0=grey, 1=yellow, 2=green
  List<int> _score(String guess) {
    final result = List.filled(_wordLen, 0);
    final targetChars = _target.split('');
    final used = List.filled(_wordLen, false);
    // Green pass
    for (int i = 0; i < _wordLen; i++) {
      if (guess[i] == _target[i]) {
        result[i] = 2;
        used[i] = true;
      }
    }
    // Yellow pass
    for (int i = 0; i < _wordLen; i++) {
      if (result[i] == 2) continue;
      for (int j = 0; j < _wordLen; j++) {
        if (!used[j] && guess[i] == targetChars[j]) {
          result[i] = 1;
          used[j] = true;
          break;
        }
      }
    }
    return result;
  }

  Map<String, int> get _letterStates {
    final map = <String, int>{};
    for (final g in _guesses) {
      final scores = _score(g);
      for (int i = 0; i < _wordLen; i++) {
        final l = g[i];
        final prev = map[l] ?? -1;
        if (scores[i] > prev) map[l] = scores[i];
      }
    }
    return map;
  }

  static const _colors = [Color(0xFF787C7E), Color(0xFFC9B458), Color(0xFF6AAA64)];
  static const _keys = ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM'];

  @override
  Widget build(BuildContext context) {
    final letterStates = _letterStates;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wordle'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Center(child: Text('Streak: $_streak  Best: $_bestStreak',
                style: const TextStyle(color: Colors.white))),
          ),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: KeyboardListener(
        focusNode: _focusNode,
        autofocus: true,
        onKeyEvent: (event) {
          if (event is! KeyDownEvent) return;
          final key = event.logicalKey;
          if (key == LogicalKeyboardKey.backspace) { _onDelete(); return; }
          if (key == LogicalKeyboardKey.enter) { _onEnter(); return; }
          final ch = event.character?.toUpperCase() ?? '';
          if (ch.isNotEmpty && RegExp(r'[A-Z]').hasMatch(ch)) _onKey(ch);
        },
        child: Column(
          children: [
            if (_message != null)
              Container(
                color: Colors.grey.shade800,
                padding: const EdgeInsets.all(6),
                child: Text(_message!, style: const TextStyle(color: Colors.white)),
              ),
            if (_won)
              Container(
                color: Colors.green.shade200,
                padding: const EdgeInsets.all(6),
                child: Text('You got it! The word was $_target',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            if (_lost)
              Container(
                color: Colors.red.shade200,
                padding: const EdgeInsets.all(6),
                child: Text('The word was $_target',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            const SizedBox(height: 8),
            // Grid
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(_maxAttempts, (row) {
                    String word = '';
                    List<int>? scores;
                    if (row < _guesses.length) {
                      word = _guesses[row];
                      scores = _score(word);
                    } else if (row == _guesses.length && !_won && !_lost) {
                      word = _current;
                    }
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_wordLen, (col) {
                        final letter = col < word.length ? word[col] : '';
                        final color = scores != null
                            ? _colors[scores[col]]
                            : Colors.white;
                        return Container(
                          margin: const EdgeInsets.all(3),
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: color,
                            border: Border.all(
                              color: letter.isNotEmpty && scores == null
                                  ? Colors.grey.shade600
                                  : Colors.grey.shade300,
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              letter,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: scores != null ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  }),
                ),
              ),
            ),
            // Keyboard
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: Column(
                children: [
                  ..._keys.map((row) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (row == 'ZXCVBNM')
                          _KeyButton(label: 'Enter', wide: true, onTap: _onEnter,
                              color: Colors.grey.shade600),
                        ...row.split('').map((l) {
                          final state = letterStates[l];
                          final color = state == null
                              ? Colors.grey.shade400
                              : _colors[state];
                          return _KeyButton(
                            label: l,
                            onTap: () => _onKey(l),
                            color: color,
                            textColor: state != null ? Colors.white : Colors.black,
                          );
                        }),
                        if (row == 'ZXCVBNM')
                          _KeyButton(label: '⌫', wide: true, onTap: _onDelete,
                              color: Colors.grey.shade600),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
        ),
    );
  }
}

class _KeyButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color color;
  final Color textColor;
  final bool wide;
  const _KeyButton({
    required this.label,
    required this.onTap,
    required this.color,
    this.textColor = Colors.black,
    this.wide = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        width: wide ? 52 : 32,
        height: 44,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: wide ? 11 : 14,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}
