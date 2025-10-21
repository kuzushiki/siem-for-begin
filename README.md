# OpenSearch SIEM for Beginners

OpenSearchを使ったSIEM（Security Information and Event Management）環境の学習用プロジェクトです。

## 概要

このプロジェクトは、Docker Composeで簡単に構築できるSIEM環境を提供します。

### 構成要素

- **OpenSearch 3.x**: ログの保存・検索・分析を行うコアエンジン
- **OpenSearch Dashboards 3.x**: ログの可視化とダッシュボード（最新のUIテーマv9を使用）
- **Nginx 1.29**: OWASP Juice Shopへのリバースプロキシ。HTTPアクセスログを生成
- **OWASP Juice Shop v19.0.0**: 脆弱性学習用Webアプリケーション
- **Fluent Bit 4.0**: NginxのアクセスログをOpenSearchに転送する軽量なログコレクター
