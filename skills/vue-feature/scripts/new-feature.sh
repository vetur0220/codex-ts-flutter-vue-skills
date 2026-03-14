#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 <feature-name> [base-dir]"
  echo "Example: $0 monitor src/features"
  exit 1
fi

feature_raw="$1"
base_dir="${2:-src/features}"
feature_name="$(echo "$feature_raw" | tr '[:upper:]' '[:lower:]' | tr ' ' '-' | tr '_' '-' )"
feature_dir="${base_dir%/}/${feature_name}"

if [[ -e "$feature_dir" ]]; then
  echo "Error: feature directory already exists: $feature_dir"
  exit 1
fi

mkdir -p "$feature_dir"/{api,components,composables,store,types,views,__tests__}

cat > "$feature_dir/types/index.ts" <<'EOF'
export interface ItemDto {
  id: string
  name: string
}

export interface QueryParams {
  keyword?: string
}
EOF

cat > "$feature_dir/api/index.ts" <<'EOF'
import type { ItemDto, QueryParams } from '../types'

export async function fetchItems(_params: QueryParams): Promise<ItemDto[]> {
  // TODO: replace with real HTTP client call
  return []
}
EOF

cat > "$feature_dir/store/useFeatureStore.ts" <<'EOF'
import { defineStore } from 'pinia'
import { ref } from 'vue'
import { fetchItems } from '../api'
import type { ItemDto, QueryParams } from '../types'

export const useFeatureStore = defineStore('feature', () => {
  const loading = ref(false)
  const items = ref<ItemDto[]>([])
  const error = ref<string | null>(null)

  async function load(params: QueryParams = {}) {
    loading.value = true
    error.value = null
    try {
      items.value = await fetchItems(params)
    } catch (e) {
      error.value = e instanceof Error ? e.message : 'Unknown error'
    } finally {
      loading.value = false
    }
  }

  return { loading, items, error, load }
})
EOF

cat > "$feature_dir/views/FeaturePage.vue" <<'EOF'
<script setup lang="ts">
import { onMounted } from 'vue'
import { storeToRefs } from 'pinia'
import { useFeatureStore } from '../store/useFeatureStore'

const store = useFeatureStore()
const { loading, items, error } = storeToRefs(store)

onMounted(() => {
  void store.load()
})
</script>

<template>
  <section>
    <h1>Feature Page</h1>
    <p v-if="loading">Loading...</p>
    <p v-else-if="error">{{ error }}</p>
    <ul v-else>
      <li v-for="item in items" :key="item.id">{{ item.name }}</li>
    </ul>
  </section>
</template>
EOF

cat > "$feature_dir/__tests__/store.spec.ts" <<'EOF'
import { beforeEach, describe, expect, it, vi } from 'vitest'
import { setActivePinia, createPinia } from 'pinia'
import { useFeatureStore } from '../store/useFeatureStore'
import * as api from '../api'

describe('useFeatureStore', () => {
  beforeEach(() => {
    setActivePinia(createPinia())
  })

  it('loads items', async () => {
    vi.spyOn(api, 'fetchItems').mockResolvedValue([{ id: '1', name: 'A' }])
    const store = useFeatureStore()
    await store.load()
    expect(store.items).toHaveLength(1)
    expect(store.error).toBeNull()
  })
})
EOF

echo "Created feature skeleton at: $feature_dir"
