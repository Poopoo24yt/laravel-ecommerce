<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>@yield('title', config('store.name'))</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@500&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('css/store.css') }}">
</head>
<body>
@php
    $navCategories = \App\Models\Category::orderBy('name')->take(3)->get();
    $cartCount = collect(session('cart', []))->sum();
@endphp

<div class="announce">{{ config('store.announcement') }}</div>

<header class="nav wrap">
    <a href="{{ route('home') }}" class="brand">
        <span class="brand__logo"><x-icon name="book" :size="20" /></span>
        <span class="brand__name">{{ config('store.name') }}</span>
    </a>

    <nav class="nav__links">
        @foreach ($navCategories as $c)
            <a href="{{ route('catalog', ['category' => [$c->id]]) }}">{{ $c->name }}</a>
        @endforeach
        <a href="{{ route('catalog') }}">All books</a>
    </nav>

    <form action="{{ route('catalog') }}" method="GET" class="search">
        <x-icon name="search" />
        <input type="text" name="q" value="{{ request('q') }}" placeholder="Search title, author or ISBN">
    </form>

    <a href="{{ route('admin.products.index') }}" class="icon-btn" title="Admin"><x-icon name="user" /></a>
    <a href="{{ route('cart.index') }}" class="icon-btn" title="Bag">
        <x-icon name="bag" />
        <span class="count">{{ $cartCount }}</span>
    </a>
</header>

@if (session('status'))
    <div class="flash wrap">{{ session('status') }}</div>
@endif

<main>@yield('content')</main>

<footer class="footer wrap">
    <div class="footer__cols">
        <div class="footer__brand">
            <div class="footer__name">{{ config('store.name') }}</div>
            <div class="muted">{{ config('store.footer_tagline') }}</div>
            <div class="small">Instagram ↗ &nbsp;&nbsp; Pinterest ↗</div>
        </div>
        <div class="footer__links">
            <div><h4>Explore</h4><a href="{{ route('catalog') }}">All books</a><a href="#">Best sellers</a><a href="#">Our story</a></div>
            <div><h4>Help</h4><a href="#">Shipping &amp; returns</a><a href="#">Contact us</a><a href="#">FAQs</a></div>
            <div><h4>More</h4><a href="{{ route('admin.products.index') }}">Manage books</a><a href="#">Accessibility</a></div>
        </div>
    </div>
    <div class="footer__legal">
        <span>© {{ date('Y') }} {{ config('store.name') }}. All rights reserved.</span>
        <span>PHP {{ config('store.currency') }} &nbsp;/&nbsp; EN &nbsp;&nbsp; Privacy · Terms</span>
    </div>
</footer>
</body>
</html>
