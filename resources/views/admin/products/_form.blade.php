@if ($errors->any())
<div class="errors"><strong>Please fix the following:</strong>
    <ul>@foreach ($errors->all() as $e)<li>{{ $e }}</li>@endforeach</ul>
</div>
@endif

<div class="form-grid">
    <div class="form-col">
        <label>Title *<input type="text" name="name" value="{{ old('name', $product->name) }}" required></label>
        <label>Author *<input type="text" name="author" value="{{ old('author', $product->author) }}" required></label>
        <label>Genre *
            <select name="category_id" required>
                <option value="" disabled @selected(! old('category_id', $product->category_id))>Choose a genre</option>
                @foreach ($categories as $c)
                <option value="{{ $c->id }}" @selected(old('category_id', $product->category_id) == $c->id)>{{ $c->name }}</option>
                @endforeach
            </select>
        </label>
        <div class="two">
            <label>Price (₱) *<input type="number" step="0.01" min="0" name="price" value="{{ old('price', $product->price) }}" required></label>
            <label>Stock *<input type="number" min="0" name="stock" value="{{ old('stock', $product->stock) }}" required></label>
        </div>
        <div class="two">
            <label>Format *
                <select name="format">
                    @foreach (['Paperback', 'Hardcover', 'eBook', 'Audiobook'] as $f)
                    <option @selected(old('format', $product->format) === $f)>{{ $f }}</option>
                    @endforeach
                </select>
            </label>
            <label>Pages<input type="number" min="1" name="pages" value="{{ old('pages', $product->pages) }}"></label>
        </div>
        <div class="two">
            <label>ISBN<input type="text" name="isbn" value="{{ old('isbn', $product->isbn) }}"></label>
            <label>Badge
                <select name="badge">
                    <option value="">None</option>
                    @foreach (['Bestseller', 'New arrival'] as $b)
                    <option @selected(old('badge', $product->badge) === $b)>{{ $b }}</option>
                    @endforeach
                </select>
            </label>
        </div>
        <label>Description<textarea name="description" rows="6">{{ old('description', $product->description) }}</textarea></label>
    </div>

    <div class="form-col">
        <label>Cover image {{ $product->exists ? '(leave empty to keep current)' : '*' }}
            <input type="file" name="image" accept="image/png,image/jpeg,image/webp" onchange="preview(this)" {{ $product->exists ? '' : 'required' }}>
        </label>
        <div class="preview">
            <img id="preview" src="{{ $product->image_url }}" alt="" style="{{ $product->image_url ? '' : 'display:none' }}">
            <div class="noimg" id="noimg" style="{{ $product->image_url ? 'display:none' : '' }}">Image preview</div>
        </div>
        <p class="small muted">JPG, PNG or WEBP · max 4 MB</p>
    </div>
</div>

<div class="form-actions">
    <button class="btn">{{ $product->exists ? 'Save changes' : 'Add book' }}</button>
    <a href="{{ route('admin.products.index') }}" class="btn btn--ghost">Cancel</a>

    @unless ($product->exists)
    <button class="btn btn--ghost" name="another" value="1">Save &amp; add another</button>
    @endunless
</div>

<script>
function preview(i){const f=i.files[0];if(!f)return;const p=document.getElementById('preview');p.src=URL.createObjectURL(f);p.style.display='block';document.getElementById('noimg').style.display='none';}

// Paste an image (Ctrl+V) straight into the cover field
document.addEventListener('paste', function (e) {
    const input = document.querySelector('input[name="image"]');
    if (!input || !e.clipboardData) return;

    for (const item of e.clipboardData.items) {
        if (item.kind === 'file' && item.type.startsWith('image/')) {
            const ext  = item.type === 'image/jpeg' ? 'jpg' : item.type.split('/')[1];
            const file = new File([item.getAsFile()], 'pasted-cover.' + ext, { type: item.type });
            const dt   = new DataTransfer();
            dt.items.add(file);
            input.files = dt.files;   // also satisfies the "required" check
            preview(input);
            e.preventDefault();
            break;
        }
    }
});
</script>