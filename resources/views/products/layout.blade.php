<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My E-Commerce</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen bg-slate-50 text-slate-800">
    <header class="bg-white border-b border-slate-200">
        <div class="max-w-6xl mx-auto px-5 py-4 flex flex-wrap justify-between items-center gap-3">
            <a href="{{ route('products.index') }}" class="text-xl sm:text-2xl font-extrabold text-slate-900">My E-Commerce</a>
            <nav class="flex items-center gap-2 text-sm font-bold">
                <a href="{{ route('products.index') }}" class="px-3 py-2 rounded-lg {{ request()->routeIs('products.*') ? 'bg-slate-100 text-slate-900' : 'text-slate-600' }}">Products</a>
                <a href="{{ route('categories.index') }}" class="px-3 py-2 rounded-lg {{ request()->routeIs('categories.*') ? 'bg-slate-100 text-slate-900' : 'text-slate-600' }}">Categories</a>
                <a href="{{ route('products.create') }}" class="bg-rose-600 hover:bg-rose-700 text-white px-4 py-2 rounded-lg transition">+ Add Product</a>
            </nav>
        </div>
    </header>

    <main class="max-w-6xl mx-auto px-5 py-6 space-y-6">
        @if(session('success'))
            <div class="p-3 rounded-lg bg-emerald-100 text-emerald-900 text-sm font-bold">{{ session('success') }}</div>
        @endif
        @if($errors->any())
            <div class="p-3 rounded-lg bg-rose-100 text-rose-900 text-sm">
                @foreach($errors->all() as $error) <p>{{ $error }}</p> @endforeach
            </div>
        @endif
        @yield('content')
    </main>
    @stack('scripts')
</body>
</html>
