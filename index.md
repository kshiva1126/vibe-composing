# 曲一覧

このプロジェクトで作成したSuperCollider曲の一覧です。すべてDocker経由で再生できます。

| 曲名 | ジャンル／特徴 | BPM | 構成・長さ |
|---|---|---:|---|
| [After Rain](#after-rain) | エモーショナルLo-fi | 74 | ループ |
| [Starlight Rewrite](#starlight-rewrite) | ブラックアダーコード、浮遊系アニソン、ランダム・ブレイクビーツ | 168 | 約23秒の進行をループ |
| [Neon Fracture](#neon-fracture) | 太い低域の攻撃的ダブステップ | 150 | ループ |
| [Unstable Polaroid](#unstable-polaroid) | ブラックアダーコード中心の不安定なLo-fi | 68 | Aメロ→Bメロ→サビ、約113秒 |
| [Midnight Candy Parade](#midnight-candy-parade) | 怖くて楽しいハロウィン行進曲 | 96 | Aメロ→Bメロ→サビ→ブリッジ→ラスサビ、約120秒 |
| [Clair de Lune Lo-fi](#clair-de-lune-lo-fi) | ドビュッシー「月の光」のLo-fi／アンビエント編曲 | 66 | 主題→展開→リフレイン、約116秒 |
| [Velvet Postcard](#velvet-postcard) | 1960年代オーケストラル・ジャズ／ラウンジ | 109 | A→B→サビ→ブリッジ→ラスサビ、約106秒 |

## After Rain

切ないコード、揺れるエレピ、柔らかいビート、控えめな旋律を組み合わせたLo-fiです。

- ソース：[songs/after-rain.scd](songs/after-rain.scd)
- WAV：[output/after-rain-60s.wav](output/after-rain-60s.wav)
- MP3：[output/after-rain-60s.mp3](output/after-rain-60s.mp3)

```bash
./bin/play songs/after-rain.scd
```

## Starlight Rewrite

Dブラックアダーコードを解決直前に配置した、浮遊感のあるアニソン風インストです。
ブレイクビーツの細部は確率生成されるため、再生するたびに変化します。

- ソース：[songs/starlight-rewrite.scd](songs/starlight-rewrite.scd)
- WAV：[output/starlight-rewrite-random-breaks-60s.wav](output/starlight-rewrite-random-breaks-60s.wav)
- MP3：[output/starlight-rewrite-random-breaks-60s.mp3](output/starlight-rewrite-random-breaks-60s.mp3)

```bash
./bin/play songs/starlight-rewrite.scd
```

## Neon Fracture

歪んだモジュレーションベース、ハーフタイムドラム、多層キック、マルチバンド圧縮を使った
オリジナルの攻撃的なダブステップ曲です。

- ソース：[songs/neon-fracture.scd](songs/neon-fracture.scd)
- WAV：[output/neon-fracture-thick-final-60s.wav](output/neon-fracture-thick-final-60s.wav)
- MP3：[output/neon-fracture-thick-final-60s.mp3](output/neon-fracture-thick-final-60s.mp3)

```bash
./bin/play songs/neon-fracture.scd
```

## Unstable Polaroid

D、F、B♭、E、A、B、C、Gなど、根音の異なるブラックアダーコードを進行の中心に置いた
不安定なLo-fiです。Aメロ8小節、Bメロ8小節、サビ16小節でループします。

- ソース：[songs/unstable-polaroid.scd](songs/unstable-polaroid.scd)
- WAV：[output/unstable-polaroid-full.wav](output/unstable-polaroid-full.wav)
- MP3：[output/unstable-polaroid-full.mp3](output/unstable-polaroid-full.mp3)

```bash
./bin/play songs/unstable-polaroid.scd
```

## Midnight Candy Parade

短調オルガン、オルゴール、ピチカート低音、幽霊リード、遠い風音を使った
「怖いけど楽しい」ハロウィン曲です。48小節でちょうど約2分です。

- ソース：[songs/midnight-candy-parade.scd](songs/midnight-candy-parade.scd)
- WAV：[output/midnight-candy-parade-full.wav](output/midnight-candy-parade-full.wav)
- MP3：[output/midnight-candy-parade-full.mp3](output/midnight-candy-parade-full.mp3)

```bash
./bin/play songs/midnight-candy-parade.scd
```

## Clair de Lune Lo-fi

ドビュッシーのパブリックドメイン作品「月の光」を、揺れるエレピ、深いパッド、
控えめなLo-fiビートで再構成したアンビエント編曲です。

- ソース：[songs/clair-de-lune-lofi.scd](songs/clair-de-lune-lofi.scd)
- WAV：[output/clair-de-lune-lofi-full.wav](output/clair-de-lune-lofi-full.wav)
- MP3：[output/clair-de-lune-lofi-full.mp3](output/clair-de-lune-lofi-full.mp3)

```bash
./bin/play songs/clair-de-lune-lofi.scd
```

## Velvet Postcard

ブラシドラム、ウォーキングベース、柔らかいピアノ、ストリングス、フルート風旋律を使った
オリジナルのオーケストラル・ジャズです。

- ソース：[songs/velvet-postcard.scd](songs/velvet-postcard.scd)
- WAV：[output/velvet-postcard-full.wav](output/velvet-postcard-full.wav)
- MP3：[output/velvet-postcard-full.mp3](output/velvet-postcard-full.mp3)

```bash
./bin/play songs/velvet-postcard.scd
```

## 音源を書き出す

任意の曲を指定した秒数だけWAVとMP3へ書き出せます。

```bash
./bin/render-mp3 songs/unstable-polaroid.scd 113 output/unstable-polaroid-full.mp3
```

`output/`はGit管理対象外です。リポジトリを新しくcloneした環境では、上記コマンドで音源を生成してください。
