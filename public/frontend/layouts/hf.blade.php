<?php
    $setting = App\Models\Setting::first();
    $tag = App\Models\Tags::all();
    $category = App\Models\Category::where('status','active')->orderby('sn','asc')->where('is_parent',1)->where('display_nav','1')->get();
    $link = App\Models\Links::first();
    $nepalidate = new App\Http\Controllers\NepalidateController();

    $headerad = App\Models\Ads::where('adsposition_id','2')->where('status','active')->whereDate('display_to', '>=', now()->setTimezone('Asia/Kathmandu')->format('Y-m-d'))->take(5)->get();
    foreach($headerad as $headera){
        $headera->viewcount += 1;
        $headera->save();
    }
    $headerads = $headerad;

    $popupad =  App\Models\Ads::where('adsposition_id','5')->where('status','active')->whereDate('display_to', '>=', now()->setTimezone('Asia/Kathmandu')->format('Y-m-d'))->first();
    if($popupad != null){
        $popupad->viewcount += 1;
        $popupad->save();
    }
    $popupads = $popupad;
    $trandingpostrunnings = App\Models\Post::where('post_status','active')
        ->whereMonth('created_at', (now()->month - 1))->orderby('post_view','desc')->latest()->take(5)->get();
?>

<!doctype html>
<html lang="en">

<head>
    @if(isset($title))
    <title>{!! $title !!} - NepalLivetv</title>
    <link rel="icon" type="image/jpg" href="{{ asset('logo/favicon.png') }}"/>
    @else
        <title>NepalLivetv - No.1 Nepal News Portal</title>
    <link rel="icon" type="image/jpg" href="{{ asset('logo/favicon.png') }}"/>
    @endif
    @isset($setting)
    <link rel="icon" type="image/jpg" href="{{ asset($setting->favicon) }}"/>
    @endisset
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="{{ url('https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css') }}">
    <link rel="stylesheet" href="{{ url('https://pro.fontawesome.com/releases/v5.10.0/css/all.css')}}">
    <link rel="stylesheet" href="{{ url('frontend/css/style.css') }}">
@yield('links')
    <meta property="fb:app_id" content="" />
    <meta property="fb:pages" content="https://www.facebook.com/" />
    <meta property="og:locale" content="hi_IN" />
    <meta property="og:type" content="article" />
    @if(isset($title))
        <meta property="og:title" content="{!! Str::words($title, 10,'....')  !!}" />
    @else
        <meta property="og:title" content="NepalLivetv - No.1 Nepal News Portal" />
    @endif
    @if(isset($news_url))
        <meta property="og:url" content="{!! $news_url !!}" />
    @else
        <meta property="og:url" content="http://NepalLivetv.com/" />
    @endif
    @if(isset($description))
        <meta property="og:description" content="{!! Str::words($description, 10,'....')  !!}" />
    @else
        <meta property="og:description" content="NepalLivetv news - No. 1 News Portal from Nepal, Business news, Bank Credit Profit, Sale, Nepal Tourism Year news, Vehicle loan, sale, Bank" />
    @endif
    @if(isset($url_image))
        <meta property="og:image" content="{{asset($url_image->post_image())}}" alt="{{ $url_image->post_image_alt() }}">
    @else
        <meta property="og:image" content="">
    @endif
    @if(isset($title))
        <meta property="og:headline" content="{!! $title !!}" />
    @else
        <meta property="og:headline" content="NepalLivetv news" />
    @endif
    <meta property="og:image:width" content="720">
    <meta property="og:image:height" content="440">
    <meta property="og:site_name" content="{{url('')}}" />
    @if(isset($description))
        <meta name="twitter:description" content="{{$description}}">
    @else
        <meta name="twitter:description" content="">
    @endif
    @if(isset($news_url))
        <meta name="twitter:url" content="{!! $news_url !!}" />
        <meta name="twitter:url" content="" />
    @endif
    @if(isset($title))
        <meta name="twitter:title" content="{!! $title !!}">
    @else
        <meta name="twitter:title" content="">
    @endif
    @if(isset($url_image))
        <meta name="twitter:image" content="{{$url_image}}">
    @else
        <meta name="twitter:image" content="">
    @endif
    <meta name="twitter:card" content="summary_large_image" />
    <meta name="twitter:site" content="@NepalLivetv" />
    <meta name="twitter:creator" content="@NepalLivetv" />
