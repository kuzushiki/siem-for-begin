#!/bin/bash
# OpenSearch初期化スクリプト
# インデックステンプレートを設定します

# エラーが発生したら即座に終了
set -e

echo "OpenSearchが起動しました。インデックステンプレートを作成中..."

# 既存のテンプレートが存在する場合は削除（エラーは無視）
echo "  既存テンプレートを削除中..."
curl -X DELETE "http://opensearch:9200/_index_template/nginx-access-template" 2>/dev/null || true

# 新しいインデックステンプレートを作成
echo "  新しいテンプレートを作成中..."
curl -X PUT "http://opensearch:9200/_index_template/nginx-access-template" \
    -H 'Content-Type: application/json' \
    -d @/nginx-template.json

echo ""
echo "✓ セットアップが完了しました"
