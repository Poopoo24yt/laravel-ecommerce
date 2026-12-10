@props(['name', 'size' => 24])
<svg width="{{ $size }}" height="{{ $size }}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" {{ $attributes }}>
@switch($name)
    @case('search')  <circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/> @break
    @case('user')    <circle cx="12" cy="8" r="4"/><path d="M4 21c0-4 3.6-7 8-7s8 3 8 7"/> @break
    @case('bag')     <path d="M5 8h14l-1 12H6L5 8Z"/><path d="M9 8V6a3 3 0 0 1 6 0v2"/> @break
    @case('plus')    <path d="M12 5v14M5 12h14"/> @break
    @case('arrow')   <path d="M5 12h14M13 6l6 6-6 6"/> @break
    @case('check')   <path d="m5 12 5 5 9-10"/> @break
    @case('down')    <path d="m6 9 6 6 6-6"/> @break
    @case('up')      <path d="m6 15 6-6 6 6"/> @break
    @case('truck')   <path d="M3 6h11v10H3zM14 9h4l3 3v4h-7"/><circle cx="7" cy="18" r="2"/><circle cx="17" cy="18" r="2"/> @break
    @case('return')  <path d="M4 12a8 8 0 1 0 3-6.2M4 4v4h4"/> @break
    @case('shield')  <path d="M12 3 5 6v6c0 4.5 3 7.5 7 9 4-1.5 7-4.5 7-9V6l-7-3Z"/><path d="m9 12 2 2 4-4"/> @break
    @case('book')    <path d="M5 4h10a3 3 0 0 1 3 3v13H8a3 3 0 0 1-3-3V4Z"/><path d="M5 17a3 3 0 0 1 3-3h10"/> @break
@endswitch
</svg>
