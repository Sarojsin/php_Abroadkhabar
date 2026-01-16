<?php
    $nepalidate = new App\Http\Controllers\NepalidateController();
    $nepaliprice = App\Models\Nepaliprice::first();
    $provancecat = App\Models\Category::where('slag','province')->where('status','active')->first();
    $videos = App\Models\Video::where('status','active')->latest()->get();
    $cat = App\Models\Category::where('status','active')->orderby('sn','asc')->get();
    $sectionfirst = App\Models\Category::where('status','active')->orderby('sn','asc')->first();
    $sectionsecond = App\Models\Category::where('status','active')->orderby('sn','asc')->skip(1)->first();
    $sectionthird = App\Models\Category::where('status','active')->orderby('sn','asc')->skip(2)->first();
    $sectionfourth = App\Models\Category::where('status','active')->orderby('sn','asc')->skip(3)->first();
    $sectionfifth = App\Models\Category::where('status','active')->orderby('sn','asc')->skip(4)->first();
    $sectionsixth = App\Models\Category::where('status','active')->orderby('sn','asc')->skip(5)->first();
    $sectionseventh = App\Models\Category::where('status','active')->orderby('sn','asc')->skip(7)->first();
    $sectioneight = App\Models\Category::where('status','active')->orderby('sn','asc')->skip(8)->first();
    $sectionnine = App\Models\Category::where('status','active')->orderby('sn','asc')->skip(9)->first();
    $sectionten = App\Models\Category::where('status','active')->orderby('sn','asc')->skip(10)->first();
    $four_posts = App\Models\Post::where('post_status','active')->latest()->take(5)->get();
    $trandingpostrunnings = App\Models\Post::where('post_status','active')
        ->whereMonth('created_at', (now()->month - 1))->orderby('post_view','desc')->latest()->take(3)->get();
    $tajaupdate = App\Models\Post::where('post_status','active')->latest()->take(5)->get();
    $videofirst = App\Models\Video::where('status','active')->skip(1)->orderby('id','desc')->take(3)->get();
    $videosecond = App\Models\Video::where('status','active')->orderby('id','desc')->first();
    $videothird = App\Models\Video::where('status','active')->skip(4)->orderby('id','desc')->take(3)->get();
    $tiktok = App\Models\Tiktok::where('status','active')->orderby('id','desc')->paginate(4);
    use Illuminate\Pagination\Paginator;
    Paginator::useBootstrap();
    $trandingpost = App\Models\Post::where('post_status','active')
        ->whereMonth('created_at', (now()->month - 1))->orderby('post_view','desc')->latest()->take(6)->get();

    $bodylongad = App\Models\Ads::where('adsposition_id','1')->where('status','active')->whereDate('display_to', '>=', now()->setTimezone('Asia/Kathmandu')->format('Y-m-d'))->orderby('sn','asc')->get();
    foreach($bodylongad as $bodylonga){
        $bodylonga->viewcount += 1;
        $bodylonga->save();
    }
    $bodylongads = $bodylongad;

    $bodysidead = App\Models\Ads::where('adsposition_id','3')->where('status','active')->whereDate('display_to', '>=', now()->setTimezone('Asia/Kathmandu')->format('Y-m-d'))->orderby('sn','asc')->get();
    foreach($bodysidead as $bodysidea){
        $bodysidea->viewcount += 1;
        $bodysidea->save();
    }
    $bodysideads = $bodysidead;
    $featuredpost = App\Models\Post::where('post_status','active')->where('is_featured',1)->orderby('id','desc')->limit(5)->get();
?>
    {{--  Category News Section Section Sectionsixth --}}
    <div class="news-row">
        <div class="col-md-12 col-12">
            <div class="misc-news mb-30">
                @isset($sectionsixth)
                <div class="sec-news-title">
                <a href="{{ route('category',  $sectionsixth->slag) }}">
                    <span>
                    {{ $sectionsixth->name }}
                    </span>
                </a>
                </div>
                <div class="misc-news-wrap clearfix">
                <div class="news-row">
                    <?php
                        $sectionsixthnews = $sectionsixth->posts->take(4);
                    ?>
                    @if($sectionsixthnews->count() > 0)
                    @foreach ($sectionsixthnews as $sectionsixthnews)
                    @php
                        $date = $nepalidate->get_nepali_date($sectionsixthnews->created_at->setTimezone('Asia/Kathmandu')->format('Y'),
                        $sectionsixthnews->created_at->setTimezone('Asia/Kathmandu')->format('m'),
                        $sectionsixthnews->created_at->setTimezone('Asia/Kathmandu')->format('d'));
                        $dates = $date['d'] . ' ' . $date['M'] . ' ' . $date['y']  ;
                    @endphp
                    <div class="col-md-3 col-12 mb-20">
                    <div class="ms-news-box news-post">
                        <div class="ms-thumb-wrap">
                            <a href="{{ route('newsdetail', $sectionsixthnews->post_slug) }}" class="ms-thumb">
                                <img loading="lazy" class="alignnone size-full lazy" data-src="{{ asset($sectionsixthnews->post_image()) }}" alt="">
                            </a>
                        <div class="ms-term-name">
                            <div class="post-date">
                            <div>
                                <i class="far fa-calendar-alt"></i>
                                <span class="show-nepali-date">
                                    {{ $dates }}
                                </span>
                            </div>
                            </div>
                        </div>
                        </div>
                        <h2 class="news-title text-center p-1">
                            <a href="{{ route('newsdetail', $sectionsixthnews->post_slug) }}"> {!! Str::words($sectionsixthnews->post_title, 8,'....')  !!} </a>
                        </h2>
                    </div>
                    </div>
                    @endforeach
                    @endif
                </div>
                </div>
                @endisset
            </div>
        </div>
    </div>
    {{-- BodyLongAds-6  --}}
    @isset($bodylongads)
    @if($bodylongads->skip(5)->count() > 0)
        <div class="news-row">
            <div class="col-md-12 ads-box">
                <a href="{{ route('adsclickcount', $bodylongads->skip(5)->first()->id) }}" target="_blank">
                    <img class="lazy" data-src="{{ asset($bodylongads->skip(5)->first()->post_image()) }}" alt="">
                </a>
            </div>
        </div>
    @endif
    @endisset