</head>

<body>
  <section class="header-content">
    <div class="news-bucket bg-white shadow-sm">
      <div class="news-row" style="background-color: #0a4ca0;padding-bottom: 1px;    height: 36px !important;">
        <div class="col-md-6 col-6">
          <div class="nep-date" style="display:flex">
            <div onLoad='getCurrentDate()' style="text-align: center">
                <h2 id="showDate"></h2>
            </div>
            <a href="https://www.facebook.com/pradip.sah.02/" target="_blank"><i class="far fa-calendar-alt" style="padding: 11px 0;height: 45px;margin-right: 7px;color:white;"></i></a>
            <iframe scrolling="no" border="0" frameborder="0" marginwidth="0" marginheight="0" allowtransparency="true"
              src="https://www.ashesh.com.np/linknepali-time.php?dwn=only&font_color=fff&font_size=17&letter-spacing=1&bikram_sambat=0&api=881041l549"
              style="color:black !important;"></iframe>
          </div>
        </div>
        <div class="col-md-6 col-6 pt-1">
          <div class="social-media social-fix">
            <ul>
                @isset($link)
                <li class="social-icon">
                  <a href="{{ $link->facebook }}" target="_balack">
                    <i class="fab fa-facebook-f"></i>
                  </a>
                </li>
                <li class="social-icon">
                    <a href="{{ $link->instagram }}" target="_balack">
                        <i class="fab fa-instagram" style="background-color: #3f729b"></i>
                  </a>
                </li>
                <li class="social-icon">
                    <a href="{{ $link->twitter }}" target="_balack">
                    <i class="fab fa-twitter"></i>
                  </a>
                </li>
                <li class="social-icon">
                    <a href="{{ $link->youtube }}" target="_balack">
                    <i class="fab fa-youtube"></i>
                  </a>
                </li>
                <li class="social-icon">
                    <a href="{{ url("/user/login") }}" target="_balack">
                        <i class="fas fa-sign-in-alt" style="background-color:#d12229"></i>
                  </a>
                </li>
                @endisset
            </ul>
          </div>
        </div>
      </div>
      <div class="news-row pt-2 pb-2">
        {{-- <div class="col-md-12 col-12  pt-2 pb-1">
            @isset($headerads)
            @if($headerads->skip(1)->count() > 0)
              <div class="ads-bucket">
                <a href="{{ route('adsclickcount', $headerads->skip(1)->first()->id) }}" target="_blank">
                    <img src="{{ asset($headerads->skip(1)->first()->post_image()) }}" alt="">
                </a>
              </div>
            @endif
            @endisset
        </div> --}}
        <div class="col-md-3 mx-auto col-12 pt-2 pb-1">
          <div class="main-logo">
                @isset($setting)
                <a href="{{ url('/') }}">
                    <img src="{{ asset($setting->logo) }}" alt="">
                </a>
                @endisset
          </div>
        </div>
        <div class="col-md-9 mx-auto col-12 pt-2 pb-1">
            {{-- Top Header 1nd Ads --}}
            @isset($headerads)
            @if($headerads->count() > 0)
              <div class="ads-bucket">
                <a href="{{ route('adsclickcount', $headerads->first()->id) }}" target="_blank">
                    <img src="{{ asset($headerads->first()->post_image()) }}" alt="">
                </a>
              </div>
            @endif
            @endisset
        </div>
        {{-- <div class="col-md-12 col-12  pt-2 pb-1">
            @isset($headerads)
            @if($headerads->skip(2)->count() > 0)
                <div class="ads-bucket">
                <a href="{{ $headerads->skip(2)->first()->url }}" target="_blank">
                    <img src="{{ asset($headerads->skip(2)->first()->post_image()) }}" alt="">
                </a>
                </div>
            @endif
            @endisset
        </div> --}}
      </div>
    </div>
  </section>
  <section class="header-content">
    <div class="news-bucket bg-white shadow-sm">
      <div class="news-row scroll-top top_sticky" style="display: block">
        <nav class="main-navigation">
          {{-- <div class="toggle-menu"><span></span></div> --}}
          <ul id="mobile-menu" class="menu clearfix menuscroll">
            <li id="menu-item" class="menu-item menu-item-home">
              <a href="{{ url('/') }}" aria-current="page">
                <i class="fa fa-home" aria-hidden="true"></i>
              </a>
            </li>
            @isset($category)
                @foreach ($category as $categorys)
                    @if ($categorys->sub_category()->where('status','active')->count() > 0)
                        <li id="menu-item" class="horizontal-menu menu-item">
                            <a href="{{ route('category', $categorys->slag) }}">{{ $categorys->name }}</a>
                            <ul class="sub-menu">
                                @foreach ($categorys->sub_category()->where('status','active')->where('display_nav','1')->orderby('sn','asc')->get() as $sub_cat)
                                    <li id="menu-item" class="sub-menu-item">
                                        <a href="{{ route('category', $sub_cat->slag) }}">{{ $sub_cat->name }}</a>
                                    </li>
                                @endforeach

                            </ul>
                        </li>
                    @else
                        <li id="menu-item" class="menu-item">
                            <a href="{{ route('category', $categorys->slag) }}"> {{ $categorys->name }} </a>
                        </li>
                    @endif

                @endforeach
            @endisset
          </ul>
          <div class="pk-sub-cat col-lg-4 col-md-6 col-12" id="sub_cat_p">
          </div>
          {{-- <div class="feature-wrap">
            <div class="rht-wrap">
              <div class="trend-update bucket-btn">
                <button type="submit" onclick="" class="waves-effect" data-toggle="modal" data-target="#Modal-trend" >
                    <i class="fab fa-gripfire"></i>
                </button>
                <div class="modal fade modal-flex" id="Modal-trend" tabindex="-1" role="dialog" aria-hidden="true">
                  <div class="modal-dialog" role="document">
                    <div class="modal-content">
                      <div class="modal-body">
                          <button type="button" class="close close-modal" data-dismiss="modal" aria-label="Close">
                              <span aria-hidden="true">
                                <i class="fal fa-times-circle"></i>
                              </span>
                          </button>
                          <div class="misc-news">
                            <div class="sec-news-title">
                              <a href="#">
                                <span>
							                     Trending
                                </span>
                              </a>
                            </div>
                            <div class="misc-news-wrap clearfix">
                                <div class="news-row overflow-scroll">
                                <?php
                                    $trandingposthf = App\Models\Post::orderby('id','desc')->take(6)->get();
                                ?>
                                @isset($trandingposthf)
                                @foreach ($trandingposthf as $trandingpostshf)
                                  <div class="col-md-4 col-12">
                                    <div class="news-post clearfix">
                                      <!--<div class="news-rank">{{ $loop->index+1 }}</div>-->
                                      <div class="thumb Float-Left">
                                        <a href="{{ route('newsdetail', $trandingpostshf->post_slug) }}">
                                          <img loading="lazy" class="alignnone size-full" src="{{ asset($trandingpostshf->post_image()) }}" alt="">
                                        </a>
                                      </div>
                                        <h2 class="news-title m-0 pt-2" style="display: -webkit-box;-webkit-line-clamp: 2;-webkit-box-orient: vertical;overflow: hidden;text-overflow: ellipsis;">
                                          <a href="{{ route('newsdetail', $trandingpostshf->post_slug) }}"> {!! Str::words($trandingpostshf->post_title, 10,'....')  !!} </a>
                                        </h2>
                                        <i class="fa fa-clock" style="color: #333;"></i>
                                        <span class="show-nepali-date" style="color: #333;">
                                        {{ $trandingpostshf->created_at->format('M d, Y h:i A') }}
                                        </span>
                                    </div>
                                  </div>
                                @endforeach
                                @endisset
                                </div>
                            </div>
                          </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
            <div class="search-dropdown" id="search-pop">
              <form method ="">
                <div class="news-row" style="place-content: center;">
                  <span class="closeThis" id="cross-click"><i class="fas fa-times"></i></span>
                  <div clas="col-md-6 col-12">
                    <div class="field-space">
                      <input type="text" placeholder="Keyword" class="input-box">
                    </div>
                  </div>
                  <div clas="col-md-6 col-12">
                    <div class="field-space">
                      <button type="submit" class="btn btn-submit">
                        Search
                      </button>
                    </div>
                  </div>
                </div>
              </form>
            </div>
          </div> --}}
          <!--<div id="english-news">-->
          <!--  <a href="" target="_blank">English</a>-->
          <!--</div>-->
        </nav>
      </div>
    </div>
  </section>




  @yield('content')



  <!-- Skip Ads -->
  @isset($popupads)
  @if($popupads->count() > 0)
  <div class="modal fade modal-flex" id="popup-modal" tabindex="-1" role="dialog" aria-hidden="true">
  <div class="modal-dialog" role="document">
  <div class="modal-content">
  <div class="modal-body">
      <button type="button" class="close close-modal" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">
              <i class="fa fa-times-circle"></i>
          </span>
      </button>
      <div class="popup-cnt">
          <a href="{{ route('adsclickcount', $popupads->id) }}" target="_blank">
              <img src="{{ asset($popupads->post_image()) }}" alt="">
          </a>
      </div>
  </div>
  </div>
  </div>
  </div>
  @endif
  @endisset
 {{-- <button type="button" class="scroll-top" style="
        position: fixed;
        bottom: 10px;
        right: 10px;
        z-index: 99;
        background: #122832;
        color: #fff;
        border-radius: 30px;
        padding: 15px;
        font-weight: bold;
        padding-top: 13px;
        display:none;
        padding-bottom: 13px;
        line-height: normal;
        border: none;"><i class="fas fa-arrow-up"></i></button> --}}

  <section class="footer-content">
    <div class="news-bucket row-bg">
      <div class="news-row">
            <div class="col-md-2 col-12">
                <div class="logo-wrap">
                    @isset($setting)
                    <a href="{{ url('/') }}">
                        <img class="lazyloaded" src="{{ asset($setting->footerlogo) }}">
                    </a>
                    @endisset
                </div>
            </div>
            <div class="col-md-4 col-12">
                    <div class="follow-wrap">
                        <h1 class="h-title"> Follow NepalLivetv</h1>
                        <ul class="social-icons">
                        @isset($link)
                            <li>
                                <a href="{{ $link->facebook }}" target="_blank"> <i class="fab fa-facebook"></i></a>
                            </li>
                            <li>
                                <a href="{{ $link->youtube }}" target="_blank"><i class="fab fa-youtube"></i> </a>
                            </li>
                            <li>
                                <a href="{{ $link->instagram }}" target="_blank"> <i class="fab fa-instagram"></i> </a>
                            </li>
                            <li>
                                <a href="{{ $link->twitter }}" target="_blank"> <i class="fab fa-twitter"></i> </a>
                            </li>
                            @endisset
                        </ul>
                    </div>
            </div>
            <div class="col-md-6 col-12 text-center p-0">
                <div class="f-right-wrap">
                    <ul class="news-row text-center">
                        <li class="text-center">
                            <a href="{{ url('/about-us') }}"> About Us </a>
                        </li>
                        <li class="border-b4 text-center">
                            <a href="{{ url('/contact-us') }}"> Contact Us  </a>
                        </li>
                        <li class="border-b4 text-center">
                            <a href="{{ url('/privacy-policy') }}"> Privacy Policy </a>
                        </li>
                        <li class="border-b4 text-center col-mob">
                            <a href="{{ url('/terms-conditions') }}"> Terms and Conditions </a>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
  </section>
  <section id="copyright">
    <div class="news-bucket row-bg">
    <div class="news-rowbucw-bg row" style="border-top: solid 1px #c3884d;margin-right: 0;margin-left: 0">
        <div class="col-md-6  col-12 text-left">
            <div class="text-center">
                © 2021- NepalLivetv. All Rights Reserved
            </div>
        </div>
        <div class="col-md-6  col-12 text-right">
            <div class="text-center">
                Powered by: <a href="https://www.grihasewa.com/" target="_blank"><b>Griha Sewa Private Limited.</b></a>
            </div>
        </div>
      </div>
    </div>
    </div>
  </section>

  <script src="{{ url('https://code.jquery.com/jquery-3.6.0.js')}}"></script>
  <!--<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>-->
  <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
  <!--<script src="https://use.fontawesome.com/915dd40bbf.js"></script>-->
  <script src="{{ asset('frontend/js/app.js') }}"></script>
  <!--<script src="https://apis.google.com/js/platform.js"></script>-->

    @yield('scripts')

    {{-- Image Lazy Load --}}
    <script>
        $(document).ajaxStop(function () {

                var lazyloadImages = document.querySelectorAll("img.lazy");
                var lazyloadThrottleTimeout;

                function lazyload () {
                    if(lazyloadThrottleTimeout) {
                    clearTimeout(lazyloadThrottleTimeout);
                    }

                    lazyloadThrottleTimeout = setTimeout(function() {
                        var scrollTop = window.pageYOffset;
                        lazyloadImages.forEach(function(img) {
                            if(img.offsetTop < (window.innerHeight + scrollTop)) {
                            img.src = img.dataset.src;
                            img.classList.remove('lazy');
                            }
                        });
                        if(lazyloadImages.length == 0) {
                        document.removeEventListener("scroll", lazyload);
                        window.removeEventListener("resize", lazyload);
                        window.removeEventListener("orientationChange", lazyload);
                        }
                    }, 1);
                }

                document.addEventListener("scroll", lazyload);
                window.addEventListener("resize", lazyload);
                window.addEventListener("orientationChange", lazyload);
        });
    </script>
    {{-- end Image Lazy Load --}}
    <script>
        $(".down-icon").click(function (e) {
            e.preventDefault();
            var data = $(this).attr("data-id");
            console.log(data);
            $("#"+data).toggle();
        });
    </script>
    <!--Scrolling Bottom to Top-->
    <script>
    // $(document).ready(function(){
    //     $(".scroll-top").click(function() {
    //         $("html, body").animate({
    //             scrollTop: 0
    //         }, "slow");
    //         return false;
    //     });
    // });
    $(window).scroll(function() {
        if ($(window).scrollTop() > 100) {
            $('.top_sticky').addClass('top-sticky-head');
        }
        else {
            $('.top_sticky').removeClass('top-sticky-head');
        }
    });
    </script>
    {{-- Popup Ads --}}
    <script>
        $(window).on('load',function() {

            setTimeout(function(){
                $.ajax({
                    type: "get",
                    url: "{{route('indexcenter')}}",
                    success: function (response) {
                        $('#extraData').append(response);
                    }
                });
            }, 1);

        });
    </script>

<script>
    $('.menu-item').click(function (e) {
        // e.preventDefault();
        console.log($(this).find('.sub-menu .sub-menu-item a'));
        if($(this).find('.sub-menu .sub-menu-item a').length > 0){
            $('#sub_cat_p').empty();
            $(this).find('.sub-menu .sub-menu-item a').each(function()
            {
                var text = $(this).text();
                var link = $(this).attr('href');
                var output = '<a href="'+ link +'" aria-current="page">'+ text +'</a>';
                $('#sub_cat_p').append(output);
            });
        }else{
            $('#sub_cat_p').empty();
        }
    });
</script>
<script>
$(document).on("click", function (e) {
        if ($(e.target).is("p, img, a, span") === false) {
            $("#sub_cat_p").empty();
        }
    })</script>
@yield('scripts')

</body>
</html>

