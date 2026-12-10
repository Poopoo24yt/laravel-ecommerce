@extends('layouts.app')
@section('title', 'Your bag · ' . config('store.name'))

@section('content')
<section class="wrap section">
    <h2>Your bag</h2>

    @if ($items->isEmpty())
        <p class="muted">Your bag is empty.</p>
        <a href="{{ route('catalog') }}" class="btn" style="align-self:flex-start">Browse books</a>
    @else
    <div class="cart">
        <div class="cart__items">
            @foreach ($items as $p)
                <div class="cart__item">
                    <a href="{{ route('products.show', $p) }}" class="cart__thumb">
                        @if ($p->image_url)<img src="{{ $p->image_url }}" alt="">@else<div class="noimg"></div>@endif
                    </a>
                    <div class="cart__info">
                        <a href="{{ route('products.show', $p) }}" class="card__title">{{ $p->name }}</a>
                        <div class="small muted">{{ $p->author }} · {{ $p->format }}</div>
                        <form method="POST" action="{{ route('cart.remove', $p) }}">@csrf @method('DELETE')
                            <button class="link small" type="submit">Remove</button>
                        </form>
                    </div>
                    <form method="POST" action="{{ route('cart.update', $p) }}" class="cart__qty">
                        @csrf @method('PATCH')
                        <input type="number" name="quantity" min="1" max="{{ max($p->stock, 1) }}" value="{{ $p->cart_qty }}" onchange="this.form.submit()">
                    </form>
                    <div class="card__price">{{ config('store.currency') }}{{ number_format($p->price * $p->cart_qty, 2) }}</div>
                </div>
            @endforeach
        </div>
        <aside class="summary">
            <h4>Order summary</h4>
            <div class="summary__row"><span>Subtotal</span><span>{{ config('store.currency') }}{{ number_format($subtotal, 2) }}</span></div>
            <div class="summary__row muted small"><span>Shipping</span><span>Calculated at checkout</span></div>
            <div class="summary__row summary__total"><span>Total</span><span>{{ config('store.currency') }}{{ number_format($subtotal, 2) }}</span></div>
        </aside>
    </div>
    @endif
</section>
@endsection
