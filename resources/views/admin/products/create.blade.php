@extends('layouts.app')
@section('title', 'Add book')
@section('content')
<section class="wrap section">
    <p class="eyebrow">Admin</p><h2>Add a book</h2>
    <form method="POST" action="{{ route('admin.products.store') }}" enctype="multipart/form-data" class="admin-form">
        @csrf
        @include('admin.products._form')
    </form>
</section>
@endsection
