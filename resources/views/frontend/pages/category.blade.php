@extends('frontend.layouts.hf')
@section('content')

@php
    use Illuminate\Pagination\Paginator;
    $nepalidate = new App\Http\Controllers\NepalidateController();

    /* -------------------- BODY LONG ADS -------------------- */
    $bodylongads = App\Models\Ads::where('adsposition_id', 1)
        ->where('status', 'active')
        ->orderBy('sn', 'asc')
        ->get();

    foreach($bodylongads as $ad){
        $ad->increment('viewcount');
    }

    /* -------------------- BODY SIDE ADS -------------------- */
    $bodysideads = App\Models\Ads::where('adsposition_id', 3)
        ->where('status', 'active')
        ->whereDate('display_to', '>=', now('Asia/Kathmandu')->format('Y-m-d'))
        ->orderBy('sn', 'asc')
        ->get();

    foreach($bodysideads as $ad){
        $ad->increment('viewcount');
    }

    /* -------------------- LATEST POSTS -------------------- */
    $tajaupdate = App\Models\Post::where('post_status', 'active')
        ->latest()
        ->take(5)
        ->get();

    /* -------------------- TRENDING POSTS -------------------- */
    $from = now()->subDays(300)->format('Y/m/d');
    $to   = now()->format('Y/m/d');

    $trandingpost = App\Models\Post::where('post_status', 'active')
        ->whereBetween('created_at', [$from, $to])
        ->orderBy('post_view', 'desc')
        ->take(5)
        ->get();

    /* -------------------- CATEGORY -------------------- */
    $category = App\Models\Category::where('slag', $slag)->firstOrFail();
    $title    = $category->name;

    $postdetail = $category->posts()->orderBy('id', 'asc')->first();
    $postlist   = $category->posts()->orderBy('id', 'desc')->paginate(12);

    Paginator::useBootstrap();

    /* -------------------- POPUP ADS -------------------- */
    $popupads = App\Models\Ads::where('adsposition_id', 19)
        ->where('status', 'active')
        ->whereDate('display_to', '>=', now('Asia/Kathmandu')->format('Y-m-d'))
        ->first();

    if($popupads){
        $popupads->increment('viewcount');
    }
@endphp


<section class="body-content">
    <div class="news-bucket bg-white">
        <div class="news-row pt-2">

            @isset($postdetail)
            <div class="col-12 p-0">

                {{-- -------------------- POST HEADER -------------------- --}}
                <div class="entry-header clearfix">
                    <div class="news-header">
                        <h1 class="entry-title">{{ $postdetail->post_title }}</h1>

                        {{-- POST TAGS --}}
                        @php $tags = json_decode($postdetail->post_tags, true); @endphp

                        @if (!empty($tags))
                            <div class="news-tags mt-3">
                                @foreach ($tags as $tag)
                                    @if (!empty($tag['value']))
                                        <a href="#{{ Str::slug($tag['value'], '-') }}" 
                                           class="badge badge-primary mr-2"
                                           style="text-decoration:none; font-size:14px; padding:6px 10px; background:#0056b3; color:#fff; border-radius:20px;margin: 5px;">
                                            {{ ucfirst($tag['value']) }}
                                        </a>
                                    @endif
                                @endforeach
                            </div>
                        @endif

                    </div>

                    {{-- AUTHOR + DATE --}}
                    <div class="post-header">
                        <div class="news-row">

                            <div class="col-md-6">
                                <span class="posted-on-nepali d-flex">

                                    <div class="post-user d-flex">
                                        <span class="show-nepali-date pt-2">
                                            {{ $postdetail->Authorname->name ?? '' }}
                                        </span>
                                    </div>

                                    <div class="post-date ml-3">
                                        <i class="fas fa-history"></i>
                                        <span class="show-date">
                                            {{ $postdetail->created_at->format('F d, Y') }}
                                        </span>
                                    </div>

                                </span>
                            </div>

                            <div class="col-md-6">
                                <div class="sharethis-inline-share-buttons"></div>
                            </div>

                        </div>
                    </div>
                </div>


                {{-- -------------------- POST CONTENT SECTION -------------------- --}}
                <div class="entry-content">
                    <div class="news-row">

                        {{-- MAIN CONTENT LEFT --}}
                        <div class="col-md-8 col-12">
                
                            {{-- POST IMAGE --}}
                            <div class="entry-content-image pk-detail-img p-0">
                                <img src="{{ asset($postdetail->post_image()) }}"
                                     alt="{{ $postdetail->post_image_alt() }}"
                                     style="width:100%; object-fit:cover;">
                            </div>
                                {{-- TAG ANCHORS (Only Once) --}}
                                @if (!empty($tags))
                                    @foreach ($tags as $tag)
                                        <div id="{{ Str::slug($tag['value'], '-') }}"></div>
                                    @endforeach
                                @endif
                
                            {{-- CONTENT + INLINE ADS --}}
                            @php
                                $content = explode('</p>', $postdetail->post_content);
                                $inlineAds = App\Models\Ads::where('adsposition_id', 13)
                                    ->whereDate('display_to', '>=', now('Asia/Kathmandu')->format('Y-m-d'))
                                    ->orderBy('sn', 'asc')
                                    ->take(12)
                                    ->get();
                        
                                foreach($inlineAds as $ad){
                                    $ad->increment('viewcount');
                                }
                        
                                $i = 0;
                            @endphp
                
                            @foreach ($content as $key => $paragraph)
                                {!! $paragraph . '</p>' !!}
                        
                                @if ($key % 2 == 0 && isset($inlineAds[$i]))
                                    <a href="{{ route('adsclickcount', $inlineAds[$i]->id) }}" target="_blank">
                                        <div class="ads-box">
                                            <img class="lazy" src="/{{ $inlineAds[$i]->post_image() }}" alt="">
                                        </div>
                                    </a>
                                    @php $i++; @endphp
                                @endif
                            @endforeach
                
                        </div>


                        {{-- -------------------- RIGHT SIDEBAR -------------------- --}}
                        <div class="col-md-4 col-12">

                            {{-- RELATED POSTS LIST --}}
                            <ul>
                                @foreach ($postlist as $post)
                                    <li class="my-2">
                                        <div class="news-post deco-left clearfix">

                                            <a href="{{ route('newsdetail', $post->post_slug) }}">
                                                <div class="thumb Float-Left">
                                                    <img src="{{ asset($post->post_image()) }}"
                                                         alt="{{ $post->post_image_alt() }}">
                                                </div>
                                            </a>

                                            <h2 class="news-title">
                                                <a href="{{ route('newsdetail', $post->post_slug) }}">
                                                    {!! Str::words($post->post_title, 15, '....') !!}
                                                </a>
                                            </h2>

                                            <div class="post-date">
                                                <i class="far fa-calendar-alt"></i>
                                                <span>{{ $post->created_at->format('F d, Y') }}</span>
                                            </div>

                                        </div>
                                    </li>
                                @endforeach
                            </ul>

                            {{ $postlist->links() }}

                            {{-- SIDE ADS LOOP --}}
                            @foreach($bodysideads as $ad)
                                <div class="ads-box my-3">
                                    <a href="{{ route('adsclickcount', $ad->id) }}" target="_blank">
                                        <img class="lazy" src="{{ asset($ad->post_image()) }}" alt="">
                                    </a>
                                </div>
                            @endforeach

                        </div>

                    </div>
                </div>

            </div>
            @endisset

        </div>
    </div>
</section>

@endsection
