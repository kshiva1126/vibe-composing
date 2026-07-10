# vibe-composing

Docker内のSuperColliderから、ホストのPipeWireへ音声を出力する最小プロジェクトです。
ホストのJACK環境は変更しません。

## 動作確認

音量を小さめにして、次を実行してください。

```bash
./bin/test-audio
```

## 曲を再生

```bash
./bin/play
```

`songs/after-rain.scd`を再生します。停止するには`Ctrl+C`を押してください。

## MP3へ書き出す

次の例は2分間録音します。パターンを実時間で録音するため、書き出しにも2分ほどかかります。

```bash
./bin/render-mp3 songs/after-rain.scd 120 output/after-rain.mp3
```

MP3と、変換前のWAVが`output/`に保存されます。

初回はDockerイメージをビルドします。サーバーが起動すると短いテスト音が鳴り、
コンテナは自動で終了します。

イメージだけを先に作る場合は、次を実行します。

```bash
docker compose build
```

## SuperCollider IDEから実行

GUI版IDEはホストにインストール済みの`supercollider`を使用します。ただしIDEから
サーバーを起動する場合は、ホスト側にも動作するJACK環境が必要です。ホスト環境を
変更せず試す場合は、上記のDockerテストを使用してください。

## トラブルシューティング

- 音が鳴らない場合は、PipeWireの出力先とミュート状態を確認してください。
- `pipewire-0`が見つからない場合は、デスクトップセッション内の端末から実行してください。
- `Server failed to start` と表示される場合は、ほかのJACKサーバーや
  `scsynth` が残っていないか確認してください。
- SuperColliderを終了する前にサーバーだけ止める場合は、IDEで
  `Server.default.quit;` を評価します。
