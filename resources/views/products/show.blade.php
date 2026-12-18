@extends('products.layout')
@section('content')
<div class="bg-white border rounded-xl p-5 grid md:grid-cols-2 gap-6">
    <img src="{{ asset('storage/'.$product->image) }}" alt="{{ $product->name }}" class="w-full rounded-lg">
    <div class="space-y-3">
        <h1 class="text-2xl font-bold">{{ $product->name }}</h1>
        <p class="text-slate-500">{{ $product->category->name }}</p>
        <p class="text-xl font-bold">₱{{ number_format($product->price, 2) }}</p>
        <p>Stock: {{ $product->stock }}</p>
        <p>{{ $product->description }}</p>
        <a href="{{ route('products.edit', $product) }}" class="text-indigo-600 font-bold">Edit</a>
    </div>
</div>
@endsection
