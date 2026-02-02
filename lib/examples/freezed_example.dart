import 'package:pokemon_app/models/pokemon_freezed.dart';
import 'package:pokemon_app/models/pokemon_state.dart';

/// ตัวอย่างการใช้งาน Freezed
void main() {
  print('=== ตัวอย่างการใช้ copyWith ===\n');

  // สร้าง Pokemon
  final pikachu = PokemonFreezed(
    name: 'pikachu',
    url: 'https://pokeapi.co/api/v2/pokemon/25/',
  );

  print('Original Pokemon:');
  print('Name: ${pikachu.name}');
  print('ID: ${pikachu.id}');
  print('toString: $pikachu\n');

  // สร้างใหม่โดยเปลี่ยนชื่อและ URL
  final raichu = pikachu.copyWith(
    name: 'raichu',
    url: 'https://pokeapi.co/api/v2/pokemon/26/',
  );

  print('Copied Pokemon (with changes):');
  print('Name: ${raichu.name}');
  print('ID: ${raichu.id}');
  print('toString: $raichu\n');

  // ต้นฉบับไม่เปลี่ยน (Immutable)
  print('Original Pokemon ยังคงเหมือนเดิม:');
  print('Pikachu name: ${pikachu.name}'); // ยังเป็น pikachu!
  print('Raichu name: ${raichu.name}\n'); // เป็น raichu

  print('=== Equality Comparison ===\n');

  // เปรียบเทียบค่า (Value Equality)
  final pikachu2 = PokemonFreezed(
    name: 'pikachu',
    url: 'https://pokeapi.co/api/v2/pokemon/25/',
  );

  print('pikachu == pikachu2: ${pikachu == pikachu2}'); // true (ค่าเหมือนกัน!)
  print('pikachu == raichu: ${pikachu == raichu}'); // false (ค่าต่างกัน)
  print('pikachu == pikachu.copyWith(): ${pikachu == pikachu.copyWith()}\n'); // true

  print('=== HashCode ===\n');
  print('pikachu.hashCode: ${pikachu.hashCode}');
  print('pikachu2.hashCode: ${pikachu2.hashCode}'); // เหมือนกัน!
  print('raichu.hashCode: ${raichu.hashCode}\n'); // ต่างกัน

  print('=== Union Types (State Pattern) ===\n');

  // สร้าง state ต่างๆ
  final initialState = PokemonState.initial();
  final loadingState = PokemonState.loading();
  final successState = PokemonState.success(pokemonList: [pikachu, raichu]);
  final errorState = PokemonState.error(message: 'Network Error');

  // ใช้ when สำหรับ pattern matching
  print('Initial State:');
  initialState.when(
    initial: () => print('  -> State: Initial\n'),
    loading: () => print('  -> State: Loading\n'),
    success: (list) => print('  -> State: Success with ${list.length} items\n'),
    error: (msg) => print('  -> State: Error - $msg\n'),
  );

  print('Success State:');
  successState.when(
    initial: () => print('  -> State: Initial\n'),
    loading: () => print('  -> State: Loading\n'),
    success: (list) => print('  -> State: Success with ${list.length} items\n'),
    error: (msg) => print('  -> State: Error - $msg\n'),
  );

  // ใช้ maybeWhen สำหรับจัดการเฉพาะบาง case
  print('Using maybeWhen:');
  final result = successState.maybeWhen(
    success: (list) => 'Got ${list.length} Pokemon!',
    orElse: () => 'No data',
  );
  print('  -> $result\n');

  // ตรวจสอบประเภทของ state
  print('Type checking:');
  print('  successState is PokemonStateSuccess: ${successState is PokemonStateSuccess}');
  print('  errorState is PokemonStateError: ${errorState is PokemonStateError}');
  print('  loadingState is PokemonStateLoading: ${loadingState is PokemonStateLoading}\n');

  print('=== JSON Serialization ===\n');

  // แปลงเป็น JSON
  final json = pikachu.toJson();
  print('To JSON: $json');

  // แปลงกลับจาก JSON
  final fromJson = PokemonFreezed.fromJson(json);
  print('From JSON: $fromJson');
  print('Are they equal? ${pikachu == fromJson}\n'); // true!

  print('=== Custom Getters ===\n');
  print('Image URL: ${pikachu.imageUrl}');
  print('Pokemon ID from URL: ${pikachu.id}');
}
