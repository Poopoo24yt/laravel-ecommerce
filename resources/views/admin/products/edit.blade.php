@extends('layouts.app')
@section('title', 'Edit book')
@section('content')
<section class="wrap section">
    <p class="eyebrow">Admin</p><h2>Edit “{{ $product->name }}”</h2>
    <form method="POST" action="{{ route('admin.products.update', $product) }}" enctype="multipart/form-data" class="admin-form">
        @csrf @method('PUT')
        @include('admin.products._form')
    </form>
</section>
@endsection
