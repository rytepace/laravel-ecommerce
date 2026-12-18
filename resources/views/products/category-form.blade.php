@extends('products.layout')
@section('content')
<div class="max-w-xl mx-auto">
    <div class="mb-5">
        <p class="text-sm text-slate-500">{{ $category->exists ? 'Update category details' : 'Create a new product category' }}</p>
        <h1 class="text-2xl font-extrabold text-slate-900">{{ $category->exists ? 'Edit Category' : 'Add Category' }}</h1>
    </div>

    <form method="POST" action="{{ $category->exists ? route('categories.update', $category) : route('categories.store') }}"
          class="bg-white p-5 rounded-xl border border-slate-200 space-y-4 text-sm">
        @csrf
        @if($category->exists) @method('PUT') @endif

        <div>
            <label for="name" class="block font-bold mb-1">Category name</label>
            <input id="name" name="name" value="{{ old('name', $category->name) }}" required
                   class="border border-slate-300 rounded-lg px-3 py-2.5 w-full focus:outline-none focus:ring-2 focus:ring-rose-200 focus:border-rose-500"
                   placeholder="e.g. Shoes">
        </div>

        <div class="flex gap-2 pt-2">
            <button class="bg-rose-600 hover:bg-rose-700 text-white px-5 py-2.5 rounded-lg font-bold transition">
                {{ $category->exists ? 'Save changes' : 'Add Category' }}
            </button>
            <a href="{{ route('categories.index') }}" class="border border-slate-300 px-5 py-2.5 rounded-lg font-bold text-slate-700">Cancel</a>
        </div>
    </form>
</div>
@endsection
