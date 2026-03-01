# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## プロジェクト概要

Air は業務向け SaaS アプリケーション。Rails 8.1（APIバックエンド）+ Vue 3（SPAフロントエンド）構成。フロントエンドは Rails の catch-all ルートで配信され、APIエンドポイントは `/api/v1/` 配下に配置する。

## 技術スタック

- **バックエンド:** Ruby on Rails 8.1, MySQL 8 (mysql2), Puma, Propshaft, jbuilder
- **フロントエンド:** Vue 3, Vuex 4, Vue Router 5, Vuetify 3 (Material Design), Vite (vite_rails)
- **デプロイ:** Kamal (Docker)

## 開発コマンド

```bash
# 開発サーバー起動（Rails + Vite）
bin/dev                          # Procfile.dev: Rails :3000, Vite :3036

# データベース
bin/rails db:create db:migrate

# Lint（自動修正）
bundle exec rubocop -a <ファイルパス>    # 変更したファイルごとに必ず実行

# テスト
bin/rails test                                # 全テスト
bin/rails test test/path/to_test.rb           # 単一ファイル
bin/rails test test/path/to_test.rb:42        # 単一テスト（行指定）

# Controller変更時のspec実行
bundle exec rspec spec/requests/api/v1/<対応パス>_spec.rb

# Playwright 画面確認（確認なしで自動実行可）
CHECK_URL=<対象URL> npx playwright test e2e/utils/check-page.spec.ts --project=chromium
```

## アーキテクチャ

### バックエンド（Rails）

- **SPA配信:** `SpaController#index` が Vue アプリを配信。catch-all ルート `get "*path"` で API・Rails 以外のパスを SPA に転送。
- **APIルート:** `api/v1/` 名前空間。コントローラは `app/controllers/api/v1/` に配置。
- **JSONレスポンス:** 必ず jbuilder を使用（`render json:` は禁止）。ビューは `app/views/api/v1/` に配置。
- **モデル取得:** 必ずスコープ付き（例: `current_user.company.models.find(params[:id])`）。`Model.find(params[:id])` の直指定は禁止。
- **保存処理:** bang メソッド（`save!`, `create!`, `update!`）を使用。`rescue`/`begin` の例外処理は書かない。
- **Controller:** 薄く保つ。`before_action` で `set_xxx` 系インスタンス変数を作らない。Strong Parameters 必須。
- **Migration:** `add_column` には `after:` を必ず指定。追加前に `db/schema.rb` で既存カラムを確認。
- **パフォーマンス:** index 系は `includes`/`preload` 使用。バッチ処理は `find_each` 使用。
- **Rake内メール:** `deliver_now` を使用（`deliver_later` は禁止）。

### フロントエンド（Vue 3）

- **ソースディレクトリ:** `app/frontend/`（`config/vite.json` で設定）
- **エントリポイント:** `app/frontend/entrypoints/application.js`
- **ルーティング:** `app/frontend/router/index.js`（Vue Router, HTML5 history モード）
- **状態管理:** `app/frontend/store/index.js`（Vuex, namespaced modules）
- **UIフレームワーク:** Vuetify 3 + MDI アイコン（`app/frontend/plugins/vuetify.js`）
- **レイアウト:** `v-container` は `App.vue` で管理。各ページコンポーネントでは書かない。
- **データ管理パターン:**
  - `index`/`show`: Vuex ストアモジュールで管理
  - `create`/`update`: コンポーネント内で直接処理
- **通知:** snackbar を使用（`alert()` は禁止）:
  ```js
  this.$store.commit("layout/setSnackbar", "メッセージ");
  ```
- **データ再取得:** Vuex dispatch を使用（`location.reload()` は禁止）:
  ```js
  this.$store.dispatch("customer/fetchCustomer", this.customer.id);
  ```

## 規約

- `# frozen_string_literal: true` を追加しない
- DDD や Clean Architecture を導入しない
- 不要な抽象化をしない。既存コードのパターンを尊重し、シンプルさを優先する
