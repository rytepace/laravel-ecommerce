@extends('products.layout')
@section('content')
<div class="flex items-end justify-between gap-3">
    <div>
        <p class="text-sm text-slate-500">Browse your inventory</p>
        <h1 class="text-2xl font-extrabold text-slate-900">Products</h1>
    </div>
</div>

<form id="product-search" method="GET" action="{{ route('products.index') }}" class="flex flex-wrap gap-2 bg-white border border-slate-200 p-3 rounded-xl">
    <input name="search" value="{{ request('search') }}" placeholder="Search products" aria-label="Search products" class="border border-slate-300 rounded-lg px-3 py-2 text-sm flex-1 min-w-[180px] focus:outline-none focus:ring-2 focus:ring-rose-200">
    <select name="category" aria-label="Filter by category" class="border border-slate-300 rounded-lg px-3 py-2 text-sm">
        <option value="">All categories</option>
        @foreach($categories as $c)
            <option value="{{ $c->id }}" @selected(request('category') == $c->id)>{{ $c->name }}</option>
        @endforeach
    </select>
    <button type="submit" class="bg-slate-800 hover:bg-slate-900 text-white px-4 rounded-lg text-sm font-bold">Search</button>
</form>

<p id="search-status" class="sr-only" role="status" aria-live="polite"></p>
<div id="product-results" aria-busy="false">
    @include('products._results')
</div>
@push('scripts')
<script>
(() => {
    const form = document.getElementById('product-search');
    const results = document.getElementById('product-results');
    const status = document.getElementById('search-status');
    const searchInput = form.elements.search;
    let debounceTimer;
    let activeRequest;

    const resultsUrl = () => {
        const url = new URL(form.action, window.location.origin);
        const params = new URLSearchParams(new FormData(form));
        for (const [key, value] of params) {
            if (value) url.searchParams.set(key, value);
        }
        return url;
    };

    const loadResults = async (url, updateHistory = true) => {
        activeRequest?.abort();
        activeRequest = new AbortController();
        results.setAttribute('aria-busy', 'true');
        status.textContent = 'Loading products';

        try {
            const response = await fetch(url, {
                headers: { 'X-Requested-With': 'XMLHttpRequest', 'Accept': 'text/html' },
                signal: activeRequest.signal,
            });
            if (!response.ok) throw new Error(`Product search failed (${response.status})`);

            results.innerHTML = await response.text();
            if (updateHistory) history.replaceState({}, '', url);
            status.textContent = 'Products updated';
        } catch (error) {
            if (error.name !== 'AbortError') {
                status.textContent = 'Unable to load products. Please try again.';
                console.error(error);
            }
        } finally {
            results.setAttribute('aria-busy', 'false');
        }
    };

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        clearTimeout(debounceTimer);
        loadResults(resultsUrl());
    });

    searchInput.addEventListener('input', () => {
        clearTimeout(debounceTimer);
        debounceTimer = setTimeout(() => loadResults(resultsUrl()), 300);
    });

    form.elements.category.addEventListener('change', () => {
        loadResults(resultsUrl());
    });

    results.addEventListener('click', (event) => {
        const link = event.target.closest('a');
        if (!link || link.origin !== window.location.origin) return;
        const url = new URL(link.href);
        if (url.pathname !== new URL(form.action).pathname || !url.searchParams.has('page')) return;

        event.preventDefault();
        loadResults(url);
    });

    window.addEventListener('popstate', () => {
        const url = new URL(window.location.href);
        searchInput.value = url.searchParams.get('search') || '';
        form.elements.category.value = url.searchParams.get('category') || '';
        loadResults(url, false);
    });
})();
</script>
@endpush
@endsection
