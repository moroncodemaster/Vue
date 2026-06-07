<template>
  <div class="quote-container text-center">
    <div class="backend-selector mb-2">
      <span class="mr-2 text-white">Select a Backend:</span>
      <select v-model="selectedBackend" @change="saveBackend" class="custom-select custom-select-sm backend-dropdown">
        <option v-for="backend in backends" :key="backend.id" :value="backend.id">
          {{ backend.name }}
        </option>
      </select>
    </div>
    <p v-if="pending" class="quote-loading text-white">Loading quote...</p>
    <p v-else-if="error" class="quote-error text-white">Could not load quote</p>
    <span v-else class="m-0 text-center text-white">
      {{ quote }}
    </span>
  </div>
</template>

<script setup lang="ts">
const backends = [
  { id: 'go', name: 'GoLang', url: 'https://moronproject.com/go' },
  { id: 'py', name: 'Python', url: 'https://moronproject.com/py' },
  { id: 'cs', name: 'C#', url: 'https://moronproject.com/cs' },
  { id: 'ts', name: 'TypeScript', url: 'https://moronproject.com/ts' },
  { id: 'rs', name: 'Rust', url: 'https://moronproject.com/rs' },
  { id: 'java', name: 'Java', url: 'https://moronproject.com/java' },
]

const selectedBackend = ref('go')

if (import.meta.client) {
  const saved = localStorage.getItem('selected_quote_backend')
  if (saved && backends.some(b => b.id === saved)) {
    selectedBackend.value = saved
  }
}

const saveBackend = () => {
  localStorage.setItem('selected_quote_backend', selectedBackend.value)
}

const currentUrl = computed(() => {
  const backend = backends.find(b => b.id === selectedBackend.value)
  return backend ? backend.url : '/api/quote'
})

const { data: quote, pending, error, refresh } = useFetch<string>(() => currentUrl.value, {
  watch: [selectedBackend],
  server: true
})
</script>

<style scoped>
.quote-container {
  display: block;
  width: 100%;
}

.backend-selector {
  display: flex;
  justify-content: center;
}

.backend-dropdown {
  width: auto;
  max-width: 150px;
  background-color: rgba(255, 255, 255, 0.1);
  color: white;
  border: 1px solid rgba(255, 255, 255, 0.2);
  font-size: 0.75rem;
  height: calc(1.5em + 0.5rem + 2px);
  padding: 0.25rem 0.5rem;
}

.backend-dropdown option {
  background-color: #343a40;
  color: white;
}

.quote-loading,
.quote-error {
  font-size: 0.85rem;
  opacity: 0.6;
}
</style>
