# Benchmark State Management Flutter

Perbandingan singkat dan praktis beberapa pendekatan state management yang umum dipakai di Flutter:

- Cubit vs Bloc
- Riverpod vs Bloc
- GetX vs Bloc
- Riverpod vs GetX

---

## 1) Cubit vs Bloc

### Perbedaan Utama
| Aspek | Cubit | Bloc |
|---|---|---|
| Pendekatan | Langsung `emit` state (tanpa event) | Event-driven (`event -> state`) |
| Gaya kode | Simpel, minim boilerplate | Lebih verbose, lebih strict |
| Cocok untuk | Fitur kecil/menengah | Logic kompleks & aplikasi besar |

### Kelebihan
**Cubit**
- Simple, cocok untuk beginner dan fitur kecil
- Development lebih cepat (boilerplate minim)
- Cocok untuk fetch API sederhana

**Bloc**
- Struktur sangat jelas (`event -> state`)
- Mudah di-scale untuk aplikasi besar
- Mendukung use case lanjut (debounce, event transform)
- Debugging dan tracking lebih mudah

### Kekurangan
**Cubit**
- Kurang cocok untuk logic kompleks
- Kontrol event tidak sekuat Bloc
- Bisa menjadi messy saat fitur membesar

**Bloc**
- Boilerplate lebih banyak
- Development lebih lama
- Overkill untuk fitur sederhana

---

## 2) Riverpod vs Bloc

### Perbedaan Utama
| Aspek | Riverpod | Bloc |
|---|---|---|
| Dependency Injection | Built-in DI | Tidak built-in (umumnya pakai `get_it`) |
| Akses state | Fleksibel (`ref.read`, `ref.watch`) | Lebih strict dan predictable |
| Async handling | Kuat, termasuk auto dispose & cancellation | Stabil, tetapi pola async biasanya lebih manual |

### Kelebihan
**Riverpod**
- Tidak butuh `BuildContext`
- Built-in dependency injection
- `autoDispose` kuat (hemat memory)
- Bisa cancel request (unggul untuk async)
- Fleksibel untuk berbagai arsitektur

**Bloc**
- Struktur disiplin (minim bug tersembunyi)
- Mudah di-debug (event tracking jelas)
- Cocok untuk aplikasi skala besar dan tim

### Kekurangan
**Riverpod**
- Terlalu fleksibel jika tidak disiplin
- Butuh konsistensi clean architecture
- Debugging bisa lebih sulit bila struktur tidak rapi

**Bloc**
- Perlu dependency tambahan untuk DI
- Lebih verbose dibanding Riverpod
- Lebih rigid untuk beberapa use case

---

## 3) GetX vs Bloc

### Perbedaan Utama
| Aspek | GetX | Bloc |
|---|---|---|
| Scope | All-in-one (state, DI, routing, utils) | Fokus pada state management |
| Kecepatan develop | Sangat cepat | Cenderung lebih lambat (setup lebih banyak) |
| Struktur | Sangat fleksibel | Lebih terstruktur |

### Kelebihan
**GetX**
- Sangat cepat untuk development
- Boilerplate minim
- Sudah include routing dan DI
- Praktis untuk project kecil/medium

**Bloc**
- Clean architecture friendly
- Mudah di-test dan di-isolate
- Lebih scalable dan maintainable

### Kekurangan
**GetX**
- Rawan spaghetti code
- Global state bisa berantakan
- Sulit maintain di project besar
- Berpotensi melanggar clean architecture jika tidak disiplin

**Bloc**
- Tidak sepraktis GetX
- Setup awal lebih lama

---

## 4) Riverpod vs GetX

### Perbedaan Utama
| Aspek | Riverpod | GetX |
|---|---|---|
| Fokus | State + DI | Microframework (state, DI, routing, dll) |
| Safety | Cenderung lebih aman dan terstruktur | Sangat praktis namun lebih bebas |
| Skala besar | Umumnya lebih stabil untuk maintainability | Butuh disiplin ekstra agar tidak berantakan |

### Kelebihan
**Riverpod**
- Lebih aman dan terstruktur
- Tidak ada `ProviderNotFoundException`
- `autoDispose` stabil
- Lebih clean architecture friendly

**GetX**
- Super cepat untuk development
- Banyak fitur dalam satu package
- Praktis dengan setup minimal

### Kekurangan
**Riverpod**
- Perlu pemahaman arsitektur yang baik
- Terasa lebih kompleks dibanding GetX untuk pemula

**GetX**
- Global access rawan bug dan memory leak
- Banyak error baru terlihat saat runtime
- Sulit dikontrol di skala besar

---

## Rekomendasi Cepat

- Pilih **Cubit** jika fitur masih sederhana dan butuh pengembangan cepat.
- Pilih **Bloc** jika aplikasi besar, tim banyak, dan perlu alur yang disiplin.
- Pilih **Riverpod** jika ingin kombinasi modern: state + DI + async yang kuat.
- Pilih **GetX** jika prioritas utama adalah kecepatan delivery pada project kecil/menengah.

> Kunci utamanya bukan paket mana yang "paling bagus", tapi mana yang paling sesuai dengan kebutuhan tim, skala aplikasi, dan disiplin arsitektur yang dijaga.
