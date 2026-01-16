@extends('frontend.layouts.hf')


@section('content')
    <?php
    $nepalidate = new App\Http\Controllers\NepalidateController();
    $videos = App\Models\Video::where('status', 'active')
        ->latest()
        ->get();
    $videose = App\Models\Video::where('status', 'active')
        ->latest()
        ->take(4)->get();
    $photo = App\Models\Gallery::where('status', 'active')
        ->latest()
        ->take(6)->get();
    $bodylongad = App\Models\Ads::where('adsposition_id', '1')
        ->where('status', 'active')
        ->whereDate(
            'display_to',
            '>=',
            now()
                ->setTimezone('Asia/Kathmandu')
                ->format('Y-m-d'),
        )
        ->orderby('sn', 'asc')
        ->get();
    foreach ($bodylongad as $bodylonga) {
        $bodylonga->viewcount += 1;
        $bodylonga->save();
    }
    $bodylongads = $bodylongad;
    $headerad = App\Models\Ads::where('adsposition_id', '2')
        ->where('status', 'active')
        ->Orderby('sn', 'asc')
        ->whereDate(
            'display_to',
            '>=',
            now()
                ->setTimezone('Asia/Kathmandu')
                ->format('Y-m-d'),
        )
        ->take(5)
        ->get();
    foreach ($headerad as $headera) {
        $headera->viewcount += 1;
        $headera->save();
    }
    $headerads = $headerad;

    $trandingpostrunnings = App\Models\Post::where('post_status', 'active')
        ->orderby('post_view', 'desc')
        ->latest()
        ->take(3)
        ->get();
    // $trandingpostrunnings = App\Models\Post::where('post_status','active')
    //     ->whereMonth('created_at', (now()->month - 1))->orderby('post_view','desc')->latest()->take(3)->get();
    $sectionfirst = App\Models\Category::where('status', 'active')
        ->orderby('sn', 'asc')
        ->first();
    $sectionsecond = App\Models\Category::where('status', 'active')
        ->orderby('sn', 'asc')
        ->skip(1)
        ->first();
    $sectionthird = App\Models\Category::where('status', 'active')
        ->orderby('sn', 'asc')
        ->skip(2)
        ->first();
    $sectionfourth = App\Models\Category::where('status', 'active')
        ->orderby('sn', 'asc')
        ->skip(3)
        ->first();
    $sectionfifth = App\Models\Category::where('status', 'active')
        ->orderby('sn', 'asc')
        ->skip(4)
        ->first();
    $sectionsixth = App\Models\Category::where('status', 'active')
        ->orderby('sn', 'asc')
        ->skip(5)
        ->first();
    $asthaninirwachan = App\Models\Category::where('status', 'active')
        ->where('sn', '21')
        ->first();
    $sectionseventh = App\Models\Category::where('status', 'active')
        ->orderby('sn', 'asc')
        ->skip(6)
        ->first();
    $sectioneight = App\Models\Category::where('status', 'active')
        ->orderby('sn', 'asc')
        ->skip(7)
        ->first();
    $sectionnine = App\Models\Category::where('status', 'active')
        ->orderby('sn', 'asc')
        ->skip(8)
        ->first();
    $tajaupdate = App\Models\Post::where('post_status', 'active')
        ->latest()
        ->take(5)
        ->get();
    // $trandingpost = App\Models\Post::where('post_status','active')->take(5)->orderby('post_view','desc')->whereDate('created_at', $lastWeek)->get();
    $to = now()->format('Y/m/d');
    $from = \carbon\Carbon::now()
        ->subDays(3888)
        ->format('Y/m/d');
    $trandingpost = App\Models\Post::where('post_status', 'active')
        ->whereBetween('created_at', [$from, $to])
        ->orderby('post_view', 'desc')
        ->take(5)
        ->get();

    // $trandingpostasthaniyanirwachan = App\Models\Post::where('post_status','active')->with('categories')->orderby('id','desc')->take(1)->get();

    $breakingnews = App\Models\Post::where('post_status', 'active')
        ->where('is_featured', '1')
        ->orderby('id', 'desc')
        ->limit(1)
        ->get();

    $trandingpostasthaniyanirwachan = App\Models\Post::where('post_status', 'active')
        ->where('is_featured', '1')
        ->orderby('id', 'desc')
        ->limit(10)
        ->get();

    $four_posts = App\Models\Post::where('post_status', 'active')
        ->latest()
        ->take(5)
        ->get();
    $featuredpost = App\Models\Post::where('post_status', 'active')
        ->orderby('id', 'desc')
        ->limit(5)
        ->get();
    $live = App\Models\Live::where('status', 'active')
        ->orderby('id', 'desc')
        ->limit(5)
        ->get();
    $bodysidead = App\Models\Ads::where('adsposition_id', '3')
        ->where('status', 'active')
        ->whereDate(
            'display_to',
            '>=',
            now()
                ->setTimezone('Asia/Kathmandu')
                ->format('Y-m-d'),
        )
        ->orderby('sn', 'asc')
        ->get();
    foreach ($bodysidead as $bodysidea) {
        $bodysidea->viewcount += 1;
        $bodysidea->save();
    }
    $bodysideads = $bodysidead;

    $popupad = App\Models\Ads::where('adsposition_id', '5')
        ->where('status', 'active')
        ->whereDate(
            'display_to',
            '>=',
            now()
                ->setTimezone('Asia/Kathmandu')
                ->format('Y-m-d'),
        )
        ->first();
    if ($popupad != null) {
        $popupad->viewcount += 1;
        $popupad->save();
    }
    $popupads = $popupad;

    ?>

    <section class="body-content">
        <div class="news-bucket bg-white">

            <!-- @isset($headerads)
                @if ($headerads->skip(2)->count() > 0)
                    <div class="news-row" style="padding-top: 3px;">
                        <div class="trending-wrap">
                            <ul class="trend-ul">
                                <li class="trend-title" style="width: 100%; height:auto">
                                    <a href="{{ $headerads->skip(2)->first()->url }}" target="_blank">
                                        <img class="" src="{{ asset($headerads->skip(2)->first()->post_image()) }}"
                                            alt="" width="100%">
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </div>
                @endif
            @endisset -->
            {{-- Live Video --}}
            @isset($live)
                @if ($live->count() > 0)
                    <div class="news-row">
                        <div class="col-md-12"><br>
                            <div class="big-news">
                                <div class="center-title">
                                    <span class="title-line-left"></span>
                                    <a href="#">
                                    </a>
                                    <h4 class="style-01 samanaheader"><a href="#">
                                        </a>
                                        <ul class="post-categories"><a href="#">
                                            </a>
                                            <li><a href="#"></a><a href="" rel="category">
                                                    Live Video
                                                </a></li>
                                        </ul>
                                    </h4>
                                    <span class="title-line-right"></span>
                                </div>
                                @if ($live != null)
                                    @foreach ($live as $livevideo)
                                        <div class="big-news-wrap clearfix livevideo">
                                            <a href="">
                                                {!! $livevideo->link !!}
                                            </a>
                                        </div>
                                        <hr>
                                    @endforeach
                                @endif
                            </div>
                        </div>
                    </div>
                @endif
            @endisset
            {{-- Body Long Ads-1 --}}
            @isset($bodylongads)
                @if ($bodylongads->count() > 0)
                    <div class="news-row">
                        <div class="col-md-12 ads-box pt-1">
                            <a href="{{ route('adsclickcount', $bodylongads->first()->id) }}" target="_blank">
                                <img class="" src="{{ asset($bodylongads->first()->post_image()) }}" alt="">
                            </a>
                        </div>
                    </div>
                @endif
            @endisset
            {{-- Breaking News Top News Section --}}
            @if ($breakingnews != null)
                @foreach ($breakingnews as $breakingnewsall)
                    <div class="news-row">
                        <div class="col-md-12">
                            <div class="big-news">
                                {{-- <div class="center-title">
                                    <span class="title-line-left"></span>
                                    <h4 class="style-01 samanaheader"><a href="#">
                                            <ul class="post-categories"><a href="#">
                                                    <li><a href="" rel="category">
                                                            BREAKING NEWS
                                                        </a>
                                                    </li>
                                            </ul>
                                    </h4>
                                    <span class="title-line-right"></span>
                                </div> --}}
                                <div class="big-news-wrap clearfix">
                                    <h4 class="pt-1 pb-1">
                                    </h4>
                                    <h2>
                                        <a href="{{ route('newsdetail', $breakingnewsall->post_slug) }}">
                                            {{ $breakingnewsall->post_title }}
                                        </a>
                                    </h2>
                                    @php
                                        if ($breakingnewsall->created_at != null) {
                                            $date = $nepalidate->get_nepali_date($breakingnewsall->created_at->format('Y'), $breakingnewsall->created_at->format('m'), $breakingnewsall->created_at->format('d'));
                                            $dates = $date['d'] . ' ' . $date['M'] . ' ' . $date['y'] . ', ' . $date['l'];
                                            $time = $nepalidate->convert_number($breakingnewsall->created_at->format('h')) . ':' . $nepalidate->convert_number($breakingnewsall->created_at->format('i'));
                                        } else {
                                            $date = '';
                                            $time = '';
                                        }
                                    @endphp
                                    {{-- <div class="post-date pb-3">
                                        <div>
                                            <i class="far fa-calendar-alt"></i>
                                            <span class="show-nepali-date">
                                                <span class="cn-sm-text my-auto"> {{ $dates }} </span>
                                            </span>
                                        </div>
                                    </div> --}}
                                    <div class="clearfix big-news-wrap-thumbnel" style="display: block !important">
                                        <p>
                                            <a href="{{ route('newsdetail', $breakingnewsall->post_slug) }}">
                                                <img loading="" class="alignnone size-full"
                                                    src="{{ asset($breakingnewsall->post_image()) }}" alt=""
                                                    style="width: 100% !important">
                                            </a>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                @endforeach
            @endif
            {{-- BodyLongAds-2 --}}
            @isset($bodylongads)
                @if ($bodylongads->skip(1)->count() > 0)
                    <div class="news-row">
                        <div class="col-md-12 ads-box pt-2">
                            <a href="{{ route('adsclickcount', $bodylongads->skip(1)->first()->id) }}" target="_blank">
                                <img class="" src="{{ asset($bodylongads->skip(1)->first()->post_image()) }}"
                                    alt="">
                            </a>
                        </div>
                    </div>
                @endif
            @endisset
            {{--  Category News Section Section Latest --}}
            <section class="bk_section1">
                <div class="news-row">
                    <?php
                        $tajaupdatefirst = App\Models\Post::where('post_status', 'active')->orderby('id','desc')->first();
                        $tajaupdatesecond = App\Models\Post::where('post_status', 'active')->orderby('id','desc')->skip(1)->first();
                        $tajaupdatethirds = App\Models\Post::where('post_status', 'active')->orderby('id','desc')->limit(3)->skip(2)->get();
                    ?>
                    <div class="col-md-8 col-sm-12 col-12 left-column">
                        <div class="overlay-news o-news news-position-relative">
                            @isset($tajaupdatefirst)
                            <a href="{{ route('newsdetail', $tajaupdatefirst->post_slug) }}">
                                <img src="{{ asset($tajaupdatefirst->post_image()) }}"
                                    alt="" title="">
                            </a>
                            <div class="overlay-news-content">
                                <h3 class="title">
                                    <a href="{{ route('newsdetail', $tajaupdatefirst->post_slug) }}">
                                        {!! Str::words($tajaupdatefirst->post_title, 8,'....')  !!}
                                    </a>
                                </h3>
                            </div>
                            @endisset
                        </div>
                    </div>
                    <div class="col-md-4 col-12 col-sm-12 right-column">
                        <div class="overlay-news o-news news-position-relative">
                            @isset($tajaupdatesecond)
                            <a href="{{ route('newsdetail', $tajaupdatesecond->post_slug) }}">
                                <img src="{{ asset($tajaupdatesecond->post_image()) }}"
                                    alt="" title="">
                            </a>
                            <div class="overlay-news-content">
                                <h3 class="title">
                                    <a href="{{ route('newsdetail', $tajaupdatesecond->post_slug) }}">
                                        {!! Str::words($tajaupdatesecond->post_title, 8,'....')  !!}
                                    </a>
                                </h3>
                            </div>
                            @endisset
                        </div>
                        <ul class="subpar-content">
                            @isset($tajaupdatethirds)
                            @foreach ($tajaupdatethirds as $tajaupdatethird)
                            <li style="cursor: pointer;margin: 0 0;width:100% !important">
                                <a href="{{ route('newsdetail', $tajaupdatethird->post_slug) }}">
                                </a>
                                <div id="special-card-right"><a
                                        href="{{ route('newsdetail', $tajaupdatethird->post_slug) }}">
                                        <div id="special-card-img">
                                            <img class=""
                                                src="{{ asset($tajaupdatethird->post_image()) }}"
                                                alt="" style="max-width: 100%; height: 100%; object-fit: fill;">
                                        </div>
                                    </a>
                                    <div id="special-card-paragraph"><a
                                            href="{{ route('newsdetail', $tajaupdatethird->post_slug) }}">
                                        </a><a class="cumname" href="{{ route('newsdetail', $tajaupdatethird->post_slug) }}"
                                            style="font-weight: 600;color: #010101;font-size: 18px;">
                                             {!! Str::words($tajaupdatethird->post_title, 8,'....')  !!}</a>
                                    </div>
                                </div>
                            </li>
                            @endforeach
                            @endisset
                        </ul>
                    </div>

                </div>
            </section>
            {{-- BodyLongAds-3 --}}
            @isset($bodylongads)
                @if ($bodylongads->skip(2)->count() > 0)
                    <div class="news-row pt-2">
                        <div class="col-md-12 ads-box">
                            <a href="{{ route('adsclickcount', $bodylongads->skip(2)->first()->id) }}" target="_blank">
                                <img class="" src="{{ asset($bodylongads->skip(2)->first()->post_image()) }}"
                                    alt="">
                            </a>
                        </div>
                    </div>
                @endif
            @endisset
            {{--  Category News Section Section First --}}
            <section class="bk_section2 bk_wrap">
                @isset($sectionfirst)
                <span class="news-cat">
                    <span class="cat-name">{{ $sectionfirst->name }}</span>
                    <a class="all" href="{{ $sectionfirst->slag }}">
                        more
                    </a>
                </span>
                <div class="news-row">
                    <div class="col-md-8 col-sm-12 col-12">
                        <div class="news-row">
                            <?php
                                $sectionfirstnewsfirst = $sectionfirst->posts()->latest()->limit(2)->get();
                                $sectionfirstnewsother = $sectionfirst->posts()->latest()->limit(6)->skip(2)->get();
                            ?>
                            @isset($sectionfirstnewsfirst)
                            @foreach ($sectionfirstnewsfirst as $sectionfirstnewss)
                            <div class="col-md-6 col-sm-12 col-12 mpad-zero mb-4">
                                <div class="overlay-news img-vertical politics-block news-position-relative">
                                    <a href="{{ route('newsdetail', $sectionfirstnewss->post_slug) }}">
                                        <img src="{{ asset($sectionfirstnewss->post_image()) }}"
                                            alt="" title="">
                                    </a>
                                    <div class="overlay-news-content">
                                        <h3 class="title">
                                            <a href="{{ route('newsdetail', $sectionfirstnewss->post_slug) }}">
                                                {!! Str::words($sectionfirstnewss->post_title, 10,'....')  !!}
                                            </a>
                                        </h3>
                                    </div>
                                </div>
                            </div>
                            @endforeach
                            @endisset
                        </div>

                        <ul class="subpar-content">
                            @isset($sectionfirstnewsother)
                            @foreach ($sectionfirstnewsother as $sectionfirstnewslist)
                            <li style="cursor: pointer;margin-top: 15px;">
                                <div id="special-card-right"><a
                                        href="{{ route('newsdetail', $sectionfirstnewslist->post_slug) }}">
                                        <div id="special-card-img">
                                            <img class=""
                                                src="{{ asset($sectionfirstnewslist->post_image()) }}"
                                                alt="" style="max-width: 100%; height: 100%; object-fit: fill;">
                                        </div>
                                    </a>
                                    <div id="special-card-paragraph"><a class="cumname"
                                            href="{{ route('newsdetail', $sectionfirstnewslist->post_slug) }}"
                                            style="font-weight: 600;color: #010101;font-size: 18px;">
                                            {!! Str::words($sectionfirstnewslist->post_title, 8,'....')  !!}</a>
                                    </div>
                                </div>
                            </li>
                            @endforeach
                            @endisset
                        </ul>
                    </div>

                    <div class="col-md-4 col-sm-12 col-12">
                        {{-- BodySideAds-1  --}}
                        @isset($bodysideads)
                        @if($bodysideads->count() > 0)
                            <div class="ads-box">
                                <a href="{{ route('adsclickcount', $bodysideads->first()->id) }}" target="_blank">
                                    <img class="" src="{{ asset($bodysideads->first()->post_image()) }}" alt="">
                                </a>
                            </div>
                        @endif
                        @endisset
                        {{-- BodySideAds-2  --}}
                        @isset($bodysideads)
                        @if($bodysideads->skip(1)->count() > 0)
                            <div class="ads-box">
                                <a href="{{ route('adsclickcount', $bodysideads->skip(1)->first()->id) }}" target="_blank">
                                    <img class="" src="{{ asset($bodysideads->skip(1)->first()->post_image()) }}" alt="">
                                </a>
                            </div>
                        @endif
                        @endisset
                    </div>
                </div>
                @endisset
            </section>
            {{-- BodyLongAds-4 --}}
            @isset($bodylongads)
                @if ($bodylongads->skip(3)->count() > 0)
                    <div class="news-row">
                        <div class="col-md-12 ads-box">
                            <a href="{{ route('adsclickcount', $bodylongads->skip(3)->first()->id) }}" target="_blank">
                                <img class="" src="{{ asset($bodylongads->skip(3)->first()->post_image()) }}"
                                    alt="">
                            </a>
                        </div>
                    </div>
                @endif
            @endisset
            {{--  Category News Section Section Seoond --}}
            {{-- BodyLongAds-5 --}}
            @isset($bodylongads)
                @if ($bodylongads->skip(4)->count() > 0)
                    <div class="news-row">
                        <div class="col-md-12 ads-box">
                            <a href="{{ route('adsclickcount', $bodylongads->skip(4)->first()->id) }}" target="_blank">
                                <img class="" src="{{ asset($bodylongads->skip(4)->first()->post_image()) }}"
                                    alt="">
                            </a>
                        </div>
                    </div>
                @endif
            @endisset
            {{-- BodyLongAds-6 --}}
            @isset($bodylongads)
                @if ($bodylongads->skip(5)->count() > 0)
                    <div class="news-row">
                        <div class="col-md-12 ads-box">
                            <a href="{{ route('adsclickcount', $bodylongads->skip(5)->first()->id) }}" target="_blank">
                                <img class="" src="{{ asset($bodylongads->skip(5)->first()->post_image()) }}"
                                    alt="">
                            </a>
                        </div>
                    </div>
                @endif
            @endisset
            {{--  Category News Section Section Five --}}
            {{-- BodyLongAds-7 --}}
            @isset($bodylongads)
                @if ($bodylongads->skip(6)->count() > 0)
                    <div class="news-row">
                        <div class="col-md-12 ads-box">
                            <a href="{{ route('adsclickcount', $bodylongads->skip(6)->first()->id) }}" target="_blank">
                                <img class="" src="{{ asset($bodylongads->skip(6)->first()->post_image()) }}"
                                    alt="">
                            </a>
                        </div>
                    </div>
                @endif
            @endisset
            {{-- BodyLongAds-8 --}}
            @isset($bodylongads)
                @if ($bodylongads->skip(7)->count() > 0)
                    <div class="news-row">
                        <div class="col-md-12 ads-box">
                            <a href="{{ route('adsclickcount', $bodylongads->skip(7)->first()->id) }}" target="_blank">
                                <img class="" src="{{ asset($bodylongads->skip(7)->first()->post_image()) }}"
                                    alt="">
                            </a>
                        </div>
                    </div>
                @endif
            @endisset
            {{-- BodyLongAds-9 --}}
            @isset($bodylongads)
                @if ($bodylongads->skip(8)->count() > 0)
                    <div class="news-row">
                        <div class="col-md-12 ads-box">
                            <a href="{{ route('adsclickcount', $bodylongads->skip(8)->first()->id) }}" target="_blank">
                                <img class="" src="{{ asset($bodylongads->skip(8)->first()->post_image()) }}"
                                    alt="">
                            </a>
                        </div>
                    </div>
                @endif
            @endisset
            {{-- BodyLongAds-10 --}}
            <!-- @isset($bodylongads)
                @if ($bodylongads->skip(9)->count() > 0)
                    <div class="news-row">
                        <div class="col-md-12 ads-box">
                            <a href="{{ route('adsclickcount', $bodylongads->skip(9)->first()->id) }}" target="_blank">
                                <img class="" src="{{ asset($bodylongads->skip(9)->first()->post_image()) }}"
                                    alt="">
                            </a>
                        </div>
                    </div>
                @endif
            @endisset -->
            {{-- Tiktok Video --}}
            <!--<div id="videodata">-->
            <!--</div>-->
