@extends('products.layout')
@section('content')
<div class="mb-5">
    <p class="text-sm text-slate-500">{{ $product->exists ? 'Update product information' : 'Add a product to your store' }}</p>
    <h1 class="text-2xl font-extrabold text-slate-900">{{ $product->exists ? 'Edit Product' : 'Add Product' }}</h1>
</div>

<form method="POST" enctype="multipart/form-data"
      action="{{ $product->exists ? route('products.update', $product) : route('products.store') }}"
      class="bg-white p-5 rounded-xl border border-slate-200 grid sm:grid-cols-2 gap-4 text-sm">
    @csrf
    @if($product->exists) @method('PUT') @endif

    <div>
        <label class="block font-bold mb-1" for="name">Product name</label>
        <input id="name" name="name" value="{{ old('name', $product->name) }}" placeholder="Product Name" required class="border border-slate-300 rounded-lg px-3 py-2.5 w-full">
    </div>
    <div>
        <label class="block font-bold mb-1" for="category_id">Category</label>
        <select id="category_id" name="category_id" required class="border border-slate-300 rounded-lg px-3 py-2.5 w-full">
            @forelse($categories as $c)
                <option value="{{ $c->id }}" @selected(old('category_id', $product->category_id) == $c->id)>{{ $c->name }}</option>
            @empty
                <option value="">No categories available</option>
            @endforelse
        </select>
    </div>
    <div>
        <label class="block font-bold mb-1" for="price">Price</label>
        <input id="price" type="number" step="0.01" name="price" value="{{ old('price', $product->price) }}" placeholder="0.00" required class="border border-slate-300 rounded-lg px-3 py-2.5 w-full">
    </div>
    <div>
        <label class="block font-bold mb-1" for="stock">Stock</label>
        <input id="stock" type="number" name="stock" value="{{ old('stock', $product->stock) }}" placeholder="0" required class="border border-slate-300 rounded-lg px-3 py-2.5 w-full">
    </div>
    @if($product->exists)
        <div class="sm:col-span-2">
            <p class="font-bold mb-2">Current photo</p>
            <img src="{{ asset('storage/'.$product->image) }}" alt="Current photo" class="w-40 h-40 object-cover rounded-lg border">
        </div>
    @endif
    <div class="sm:col-span-2">
        <label class="block font-bold mb-1" for="image">{{ $product->exists ? 'Replace photo (optional)' : 'Product photo' }}</label>
        <input id="image" type="file" name="image" accept="image/*" @required(!$product->exists) class="border border-slate-300 rounded-lg px-3 py-2 w-full">
    </div>
    <div class="sm:col-span-2">
        <label class="block font-bold mb-1" for="description">Description</label>
        <textarea id="description" name="description" rows="5" placeholder="Product Description" required class="border border-slate-300 rounded-lg px-3 py-2.5 w-full resize-y">{{ old('description', $product->description) }}</textarea>
    </div>
    <div class="sm:col-span-2 flex gap-2">
        <button class="bg-rose-600 hover:bg-rose-700 text-white px-5 py-2.5 rounded-lg font-bold transition">{{ $product->exists ? 'Save changes' : 'Upload Product' }}</button>
        <a href="{{ route('products.index') }}" class="border border-slate-300 px-5 py-2.5 rounded-lg font-bold text-slate-700">Cancel</a>
    </div>
</form>
@endsection
