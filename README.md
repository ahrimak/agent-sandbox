# agent-sandbox

agent-sandbox は、Apple の [`container`](https://github.com/apple/container) を使って、コーディングエージェントを隔離された環境で実行するためのツールです。

## 前提条件

- Apple の `container` がインストールされた Mac

## セットアップ

## 使い方

## 隔離範囲

## 開発

### フォルダ構成

```text
.
├── docs/                 ドキュメント
│   ├── adr/              設計判断の記録（ADR）
│   ├── architecture/     システムの全体構成
│   ├── design/           各機能の設計
│   └── requirements/     要件定義
├── features/             （現在は空）
└── tests/                テスト
    ├── test.sh           ホスト側のスクリプトを検証
    └── smoke.sh          Mac でイメージのビルドとコンテナの動作を検証
```

空のフォルダは Git で管理されないため、クローン直後には存在しません。
