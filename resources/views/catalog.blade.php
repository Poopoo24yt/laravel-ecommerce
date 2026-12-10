@extends('layouts.app')
@section('title', 'Shop · ' . config('store.name'))

@section('content')
<section class="wrap catalog-intro">
    <p class="small muted">Home &nbsp;/&nbsp; Shop &nbsp;/&nbsp; All books</p>
    <div class="catalog-intro__head">
        <h2>{{ config('store.catalog.title') }}</h2>
        <span class="small muted">{{ $total }} {{ Str::plural('book', $total) }}</span>
    </div>
    <p class="muted">{{ config('store.catalog.text') }}</p>
</section>

<form method="GET" action="{{ route('catalog') }}" class="wrap catalog" id="filters">
    <aside class="filters">
        <div class="filters__top">
            <strong>Filters</strong>
            <a href="{{ route('catalog') }}" class="small muted">Clear all</a>
        </div>

        @if (request('q'))<input type="hidden" name="q" value="{{ request('q') }}">@endif

        <details open class="filter">
            <summary>Genre <x-icon name="down" :size="20" /></summary>
            @foreach ($categories as $c)
                <label class="check">
                    <input type="checkbox" name="category[]" value="{{ $c->id }}" @checked(in_array($c->id, (array) request('category', [])))>
                    <span class="check__box"></span>
                    <span class="check__label">{{ $c->name }}</span>
                    <span class="small muted">{{ $c->products_count }}</span>
                </label>
            @endforeach
        </details>

        <details open class="filter">
            <summary>Price range <x-icon name="down" :size="20" /></summary>
            <div class="price">
                <label class="small muted">Min
                    <input type="number" name="min" min="0" value="{{ request('min') }}" placeholder="{{ config('store.currency') }}0">
                </label>
                <label class="small muted">Max
                    <input type="number" name="max" min="0" value="{{ request('max') }}" placeholder="{{ config('store.currency') }}{{ number_format($maxPrice) }}">
                </label>
            </div>
        </details>

        <button class="btn btn--block">Apply filters</button>
    </aside>

    <div class="catalog__results">
        <div class="toolbar">
            <span class="small muted">Showing {{ $products->total() }} {{ Str::plural('book', $products->total()) }}</span>
            <select name="sort" onchange="document.getElementById('filters').submit()">
                @foreach (['popular' => 'Popular', 'newest' => 'Newest', 'price_asc' => 'Price: low to high', 'price_desc' => 'Price: high to low', 'title' => 'Title A–Z'] as $v => $label)
                    <option value="{{ $v }}" @selected(request('sort', 'popular') === $v)>{{ $label }}</option>
                @endforeach
            </select>
        </div>

        <div class="grid-3">
            @forelse ($products as $product)
                @include('partials.product-card', ['product' => $product])
            @empty
                <p class="muted">No books match your filters.</p>
            @endforelse
        </div>

        @include('partials.pager', ['paginator' => $products])
    </div>
</form>
@endsection