</section>
@endsection

@section('scripts')
<link rel="stylesheet" href="{{ url('https://cdnjs.cloudflare.com/ajax/libs/slick-carousel/1.5.5/slick.min.css') }}">


<script src="{{ url('https://cdnjs.cloudflare.com/ajax/libs/slick-carousel/1.5.5/slick.min.js') }}"></script>

<script>
    $(window).on('load', function() {
        setTimeout(function() {
            $.ajax({
                type: "get",
                url: "{{ route('videodata') }}",
                success: function(response) {
                    $('#videodata').append(response);
                }
            });
        }, 1);
    });

    $('.responsive').slick({
        dots: true,
        prevArrow: $('.prev'),
        nextArrow: $('.next'),
        infinite: true,
        speed: 300,
        slidesToShow: 4,
        slidesToScroll: 1,
        responsive: [{
            breakpoint: 1024,
            settings: {
                slidesToShow: 3,
                slidesToScroll: 1,
                infinite: true,
                dots: true
            }
        }, {
            breakpoint: 600,
            settings: {
                slidesToShow: 1,
                slidesToScroll: 1
            }
        }, {
            breakpoint: 480,
            settings: {
                slidesToShow: 1,
                slidesToScroll: 1
            }
        }]
    });
</script>
@endsection



















