@extends('layouts.app')
@section('title', 'Manage books')

@section('content')
<section class="wrap section">
    <div class="section__head">
        <div>
            <p class="eyebrow">Admin</p>
            <h2>Books <span class="small muted">({{ $count }})</span></h2>
        </div>
        <a href="{{ route('admin.products.create') }}" class="btn">+ Add book</a>
    </div>

    <form method="GET" class="admin-search">
        <input type="text" name="q" value="{{ request('q') }}" placeholder="Search title or author">
        <button class="btn btn--ghost">Search</button>
    </form>

    <div class="table-wrap">
    <table class="table">
        <thead><tr><th>Cover</th><th>Title</th><th>Author</th><th>Genre</th><th>Price</th><th>Stock</th><th></th></tr></thead>
        <tbody>
        @forelse ($products as $p)
            <tr>
                <td>@if ($p->image_url)<img class="thumb" src="{{ $p->image_url }}" alt="">@else<div class="thumb noimg"></div>@endif</td>
                <td><a href="{{ route('products.show', $p) }}">{{ $p->name }}</a>@if($p->badge) <span class="badge badge--inline">{{ $p->badge }}</span>@endif</td>
                <td>{{ $p->author }}</td>
                <td>{{ $p->category->name ?? '—' }}</td>
                <td>{{ config('store.currency') }}{{ number_format($p->price, 2) }}</td>
                <td>{{ $p->stock }}</td>
                <td class="actions">
                    <a href="{{ route('admin.products.edit', $p) }}" class="link">Edit</a>
                    <form method="POST" action="{{ route('admin.products.destroy', $p) }}" onsubmit="return confirm('Delete “{{ addslashes($p->name) }}”?')">
                        @csrf @method('DELETE')
                        <button class="link danger">Delete</button>
                    </form>
                </td>
            </tr>
        @empty
            <tr><td colspan="7" class="muted">No books yet.</td></tr>
        @endforelse
        </tbody>
    </table>
    </div>

    @include('partials.pager', ['paginator' => $products])
</section>
@endsection
