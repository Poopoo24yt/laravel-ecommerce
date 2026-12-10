@if ($paginator->hasPages())
<div class="pager">
    @if ($paginator->onFirstPage()) <span class="muted">← Previous</span>
    @else <a href="{{ $paginator->previousPageUrl() }}">← Previous</a> @endif
    <span class="small muted">Page {{ $paginator->currentPage() }} of {{ $paginator->lastPage() }}</span>
    @if ($paginator->hasMorePages()) <a href="{{ $paginator->nextPageUrl() }}">Next →</a>
    @else <span class="muted">Next →</span> @endif
</div>
@endif
