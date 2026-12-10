<article class="card">
    <div class="card__img">
        <a href="{{ route('products.show', $product) }}">
            @if ($product->image_url)
                <img src="{{ $product->image_url }}" alt="{{ $product->name }}" loading="lazy">
            @else
                <div class="noimg">{{ $product->name }}</div>
            @endif
        </a>
        @if ($product->badge)<span class="badge">{{ $product->badge }}</span>@endif
    </div>
    <div class="card__row">
        <a href="{{ route('products.show', $product) }}" class="card__title">{{ $product->name }}</a>
        <span class="card__price">{{ config('store.currency') }}{{ number_format($product->price, 0) }}</span>
    </div>
    <div class="small muted">{{ $product->author }} · {{ $product->format }}</div>
    <div class="small muted">{{ $product->category->name ?? 'Uncategorized' }} · {{ $product->stock > 0 ? $product->stock . ' in stock' : 'Out of stock' }}</div>
    @if ($product->rating)
        <div class="small">★ {{ number_format($product->rating, 1) }} ({{ $product->reviews_count }})</div>
    @endif
    <form method="POST" action="{{ route('cart.add', $product) }}">
        @csrf
        <button class="btn btn--ghost btn--block btn--sm" @disabled($product->stock < 1)>
            {{ $product->stock < 1 ? 'Out of stock' : 'Quick add' }} <x-icon name="plus" :size="16" />
        </button>
    </form>
</article>