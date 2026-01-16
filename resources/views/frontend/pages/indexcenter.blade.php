{{-- @extends('frontend.layouts.hf') --}}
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

        {{-- Body Long Ads-1 --}}
        @isset($bodylongads)
        @if($bodylongads->count() >0)
        <div class="news-row">
        <div class="col-md-12 ads-box">
            <a href="{{ route('adsclickcount', $bodylongads->first()->id) }}" target="_blank">
                <img class=""  src="{{ asset($bodylongads->first()->post_image()) }}" alt="">
            </a>
        </div>
        </div>
        @endif
        @endisset


      {{--  Category News Section Section First --}}
      <div class="news-row pt-2">
        @isset($sectionfirst)
        <div class="col-md-8 col-12">
          <div class="up-news mb-30 clearfix">
            <div class="sec-news-title">
              <a href="">
                <span>
                    {{ $sectionfirst->name }}
                </span>
              </a>
              <div class="sec-cats">
                <ul>
                    <?php
                        $sectionfirstsubcat = $sectionfirst->sub_category()->where('status','active')->orderby('id','asc')->get();
                    ?>
                    @isset($sectionfirstsubcat)
                        @foreach ($sectionfirstsubcat as $sectionfirstsubcats)
                        <li>
                        <a href="{{ route('category', $sectionfirstsubcats->slag) }}"> {{ $sectionfirstsubcats->name }} </a>
                        </li>
                        @endforeach
                    @endisset
                </ul>
              </div>
            </div>
            <?php
                $sectionfirstnewsfirst = $sectionfirst->posts()->latest()->limit(2)->get();
                $sectionfirstnewsother = $sectionfirst->posts()->latest()->limit(6)->skip(2)->get();
            ?>
            <div class="news-row news-row-formobile" style="margin: 0 -15px;">
              <div class="col-md-6 col-12">
                @isset($sectionfirstnewsfirst)
                @foreach ($sectionfirstnewsfirst as $sectionfirstnewss)
                <div class="top-box-news2">
                  <div class="news-type1">
                    <a href="{{ route('newsdetail', $sectionfirstnewss->post_slug) }}" class="news-item">
                      <div class="news-item-thumbnail">
                        <img data-src="{{ asset($sectionfirstnewss->post_image()) }}" alt="" title="" class="lazy">
                      </div>
                      <div class="news-item-content2">
                        <h6>
                            <a href="{{ route('newsdetail', $sectionfirstnewss->post_slug) }}"> {!! Str::words($sectionfirstnewss->post_title, 10,'....')  !!} </a>
                        </h6>
                      </div>
                    </a>
                  </div>
                </div>
                @endforeach
                @endisset
              </div>
              <div class="col-md-6 col-12">
                <ul class="parent-content">
                    @isset($sectionfirstnewsother)
                    @foreach ($sectionfirstnewsother as $sectionfirstnewslist)
                  <li style="cursor: pointer;">
                    <a href="{{ route('newsdetail', $sectionfirstnewslist->post_title) }}">
                      <div id="special-card-right">
                        <div id="special-card-img">
                          <img class="lazy" data-src="{{ asset($sectionfirstnewslist->post_image()) }}" alt=""
                            style="max-width: 100%; height: 100%; object-fit: fill; border-radius: 5px;">
                        </div>
                        <div id="special-card-paragraph">
                            <a class="cumname" href="{{ route('newsdetail', $sectionfirstnewslist->post_slug) }}" style="color: black;font-weight:600"> {!! Str::words($sectionfirstnewslist->post_title, 8,'....')  !!} </a>
                            <div class="post-date">
                                <div>
                                    <i class="far fa-calendar-alt"></i>
                                    <span class="show-nepali-date">
                                        {{ $sectionfirstnewslist->created_at->format('M d, Y h:i A') }}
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
            <div class="sec-news-title">
              <a href="" style="width: 100%; text-align:center;background: #092e57;">
                <span>
                Facebook &nbsp; Page
                </span>
              </a>
            </div>
            {{-- Facebook Page --}}
            <iframe src="https://www.facebook.com/plugins/page.php?href=https%3A%2F%2Fwww.facebook.com%2FLiveNepalTV&tabs=timeline&width=500&height=655&small_header=false&adapt_container_width=true&hide_cover=false&show_facepile=true&appId=2897094240575006" width="500" height="655" style="border:none;overflow:hidden" scrolling="no" frameborder="0" allowfullscreen="true" allow="autoplay; clipboard-write; encrypted-media; picture-in-picture; web-share"></iframe>
        </div>
        @endisset
      </div>

        {{-- BodyLongAds-2  --}}
        @isset($bodylongads)
        @if($bodylongads->skip(1)->count() > 0)
            <div class="news-row">
                <div class="col-md-12 ads-box">
                    <a href="{{ route('adsclickcount', $bodylongads->skip(1)->first()->id) }}" target="_blank">
                        <img class="lazy" data-src="{{ asset($bodylongads->skip(1)->first()->post_image()) }}" alt="">
                    </a>
                </div>
            </div>
        @endif
        @endisset

      {{--  Category News Section Section Second --}}
      <div class="news-row">
          <div class="col-md-12 col-12">
            <div class="misc-news mb-30">
              @isset($sectionsecond)
              <div class="sec-news-title">
                <a href="{{ route('category',  $sectionsecond->slag) }}">
                  <span>
                  {{ $sectionsecond->name }}
                  </span>
                </a>
              </div>
              <div class="misc-news-wrap clearfix">
                <div class="news-row">
                  <?php
                      $sectionsecondnews = $sectionsecond->posts()->latest()->limit(4)->get();
                  ?>
                  @if($sectionsecondnews->count() > 0)
                  @foreach ($sectionsecondnews as $sectionsecondnewslist)
                  <div class="col-md-3 col-12 mb-20">
                    <div class="ms-news-box news-post">
                      <div class="ms-thumb-wrap">
                          <a href="{{ route('newsdetail', $sectionsecondnewslist->post_slug) }}" class="ms-thumb">
                              <img loading="lazy" class="alignnone size-full lazy" data-src="{{ asset($sectionsecondnewslist->post_image()) }}" alt="">
                          </a>
                        <div class="ms-term-name">
                          <div class="post-date">
                            <div>
                              <i class="far fa-calendar-alt"></i>
                              <span class="show-nepali-date">
                                {{ $sectionsecondnewslist->created_at->format('M d, Y h:i A') }}
                              </span>
                            </div>
                          </div>
                        </div>
                      </div>
                      <h2 class="news-title text-center p-1">
                          <a href="{{ route('newsdetail', $sectionsecondnewslist->post_slug) }}"> {!! Str::words($sectionsecondnewslist->post_title, 8,'....')  !!} </a>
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
      {{-- BodyLongAds-3  --}}
      @isset($bodylongads)
      @if($bodylongads->skip(2)->count() > 0)
          <div class="news-row">
              <div class="col-md-12 ads-box">
                  <a href="{{ route('adsclickcount', $bodylongads->skip(2)->first()->id) }}" target="_blank">
                      <img class="lazy" data-src="{{ asset($bodylongads->skip(2)->first()->post_image()) }}" alt="">
                  </a>
              </div>
          </div>
      @endif
      @endisset
      {{--  Category News Section Section Third --}}
      <div class="news-row">
        <div class="col-md-8 col-12">
          <div class="up-news mb-30 clearfix">
            <div class="sec-news-title">
                <a href="{{ route('category', $sectionthird->slag) }}">
                    <span>
                    {{ $sectionthird->name }}
                    </span>
                </a>
              <div class="sec-cats">
                <ul>
                    <?php
                        $sectionthirdnewssubcat = $sectionthird->sub_category()->where('status','active')->orderby('id','asc')->get();
                    ?>
                    @isset($sectionthirdnewssubcat)
                        @foreach ($sectionthirdnewssubcat as $sectionthirdnewssubcatlist)
                        <li>
                        <a href="{{ route('category', $sectionthirdnewssubcatlist->slag) }}"> {{ $sectionthirdnewssubcatlist->name }} </a>
                        </li>
                        @endforeach
                    @endisset
                </ul>
              </div>
            </div>
            <?php
                $sectionthirdnewss = $sectionthird->posts()->orderby('id','desc')->take(2)->get();
                $sectionthirdnewsother = $sectionthird->posts()->latest()->limit(6)->skip(2)->get();
            ?>
            <div class="news-row news-row-formobile" style="margin: 0 -15px;">
              <div class="col-md-6 col-12">
                @isset($sectionthirdnewss)
                @foreach ($sectionthirdnewss as $sectionthirdnews)
                <div class="top-box-news2">
                  <div class="news-type1">
                    <a href="{{ route('newsdetail', $sectionthirdnews->post_slug) }}" class="news-item">
                      <div class="news-item-thumbnail">
                        <img data-src="{{ asset($sectionthirdnews->post_image()) }}" alt="" title="" class="lazy">
                      </div>
                      <div class="news-item-content2">
                        <h6>
                            <a href="{{ route('newsdetail', $sectionthirdnews->post_slug) }}"> {!! Str::words($sectionthirdnews->post_title, 10,'....')  !!} </a>
                        </h6>
                      </div>
                    </a>
                  </div>
                </div>
                @endforeach
                @endisset
              </div>
              <div class="col-md-6 col-12">
                <ul class="parent-content">
                    @if($sectionthirdnewsother->count() > 0)
                    @foreach ($sectionthirdnewsother as $sectionthirdnewslist)
                  <li style="cursor: pointer;">
                    <a href="{{ route('newsdetail', $sectionthirdnewslist->post_title) }}">
                      <div id="special-card-right">
                        <div id="special-card-img">
                          <img class="lazy" data-src="{{ asset($sectionthirdnewslist->post_image()) }}" alt=""
                            style="max-width: 100%; height: 100%; object-fit: fill; border-radius: 5px;">
                        </div>
                        <div id="special-card-paragraph">
                            <a class="cumname" href="{{ route('newsdetail', $sectionthirdnewslist->post_slug) }}" style="color: black;font-weight:600"> {!! Str::words($sectionthirdnewslist->post_title, 8,'....')  !!} </a>
                            <div class="post-date">
                                <div>
                                    <i class="far fa-calendar-alt"></i>
                                    <span class="show-nepali-date">
                                        {{ $sectionthirdnewslist->created_at->format('M d, Y h:i A') }}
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
        <div class="col-md-4 col-12 up-news " id="grid-gap">
            {{-- BodySideAds-1  --}}
            @isset($bodysideads)
            @if($bodysideads->count() > 0)
                <div class="ads-box">
                    <a href="{{ route('adsclickcount', $bodysideads->first()->id) }}" target="_blank">
                        <img class="lazy" data-src="{{ asset($bodysideads->first()->post_image()) }}" alt="">
                    </a>
                </div>
            @endif
            @endisset
            {{-- BodySideAds-2  --}}
            @isset($bodysideads)
            @if($bodysideads->skip(1)->count() > 0)
                <div class="ads-box">
                    <a href="{{ route('adsclickcount', $bodysideads->skip(1)->first()->id) }}" target="_blank">
                        <img class="lazy" data-src="{{ asset($bodysideads->skip(1)->first()->post_image()) }}" alt="">
                    </a>
                </div>
            @endif
            @endisset
        </div>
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
                                        {{ $sectionfourthnewslist->created_at->format('M d, Y h:i A') }}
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
                        {{ $sectionfifthnews->created_at->format('M d, Y h:i A') }}
                      </span>
                    </div>
                  </div>
                </div>
                @if($sectionfifthnewss->count() > 0)
                @foreach ($sectionfifthnewss as $sectionfifthnewslist)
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
                        {{ $sectionfifthnewslist->created_at->format('M d, Y h:i A') }}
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
      {{-- BodyLongAds-5  --}}
      @isset($bodylongads)
      @if($bodylongads->skip(4)->count() > 0)
          <div class="news-row">
              <div class="col-md-12 ads-box">
                  <a href="{{ route('adsclickcount', $bodylongads->skip(4)->first()->id) }}" target="_blank">
                      <img class="lazy" data-src="{{ asset($bodylongads->skip(4)->first()->post_image()) }}" alt="">
                  </a>
              </div>
          </div>
      @endif
      @endisset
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
                                        {{ $sectionsixthnews->created_at->format('M d, Y h:i A') }}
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
        {{--  Category News Section Section Seventh --}}
        <div class="news-row">
            @isset($sectionseventh)
            <div class="col-md-8 col-12">
            <div class="up-news mb-30 clearfix">
                <div class="sec-news-title">
                <a href="">
                    <span>
                        {{ $sectionseventh->name }}
                    </span>
                </a>
                <div class="sec-cats">
                    <ul>
                        <?php
                            $sectionseventhsubcat = $sectionseventh->sub_category()->where('status','active')->orderby('id','asc')->get();
                        ?>
                        @isset($sectionseventhsubcat)
                            @foreach ($sectionseventhsubcat as $sectionseventhsubcatlists)
                            <li>
                            <a href="{{ route('category', $sectionseventhsubcatlists->slag) }}"> {{ $sectionseventhsubcatlists->name }} </a>
                            </li>
                            @endforeach
                        @endisset
                    </ul>
                </div>
                </div>
                <?php
                    $sectionseventhfirst = $sectionseventh->posts()->latest()->limit(2)->get();
                    $sectionseventhother = $sectionseventh->posts()->latest()->limit(6)->skip(2)->get();
                ?>
                <div class="news-row  news-row-formobile" style="margin: 0 -15px;">
                <div class="col-md-6 col-12">
                    @isset($sectionseventhfirst)
                    @foreach ($sectionseventhfirst as $sectionseventhfirsts)
                    <div class="top-box-news2">
                    <div class="news-type1">
                        <a href="{{ route('newsdetail', $sectionseventhfirsts->post_slug) }}" class="news-item">
                        <div class="news-item-thumbnail">
                            <img data-src="{{ asset($sectionseventhfirsts->post_image()) }}" alt="" title="" class="lazy">
                        </div>
                        <div class="news-item-content2">
                            <h6>
                                <a href="{{ route('newsdetail', $sectionseventhfirsts->post_slug) }}"> {!! Str::words($sectionseventhfirsts->post_title, 10,'....')  !!} </a>
                            </h6>
                        </div>
                        </a>
                    </div>
                    </div>
                    @endforeach
                    @endisset
                </div>
                <div class="col-md-6 col-12">
                    <ul class="parent-content">
                        @isset($sectionseventhother)
                        @foreach ($sectionseventhother as $sectionseventhotherlist)
                    <li style="cursor: pointer;">
                        <a href="{{ route('newsdetail', $sectionseventhotherlist->post_title) }}">
                        <div id="special-card-right">
                            <div id="special-card-img">
                            <img class="lazy" data-src="{{ asset($sectionseventhotherlist->post_image()) }}" alt=""
                                style="max-width: auto      ; height: 100%; object-fit: fill; border-radius: 5px;overflow: hidden;">
                            </div>
                            <div id="special-card-paragraph">
                                <a class="cumname" href="{{ route('newsdetail', $sectionseventhotherlist->post_slug) }}" style="color: black;font-weight:900"> {!! Str::words($sectionseventhotherlist->post_title, 9,'....')  !!} </a>
                                <div class="post-date">
                                <div>
                                    <i class="far fa-calendar-alt"></i>
                                    <span class="show-nepali-date">
                                        {{ $sectionseventhotherlist->created_at->format('M d, Y h:i A') }}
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
                @isset($sectioneight)
            <div class="up-news mb-30 clearfix">
                <div class="sec-news-title">
                    <a href="{{ route('category',  $sectioneight->slag) }}">
                    <span>
                    {{ $sectioneight->name }}
                    </span>
                    </a>
                </div>
                <div class="misc-news-wrap clearfix">
                <div class="ms-news-left">
                    <?php
                        $sectioneightfirstnews = $sectioneight->posts()->orderby('id','desc')->first();
                        $sectioneightothernewss = $sectioneight->posts()->orderby('id','desc')->skip(1)->take(3)->get();
                    ?>
                    @if($sectioneightfirstnews != null)
                    <div class="news-post">
                    <div class="basic-thumb">
                        <a href="{{ route('newsdetail', $sectioneightfirstnews->post_slug) }}">
                            <img loading="lazy" class="alignnone size-full lazy" data-src="{{ asset($sectioneightfirstnews->post_image()) }}" alt="">
                        </a>
                    </div>
                    <h2 class="news-title p-2">
                        <a href="{{ route('newsdetail', $sectioneightfirstnews->post_slug) }}"> {!! Str::words($sectioneightfirstnews->post_title, 15,'....')  !!}  </a>
                    </h2>
                    <div class="post-date p-2">
                        <div>
                        <i class="far fa-calendar-alt"></i>
                        <span class="show-nepali-date">
                            {{ $sectioneightfirstnews->created_at->format('M d, Y h:i A') }}
                        </span>
                        </div>
                    </div>
                    </div>
                    @if($sectioneightothernewss->count() > 0)
                    @foreach ($sectioneightothernewss as $sectioneightothernewsslist)
                    <div class="news-post clearfix">
                    <div class="thumb Float-Left">
                        <a href="{{ route('newsdetail', $sectioneightothernewsslist->post_slug) }}">
                        <img loading="lazy" class="alignnone size-full lazy" data-src="{{ asset($sectioneightothernewsslist->post_image()) }}" alt="">
                        </a>
                    </div>
                    <h2 class="news-title">
                        <a href="{{ route('newsdetail', $sectioneightothernewsslist->post_slug) }}"> {!! Str::words($sectioneightothernewsslist->post_title, 10,'....')  !!} </a>
                    </h2>
                    <div class="post-date">
                        <div>
                        <i class="far fa-calendar-alt"></i>
                        <span class="show-nepali-date">
                            {{ $sectioneightothernewsslist->created_at->format('M d, Y h:i A') }}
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
        {{-- BodyLongAds-7  --}}
        @isset($bodylongads)
        @if($bodylongads->skip(6)->count() > 0)
            <div class="news-row">
                <div class="col-md-12 ads-box">
                    <a href="{{ route('adsclickcount', $bodylongads->skip(6)->first()->id) }}" target="_blank">
                        <img class="lazy" data-src="{{ asset($bodylongads->skip(6)->first()->post_image()) }}" alt="">
                    </a>
                </div>
            </div>
        @endif
        @endisset
      {{--  Category News Section Section SectionEight --}}
      <div class="news-row">
        @isset($sectionnine)
        <div class="col-md-8 col-12">
          <div class="up-news mb-30 clearfix">
            <div class="sec-news-title">
              <a href="">
                <span>
                    {{ $sectionnine->name }}
                </span>
              </a>
              <div class="sec-cats">
                <ul>
                    <?php
                        $sectionninesubcat = $sectionnine->sub_category()->where('status','active')->orderby('id','asc')->get();
                    ?>
                    @isset($sectionninesubcat)
                        @foreach ($sectionninesubcat as $sectionninesubcatlists)
                        <li>
                        <a href="{{ route('category', $sectionninesubcatlists->slag) }}"> {{ $sectionninesubcatlists->name }} </a>
                        </li>
                        @endforeach
                    @endisset
                </ul>
              </div>
            </div>
            <?php
                $sectionninefirst = $sectionnine->posts()->latest()->limit(2)->get();
                $sectionnineother = $sectionnine->posts()->latest()->limit(6)->skip(2)->get();
            ?>
            <div class="news-row  news-row-formobile" style="margin: 0 -15px;">
              <div class="col-md-6 col-12">
                @isset($sectionninefirst)
                @foreach ($sectionninefirst as $sectionninefirstfirsts)
                <div class="top-box-news2">
                  <div class="news-type1">
                    <a href="{{ route('newsdetail', $sectionninefirstfirsts->post_slug) }}" class="news-item">
                      <div class="news-item-thumbnail">
                        <img data-src="{{ asset($sectionninefirstfirsts->post_image()) }}" alt="" title="" class="lazy">
                      </div>
                      <div class="news-item-content2">
                        <h6>
                            <a href="{{ route('newsdetail', $sectionninefirstfirsts->post_slug) }}"> {!! Str::words($sectionninefirstfirsts->post_title, 10,'....')  !!} </a>
                        </h6>
                      </div>
                    </a>
                  </div>
                </div>
                @endforeach
                @endisset
              </div>
              <div class="col-md-6 col-12">
                <ul class="parent-content">
                    @isset($sectionnineother)
                    @foreach ($sectionnineother as $sectionnineotherlist)
                  <li style="cursor: pointer;">
                    <a href="{{ route('newsdetail', $sectionnineotherlist->post_title) }}">
                      <div id="special-card-right">
                        <div id="special-card-img">
                          <img class="lazy" data-src="{{ asset($sectionnineotherlist->post_image()) }}" alt=""
                            style="max-width: 100%; height: 100%; object-fit: fill; border-radius: 5px;">
                        </div>
                        <div id="special-card-paragraph">
                            <a class="cumname" href="{{ route('newsdetail', $sectionnineotherlist->post_slug) }}" style="color: black;font-weight:900"> {!! Str::words($sectionnineotherlist->post_title, 9,'....')  !!} </a>
                            <div class="post-date">
                            <div>
                                <i class="far fa-calendar-alt"></i>
                                <span class="show-nepali-date">
                                    {{ $sectionnineotherlist->created_at->format('M d, Y h:i A') }}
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
            @isset($sectionten)
          <div class="up-news mb-30 clearfix">
            <div class="sec-news-title">
                <a href="{{ route('category',  $sectionten->slag) }}">
                  <span>
                  {{ $sectionten->name }}
                  </span>
                </a>
            </div>
            <div class="misc-news-wrap clearfix">
              <div class="ms-news-left">
                <?php
                    $sectiontenfirstnews = $sectionten->posts()->orderby('id','desc')->first();
                    $sectiontenothernewss = $sectionten->posts()->orderby('id','desc')->skip(1)->take(3)->get();
                ?>
                @if($sectiontenfirstnews != null)
                <div class="news-post">
                  <div class="basic-thumb">
                    <a href="{{ route('newsdetail', $sectiontenfirstnews->post_slug) }}">
                        <img loading="lazy" class="alignnone size-full lazy" data-src="{{ asset($sectiontenfirstnews->post_image()) }}" alt="">
                    </a>
                  </div>
                  <h2 class="news-title p-2">
                    <a href="{{ route('newsdetail', $sectiontenfirstnews->post_slug) }}"> {!! Str::words($sectiontenfirstnews->post_title, 15,'....')  !!}  </a>
                  </h2>
                  <div class="post-date">
                    <div>
                      <i class="far fa-calendar-alt"></i>
                      <span class="show-nepali-date">
                        {{ $sectiontenfirstnews->created_at->format('M d, Y h:i A') }}
                      </span>
                    </div>
                  </div>
                </div>
                @if($sectiontenothernewss->count() > 0)
                @foreach ($sectiontenothernewss as $sectiontenothernewsslist)
                <div class="news-post clearfix">
                  <div class="thumb Float-Left">
                    <a href="{{ route('newsdetail', $sectiontenothernewsslist->post_slug) }}">
                      <img loading="lazy" class="alignnone size-full lazy" data-src="{{ asset($sectiontenothernewsslist->post_image()) }}" alt="">
                    </a>
                  </div>
                  <h2 class="news-title">
                    <a href="{{ route('newsdetail', $sectiontenothernewsslist->post_slug) }}"> {!! Str::words($sectiontenothernewsslist->post_title, 10,'....')  !!} </a>
                  </h2>
                  <div class="post-date">
                    <div>
                      <i class="far fa-calendar-alt"></i>
                      <span class="show-nepali-date">
                        {{ $sectiontenothernewsslist->created_at->format('M d, Y h:i A') }}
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

    </div>
