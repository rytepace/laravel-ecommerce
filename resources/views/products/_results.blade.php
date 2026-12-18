<div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
    @forelse($products as $product)
        <article class="bg-white border border-slate-200 rounded-xl p-3 text-sm shadow-sm">
            <a href="{{ route('products.show', $product) }}" class="block">
                <img src="{{ asset('storage/'.$product->image) }}" alt="{{ $product->name }}" class="w-full h-44 object-cover rounded-lg bg-slate-100">
                <p class="font-bold text-base text-slate-900 mt-3 truncate">{{ $product->name }}</p>
            </a>
            <p class="text-slate-500 mt-1">{{ $product->category->name }}</p>
            <div class="flex items-center justify-between mt-2">
                <p class="font-bold text-slate-900">₱{{ number_format($product->price, 2) }}</p>
                <p class="text-xs {{ $product->stock > 0 ? 'text-emerald-700' : 'text-rose-600' }}">Stock: {{ $product->stock }}</p>
            </div>
            <div class="flex items-center gap-3 mt-3 pt-3 border-t border-slate-100">
                <a href="{{ route('products.edit', $product) }}" class="text-indigo-600 font-bold">Edit</a>
                <form method="POST" action="{{ route('products.destroy', $product) }}" class="ml-auto" onsubmit="return confirm('Delete this product?')">
                    @csrf @method('DELETE')
                    <button class="text-rose-600 font-bold">Delete</button>
                </form>
            </div>
        </article>
    @empty
        <p class="col-span-full text-center text-slate-400 py-12">No products found.</p>
    @endforelse
</div>
{{ $products->links() }}
