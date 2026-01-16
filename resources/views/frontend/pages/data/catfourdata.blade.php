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

      {{--  Category News Section Section Fourth and Fifth --}}
      <div class="news-row">
        @isset($sectionfourth)
        <div class="col-md-8 col-12">
          <div class="up-news mb-30 clearfix">
            <div class="sec-news-title">
                <a href="{{ route('category',  $sectionfourth->slag) }}">
                  <span>
                  {{ $sectionfourth->name }}
                  </span>
                </a>
              <div class="sec-cats">
                <ul>
                    <?php
                        $sectionfourthsubcat = $sectionfourth->sub_category()->where('status','active')->orderby('id','asc')->get();
                    ?>
                    @isset($sectionfourthsubcat)
                        @foreach ($sectionfourthsubcat as $sectionfourthsubcats)
                        <li>
                        <a href="{{ route('category', $sectionfourthsubcats->slag) }}"> {{ $sectionfourthsubcats->name }} </a>
                        </li>
                        @endforeach
                    @endisset
                </ul>
              </div>
            </div>
            <?php
                $sectionfourthnews = $sectionfourth->posts()->orderby('id','desc')->take(2)->get();
                $sectionfourthnewsforlist = $sectionfourth->posts()->orderby('id','desc')->skip(2)->take(6)->get();
            ?>
            <div class="news-row news-row-formobile" style="margin: 0 -15px;">
              <div class="col-md-6 col-12">
                @isset($sectionfourthnews)
                @if($sectionfourthnews->count() > 0)
                @foreach ($sectionfourthnews as $sectionfourthnewstwo)
                @php
                    $date = $nepalidate->get_nepali_date($sectionfourthnewstwo->created_at->setTimezone('Asia/Kathmandu')->format('Y'),
                    $sectionfourthnewstwo->created_at->setTimezone('Asia/Kathmandu')->format('m'),
                    $sectionfourthnewstwo->created_at->setTimezone('Asia/Kathmandu')->format('d'));
                    $dates = $date['d'] . ' ' . $date['M'] . ' ' . $date['y']  ;
                @endphp
                <div class="top-box-news2">
                  <div class="news-type1">
                    <a href="{{ route('newsdetail', $sectionfourthnewstwo->post_slug) }}" class="news-item">
                      <div class="news-item-thumbnail">
                        <img data-src="{{ asset($sectionfourthnewstwo->post_image()) }}" alt="" title="" class="lazy">
                      </div>
                      <div class="news-item-content2">
                        <h6>
                            <a href="{{ route('newsdetail', $sectionfourthnewstwo->post_slug) }}"> {!! Str::words($sectionfourthnewstwo->post_title, 10,'....')  !!} </a>
                        </h6>
                      </div>
                    </a>
                  </div>
                </div>
                @endforeach
                @endif
                @endisset
              </div>
              <div class="col-md-6 col-12">
                <ul class="parent-content">
                    @if($sectionfourthnewsforlist->count() > 0)
                    @foreach ($sectionfourthnewsforlist as $sectionfourthnewslist)
                    @php
                        $date = $nepalidate->get_nepali_date($sectionfourthnewslist->created_at->setTimezone('Asia/Kathmandu')->format('Y'),
                        $sectionfourthnewslist->created_at->setTimezone('Asia/Kathmandu')->format('m'),
                        $sectionfourthnewslist->created_at->setTimezone('Asia/Kathmandu')->format('d'));
                        $dates = $date['d'] . ' ' . $date['M'] . ' ' . $date['y']  ;
                    @endphp
                  <li style="cursor: pointer;">
                    <a href="{{ route('newsdetail', $sectionfourthnewslist->post_title) }}">
                      <div id="special-card-right">
                        <div id="special-card-img">
                          <img class="lazy" data-src="{{ asset($sectionfourthnewslist->post_image()) }}" alt=""
                            style="max-width: 100%; height: 100%; object-fit: fill; border-radius: 5px;">
                        </div>
                        <div id="special-card-paragraph">
                            <a class="cumname" href="{{ route('newsdetail', $sectionfourthnewslist->post_slug) }}" style="color: black;font-weight:600"> {!! Str::words($sectionfourthnewslist->post_title, 8,'....')  !!} </a>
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
                    </a>
                  </li>
                    @endforeach
                    @endisset
                </ul>
              </div>
            </div>
          </div>
        </div>
        <div class="col-md-4 col-12">
            @isset($sectionfifth)
          <div class="up-news mb-30 clearfix">
            <div class="sec-news-title">
                <a href="{{ route('category',  $sectionfifth->slag) }}">
                  <span>
                  {{ $sectionfifth->name }}
                  </span>
                </a>
            </div>
            <div class="misc-news-wrap clearfix">
              <div class="ms-news-left">
                <?php
                    $sectionfifthnews = $sectionfifth->posts()->orderby('id','desc')->first();
                    $sectionfifthnewss = $sectionfifth->posts()->orderby('id','desc')->skip(1)->take(3)->get();
                ?>
                @if($sectionfifthnews != null)
                @php
                    $date = $nepalidate->get_nepali_date($sectionfifthnews->created_at->setTimezone('Asia/Kathmandu')->format('Y'),
                    $sectionfifthnews->created_at->setTimezone('Asia/Kathmandu')->format('m'),
                    $sectionfifthnews->created_at->setTimezone('Asia/Kathmandu')->format('d'));
                    $dates = $date['d'] . ' ' . $date['M'] . ' ' . $date['y']  ;
                @endphp
                <div class="news-post">
                  <div class="basic-thumb">
                    <a href="{{ route('newsdetail', $sectionfifthnews->post_slug) }}">
                        <img loading="lazy" class="alignnone size-full lazy" data-src="{{ asset($sectionfifthnews->post_image()) }}" alt="">
                    </a>
                  </div>
                  <h2 class="news-title p-2">
                    <a href="{{ route('newsdetail', $sectionfifthnews->post_slug) }}"> {!! Str::words($sectionfifthnews->post_title, 15,'....')  !!}  </a>
                  </h2>
                  <div class="post-date p-2">
                    <div>
                      <i class="far fa-calendar-alt"></i>
                      <span class="show-nepali-date">
                        {{ $dates }}
                      </span>
                    </div>
                  </div>
                </div>
                @if($sectionfifthnewss->count() > 0)
                @foreach ($sectionfifthnewss as $sectionfifthnewslist)
                @php
                    $date = $nepalidate->get_nepali_date($sectionfifthnewslist->created_at->setTimezone('Asia/Kathmandu')->format('Y'),
                    $sectionfifthnewslist->created_at->setTimezone('Asia/Kathmandu')->format('m'),
                    $sectionfifthnewslist->created_at->setTimezone('Asia/Kathmandu')->format('d'));
                    $dates = $date['d'] . ' ' . $date['M'] . ' ' . $date['y']  ;
                @endphp
                <div class="news-post clearfix">
                  <div class="thumb Float-Left">
                    <a href="{{ route('newsdetail', $sectionfifthnewslist->post_slug) }}">
                      <img loading="lazy" class="alignnone size-full lazy" data-src="{{ asset($sectionfifthnewslist->post_image()) }}" alt="">
                    </a>
                  </div>
                  <h2 class="news-title">
                    <a href="{{ route('newsdetail', $sectionfifthnewslist->post_slug) }}"> {!! Str::words($sectionfifthnewslist->post_title, 10,'....')  !!} </a>
                  </h2>
                  <div class="post-date">
                    <div>
                      <i class="far fa-calendar-alt"></i>
                      <span class="show-nepali-date">
                        {{ $dates }}
                      </span>
                    </div>
                  </div>
                </div>
                @endforeach
                @endif
                @endif
              </div>
            </div>
          </div>
          @endisset
          {{-- BodySideAds-8  --}}
          @isset($bodysideads)
          @if($bodysideads->skip(7)->count() > 0)
          <div class="ads-box">
              <a href="{{ $bodysideads->skip(7)->first()->url }}" target="_blank">
                  <img class="lazy" data-src="{{ asset($bodysideads->skip(7)->first()->post_image()) }}" alt="">
              </a>
          </div>
          @endif
          @endisset
        </div>
        @endisset
      </div>
      {{-- BodyLongAds-4  --}}
      @isset($bodylongads)
      @if($bodylongads->skip(3)->count() > 0)
          <div class="news-row">
              <div class="col-md-12 ads-box">
                  <a href="{{ route('adsclickcount', $bodylongads->skip(3)->first()->id) }}" target="_blank">
                      <img class="lazy" data-src="{{ asset($bodylongads->skip(3)->first()->post_image()) }}" alt="">
                  </a>
              </div>
          </div>
       @endif
       @endisset
