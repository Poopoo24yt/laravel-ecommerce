@extends('layouts.app')

@section('content')
{{-- HERO --}}
<section class="hero wrap">
    <div class="hero__copy">
        <h1>{!! nl2br(e(config('store.hero.title'))) !!}</h1>
        <p class="muted">{!! nl2br(e(config('store.hero.text'))) !!}</p>
        <div class="hero__actions">
            <a href="{{ route('catalog') }}" class="btn">{{ config('store.hero.cta') }}</a>
            <a href="{{ route('catalog') }}" class="link">{{ config('store.hero.link_text') }} ↗</a>
        </div>
    </div>
    <div class="hero__img">
        {{-- Drop your own banner at public/images/hero.png (640 x 560) --}}
        @if (file_exists(public_path('images/hero.png')))
            <img src="{{ asset('images/hero.png') }}" alt="">
        @else
            <div class="noimg">[Hero image · 640 × 560<br>public/images/hero.png]</div>
        @endif
    </div>
</section>

{{-- CATEGORIES --}}
<section class="section wrap">
    <p class="eyebrow">{{ config('store.categories.eyebrow') }}</p>
    <h2>{{ config('store.categories.title') }}</h2>
    <div class="grid-4">
        @forelse ($categories as $c)
            <a href="{{ route('catalog', ['category' => [$c->id]]) }}" class="tile">
                <div class="tile__img">
                    @if ($c->coverProduct?->image_url)
                        <img src="{{ $c->coverProduct->image_url }}" alt="{{ $c->name }}">
                    @else
                        <div class="noimg">{{ $c->name }}</div>
                    @endif
                </div>
                <div class="tile__label"><span>{{ $c->name }}</span><x-icon name="arrow" :size="20" /></div>
            </a>
        @empty
            <p class="muted">No categories yet. Run <code>php artisan db:seed</code>.</p>
        @endforelse
    </div>
</section>

{{-- FEATURED --}}
<section class="section section--pine wrap">
    <p class="eyebrow">{{ config('store.featured.eyebrow') }}</p>
    <div class="section__head">
        <h2>{{ config('store.featured.title') }}</h2>
        <a href="{{ route('catalog') }}" class="link">{{ config('store.featured.link') }} ↗</a>
    </div>
    <div class="grid-4">
        @forelse ($featured as $product)
            @include('partials.product-card', ['product' => $product])
        @empty
            <p class="muted">No books yet. <a class="link" href="{{ route('admin.products.create') }}">Add your first book →</a></p>
        @endforelse
    </div>
</section>

{{-- ABOUT --}}
<section class="about wrap">
    <div>
        <p class="eyebrow">{{ config('store.about.eyebrow') }}</p>
        <h2>{!! nl2br(e(config('store.about.title'))) !!}</h2>
    </div>
    <div class="about__body">
        <p>{{ config('store.about.text') }}</p>
        <div class="about__points">
            @foreach (config('store.about.points') as $pt)
                <span><x-icon name="check" :size="20" /> {{ $pt }}</span>
            @endforeach
        </div>
        <a href="#" class="link">{{ config('store.about.link') }} ↗</a>
    </div>
</section>

{{-- TRUST --}}
<section class="trust wrap">
    <div class="perks">
        @foreach (config('store.perks') as $i => $perk)
            <div class="perk">
                <x-icon :name="['truck','return','shield'][$i]" :size="32" />
                <div><strong>{{ $perk[0] }}</strong><div class="small muted">{{ $perk[1] }}</div></div>
            </div>
        @endforeach
    </div>
    <div class="review">
        <div class="small">{{ config('store.review.stars') }}</div>
        <blockquote>{{ config('store.review.quote') }}</blockquote>
        <div class="small muted">{{ config('store.review.by') }}</div>
    </div>
</section>

{{-- NEWSLETTER (visual only – no backend) --}}
<section class="newsletter wrap">
    <div>
        <h3>{{ config('store.newsletter.title') }}</h3>
        <p>{{ config('store.newsletter.text') }}</p>
    </div>
    <form onsubmit="return false">
        <label class="small">Email address</label>
        <div class="newsletter__row">
            <input type="email" placeholder="you@example.com">
            <button class="btn">Sign me up</button>
        </div>
        <p class="small">By subscribing, you agree to our Privacy Policy. Unsubscribe anytime.</p>
    </form>
</section>
@endsection
