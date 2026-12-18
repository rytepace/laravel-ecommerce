@extends('products.layout')
@section('content')
<div class="flex flex-col sm:flex-row sm:items-end sm:justify-between gap-3">
    <div>
        <p class="text-sm text-slate-500">Manage product groups</p>
        <h1 class="text-2xl font-extrabold text-slate-900">Categories</h1>
    </div>
    <a href="{{ route('categories.create') }}" class="bg-rose-600 hover:bg-rose-700 text-white px-4 py-2.5 rounded-lg font-bold text-sm text-center transition">+ Add Category</a>
</div>

<div class="bg-white border border-slate-200 rounded-xl overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full text-sm">
            <thead class="bg-slate-50 text-slate-500 uppercase text-xs">
                <tr>
                    <th class="text-left px-5 py-3">Name</th>
                    <th class="text-left px-5 py-3">Products</th>
                    <th class="text-right px-5 py-3">Actions</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-slate-100">
                @forelse($categories as $category)
                    <tr>
                        <td class="px-5 py-4 font-bold text-slate-900">{{ $category->name }}</td>
                        <td class="px-5 py-4 text-slate-500">{{ $category->products_count }}</td>
                        <td class="px-5 py-4">
                            <div class="flex justify-end gap-3">
                                <a href="{{ route('categories.edit', $category) }}" class="text-indigo-600 font-bold">Edit</a>
                                <form method="POST" action="{{ route('categories.destroy', $category) }}" onsubmit="return confirm('Delete this category and all its products?')">
                                    @csrf @method('DELETE')
                                    <button class="text-rose-600 font-bold">Delete</button>
                                </form>
                            </div>
                        </td>
                    </tr>
                @empty
                    <tr><td colspan="3" class="px-5 py-10 text-center text-slate-400">No categories yet.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>
{{ $categories->links() }}
@endsection
