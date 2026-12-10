@extends('layouts.app')
@section('title', $product->name . ' · ' . config('store.name'))

@section('content')
<section class="wrap crumbs small muted">
    Home &nbsp;/&nbsp; <a href="{{ route('catalog') }}">Books</a>
    @if ($product->category)&nbsp;/&nbsp; {{ $product->category->name }}@endif
    &nbsp;/&nbsp; {{ $product->name }}
</section>

<section class="wrap pdp">
    <div class="pdp__gallery">
        @if ($product->image_url)
            <img src="{{ $product->image_url }}" alt="{{ $product->name }}">
        @else
            <div class="noimg">{{ $product->name }}</div>
        @endif
        @if ($product->badge)<span class="badge badge--abs">{{ $product->badge }}</span>@endif
    </div>

    <div class="pdp__panel">
        <div class="small muted">
            {{ strtoupper($product->category->name ?? 'BOOK') }} @if ($product->isbn) &nbsp;/&nbsp; ISBN {{ $product->isbn }} @endif
        </div>
        <div class="pdp__title">
            <h2>{{ $product->name }}</h2>
            <span class="pdp__price">{{ config('store.currency') }}{{ number_format($product->price, 2) }}</span>
        </div>
        <p class="muted">by {{ $product->author }}</p>
        @if ($product->rating)
            <div class="small">★ {{ number_format($product->rating, 1) }} &nbsp;/&nbsp; {{ $product->reviews_count }} reviews</div>
        @endif
        @if ($product->description)
            <p class="muted">{{ \Illuminate\Support\Str::limit($product->description, 180) }}</p>
        @endif

        <form method="POST" action="{{ route('cart.add', $product) }}" class="pdp__form">
            @csrf
            <div class="pdp__row">
                <div>
                    <div class="small muted">Quantity</div>
                    <div class="stepper">
                        <button type="button" onclick="step(-1)">−</button>
                        <input type="number" id="qty" name="quantity" value="1" min="1" max="{{ max($product->stock, 1) }}">
                        <button type="button" onclick="step(1)">+</button>
                    </div>
                </div>
                <div class="grow">
                    <div class="small muted">Format</div>
                    <div class="pill">{{ $product->format }}@if ($product->pages) · {{ $product->pages }} pages @endif</div>
                </div>
            </div>

            @if ($product->stock > 0)
                <button class="btn btn--block">Add to Cart</button>
                <button class="btn btn--ghost btn--block" name="buy" value="1">Buy Now</button>
                <p class="small muted">{{ $product->stock }} in stock</p>
            @else
                <button class="btn btn--block" disabled>Out of stock</button>
            @endif
        </form>

        <div class="accordion">
            <details open><summary>Description <span>−</span></summary>
                <p class="muted">{{ $product->description ?: 'No description yet.' }}</p>
            </details>
            <details><summary>Details <span>+</span></summary>
                <dl class="specs">
                    <dt>Author</dt><dd>{{ $product->author }}</dd>
                    <dt>Format</dt><dd>{{ $product->format }}</dd>
                    @if ($product->pages)<dt>Pages</dt><dd>{{ $product->pages }}</dd>@endif
                    @if ($product->isbn)<dt>ISBN</dt><dd>{{ $product->isbn }}</dd>@endif
                </dl>
            </details>
            <details><summary>Shipping &amp; Returns <span>+</span></summary>
                <p class="muted">Free shipping over ₱3000. <br>
                                 1 day return with refund. <br>
                                 1 month warranty.
            </p>
            </details>
        </div>
    </div>
</section>

@if ($related->count())
<section class="section section--pine wrap">
    <h2>Related Books</h2>
    <p class="muted">Similar to this</p>
    <div class="grid-4">
        @foreach ($related as $p) @include('partials.product-card', ['product' => $p]) @endforeach
    </div>
</section>
@endif

<script>
function step(d){const i=document.getElementById('qty');i.value=Math.min(+i.max,Math.max(1,(+i.value||1)+d));}
</script>
@endsection
