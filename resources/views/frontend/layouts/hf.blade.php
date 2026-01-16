<?php

    $setting = App\Models\Setting::first();
    $tag = App\Models\Tags::all();
    $category = App\Models\Category::where('status','active')->orderby('sn','asc')->where('is_parent',1)->where('display_nav','1')->get();
    $link = App\Models\Links::first();
    $nepalidate = new App\Http\Controllers\NepalidateController();

    $headerad = App\Models\Ads::where('adsposition_id','2')->where('status','active')->Orderby('sn','asc')->whereDate('display_to', '>=', now()->setTimezone('Asia/Kathmandu')->format('Y-m-d'))->take(5)->get();
    foreach($headerad as $headera){
        $headera->viewcount += 1;
        $headera->save();
    }
    $headerads = $headerad;

    $trandingpostrunnings = App\Models\Post::where('post_status', 'active')
        ->where('is_featured', '1')
        ->orderby('id', 'desc')
        ->limit(5)
        ->get();
?>

<!doctype html>
<html lang="en">


<head>
        <!--adsence-->
    <script async src="https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=ca-pub-9114346180659281"
         crossorigin="anonymous"></script>
    <script async custom-element="amp-ad" src="https://cdn.ampproject.org/v0/amp-ad-0.1.js"></script>
    <!--adsence end-->
    <script async custom-element="amp-ad" src="https://cdn.ampproject.org/v0/amp-ad-0.1.js"></script>
    @if(isset($title))
        <title>{!! $title !!} - abroadkhabar</title>
        <link rel="icon" type="image/jpg" href="{{ asset($setting->favicon) }}"/>
    @else
        <title>abroadkhabar</title>
        <link rel="icon" type="image/jpg" href="{{ asset($setting->favicon) }}"/>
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
     <link rel="stylesheet" href="{{ url('https://cdnjs.cloudflare.com/ajax/libs/material-design-iconic-font/2.2.0/css/material-design-iconic-font.min.css') }}" />
    <script src="https://kit.fontawesome.com/a17ed52223.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="{{ url('frontend/css/style.css') }}">
@yield('links')
    <meta property="fb:app_id" content="" />
    <meta property="fb:pages" content="https://www.facebook.com/" />
    <meta property="og:locale" content="hi_IN" />
    <meta property="og:type" content="article" />
    @if(isset($title))
        <meta property="og:title" content="{!! Str::words($title, 15,'..')  !!}" />
    @else
        <meta property="og:title" content="abroadkhabar- No.1 Nepal News Portal" />
    @endif
    @if(isset($news_url))
        <meta property="og:url" content="{!! $news_url !!}" />
    @else
        <meta property="og:url" content="http://abroadkhabar.com/" />
    @endif
    @if(isset($post_export))
        <meta property="og:description" content="{!! $post_export !!}" />
    @else
        <meta property="og:description" content="No.1 News Portal From Nepal" />
    @endif
    @if(isset($url_image))
        <meta property="og:image" content="{{asset($url_image->post_image())}}" alt="{{ $url_image->post_image_alt() }}">
    @else
        <meta property="og:image" content="">
    @endif
    @if(isset($title))
        <meta property="og:headline" content="{!! $title !!}" />
    @else
        <meta property="og:headline" content="abroadkhabarnews" />
    @endif
    <meta property="og:image:width" content="720">
    <meta property="og:image:height" content="440">
    <meta property="og:site_name" content="{{url('')}}" />
    @if(isset($description))
        <!--<meta name="twitter:description" content="{{$description}}">-->
    @else
        <!--<meta name="twitter:description" content="">-->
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
    <meta name="twitter:site" content="@abroadkhabar" />
    <meta name="twitter:creator" content="@abroadkhabar" />
    <!--For Subscribe Button-->
    <script src="https://cdn.onesignal.com/sdks/OneSignalSDK.js" async=""></script>
    <script>
      window.OneSignal = window.OneSignal || [];
      OneSignal.push(function() {
        OneSignal.init({
          appId: "e0a2a2dd-1d78-4a34-b564-fbf9073753e9",
        });
      });
    </script>
    <!-- Google tag (gtag.js) -->
    <script async src="https://www.googletagmanager.com/gtag/js?id=G-SXBXXFY5XY"></script>
    <script>
      window.dataLayer = window.dataLayer || [];
      function gtag(){dataLayer.push(arguments);}
      gtag('js', new Date());
    
      gtag('config', 'G-SXBXXFY5XY');
    </script>
    {{-- Popup Ads --}}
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
    <script src='https://kit.fontawesome.com/a076d05399.js' crossorigin='anonymous'></script>
<script>
    function updateClock() {
        const now = new Date();
        const options = {
            hour: '2-digit',
            minute: '2-digit',
            second: '2-digit',
            hour12: true,
        };
        document.getElementById('liveTime').textContent = 
            now.toLocaleTimeString('en-US', options);
    }
    setInterval(updateClock, 1000);
    updateClock();
</script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

</head>

<body>
  <section class="header-content">
    <div class="news-bucket bg-white">
      <div class="news-row" style="background-color: #fff;padding-bottom: 1px;height: 40px !important;border-top: 1px solid #f1f1f1;border-bottom: 1px solid #f1f1f1;">
        <div class="col-md-6 col-6">
          <div class="nep-date" style="display:flex">


            <div id="english-time" style="font-size:14px;color:#333;font-weight:600;">
                <span id="liveTime"></span>
            </div>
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
                    <a href="{{ $link->youtube }}" target="_balack">
                    <i class="fab fa-youtube"></i>
                  </a>
                </li>
                <li class="social-icon">
                    <a href="{{ $link->instagram }}" target="_balack">
                        <i class="fab fa-instagram" style="background-color: #3f729b"></i>
                  </a>
                </li>
                <li class="social-icon">
                    <a href="{{ $link->tiktok }}" target="_blank">
                        <i class="fa-brands fa-tiktok" style="background-color: black;"></i>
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
      <div class="news-row pt-1 pb-1">

        {{-- Top Header 2nd Ads --}}
        {{-- <div class="col-md-4 mx-auto my-auto col-12 pt-2 pb-1">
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

        <div class="col-md-5 mx-auto my-auto col-12 pt-2 pb-1">
          <div class="main-logo">
                @isset($setting)
                <a href="{{ url('/') }}">
                    <img src="{{ asset($setting->logo) }}" alt="">
                </a>
                @endisset
          </div>
        </div>
        {{-- Top Header 1nd Ads --}}
        <div class="col-md-7 mx-auto my-auto col-12 pt-2 pb-1">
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


      </div>
    </div>
  </section>
  <section class="header-content">
    <div class="news-bucket bg-white shadow-sm">
      <div class="news-row scroll-top top_sticky" style="display: block">
        <nav class="main-navigation">
            <div class="feature-wrap sknavi" id="bg_filter">
                <div class="lht-wrap">
                  <div class="search-bucket bucket-btn">
                    <span class="search-icon">
                      <svg width="22" height="22" viewBox="0 0 20 20" xmlns="http://www.w3.org/2000/svg" data-svg="menu"><rect x="2" y="4" width="16" height="1"></rect><rect x="2" y="9" width="16" height="1"></rect><rect x="2" y="14" width="16" height="1"></rect></svg>
                    </span>
                  </div>
                </div>
            </div>



          {{-- <div class="toggle-menu"><span></span></div> --}}
            <ul id="mobile-menu" class="menu clearfix menuscroll">
            
                <li class="menu-item menu-item-home {{ request()->is('/') ? 'active-menu' : '' }}">
                    <a href="{{ url('/') }}">Home</a>
                </li>
            
                @isset($category)
                    @foreach ($category as $categorys)
            
                        @php
                            // parent category active when:
                            // 1. category slug active
                            // 2. OR any subcategory slug active
                            $subSlugs = $categorys->sub_category()->pluck('slag')->toArray();
                            $isActiveMain = request()->is($categorys->slag) || in_array(request()->path(), $subSlugs);
                        @endphp
            
                        @if ($categorys->sub_category()->where('status','active')->count() > 0)
                            <li class="horizontal-menu menu-item {{ $isActiveMain ? 'active-menu' : '' }}">
                                <a href="{{ route('category', $categorys->slag) }}">{{ $categorys->name }}</a>
            
                                <ul class="sub-menu">
                                    @foreach ($categorys->sub_category()->where('status','active')->where('display_nav','1')->orderby('sn','asc')->get() as $sub_cat)
                                        <li class="sub-menu-item {{ request()->is($sub_cat->slag) ? 'active-submenu' : '' }}">
                                            <a href="{{ route('category', $sub_cat->slag) }}">{{ $sub_cat->name }}</a>
                                        </li>
                                    @endforeach
                                </ul>
                            </li>
                        @else
                            <li class="menu-item {{ request()->is($categorys->slag) ? 'active-menu' : '' }}">
                                <a href="{{ route('category', $categorys->slag) }}">{{ $categorys->name }}</a>
                            </li>
                        @endif
            
                    @endforeach
                @endisset
                <!--<li class="menu-item menu-item-home {{ request()->is('/') ? 'menu' : '' }}">-->
                <!--    <a href="{{ url('/blog') }}">Blogs</a>-->
                <!--</li>-->
            
            </ul>


          <div class="feature-wrap">
            <div class="rht-wrap">
                <!--<div class="trend-update bucket-btn">-->
                <!--    <a target="" href="{{ url('/blogs') }}" aria-current="page"  style="color:#4d4545;font-size: 19px;" class="el-edition">-->
                <!--        Blogs-->
                <!--    </a>-->
                <!--</div>-->
                {{-- <div class="trend-update bucket-btn">
                    <a href="https://preeti.arthasarokar.com/" aria-current="page"  style="color:#fff" class="el-edition">
                        UNICODE
                    </a>
                </div> --}}
              <div class="search-bucket bucket-btn" id="search-click">
                <button type="submit" onclick="">
                  <i class="search-icon"><svg width="22" height="22" viewBox="0 0 20 20" xmlns="http://www.w3.org/2000/svg" data-svg="search"><circle fill="none" stroke="#000" stroke-width="1.1" cx="9" cy="9" r="7"></circle><path fill="none" stroke="#000" stroke-width="1.1" d="M14,14 L18,18 L14,14 Z"></path></svg></i>
                </button>
              </div>
              {{-- <div class="trend-update bucket-btn">
                <button type="submit" onclick="" class="waves-effect" data-toggle="modal" data-target="#Modal-trend">
                  <i class="fab fa-gripfire"></i>
                </button>
              </div> --}}
            </div>
            <div class="search-dropdown" id="search-pop" style="display: none;">
              <form method="GET" action="{{ route('search') }}">
                <div class="news-row" style="place-content: center;">
                  <span class="closeThis" id="cross-click"><i class="fas fa-times" style="color: white"></i></span>
                  <div clas="col-md-6 col-12">
                    <div class="field-space">
                      <input type="text" placeholder="" class="input-box" name="search" required/>
                    </div>
                  </div>
                  <div clas="col-md-6 col-12">
                    <div class="field-space">
                      <button type="submit" class="btn btn-submit">
                       <svg width="22" height="22" viewBox="0 0 20 20" xmlns="http://www.w3.org/2000/svg" data-svg="search"><circle fill="none" stroke="#fff" stroke-width="1.1" cx="9" cy="9" r="7"></circle><path fill="none" stroke="#fff" stroke-width="1.1" d="M14,14 L18,18 L14,14 Z"></path></svg>
                      </button>
                    </div>
                  </div>
                </div>
              </form>
            </div>
          </div>
          <div class="pk-sub-cat col-lg-4 col-md-6 col-12" id="sub_cat_p">
          </div>
        </nav>
      </div>
       <div class="vis_toc"></div>
        <div class="sticky-side-menus side-open">
            <span class="closeThes" style="display: inline;"><i class="fas fa-times"></i></span>
            <div class="sidemnu">
                <div class="offcanvas-bar">
                    <div class="sidebar-logo">
                        @isset($setting)
                        <a href="{{ url('/') }}">
                            <img src="{{ asset($setting->logo) }}" alt="" style="background-color:white">
                        </a>
                        @endisset
                    </div>
                    <div class="menu-main-container">
                        <ul id="primary-menu" class="menu" style="height: 550px; overflow-y: scroll;">
                        
                            <!-- Home -->
                            <li class="menuz-item {{ request()->is('/') ? 'active-menu' : '' }}">
                                <a href="{{ url('/') }}">Home</a>
                            </li>
                        
                            @isset($category)
                                @foreach ($category as $categorys)
                        
                                    @php
                                        // get subcategories
                                        $subCategories = $categorys->sub_category()
                                            ->where('status','active')
                                            ->where('display_nav','1')
                                            ->orderby('sn','asc')
                                            ->get();
                        
                                        // Active logic (same as main menu)
                                        $subSlugs = $subCategories->pluck('slag')->toArray();
                                        $isActiveMain = request()->is($categorys->slag) || in_array(request()->path(), $subSlugs);
                                    @endphp
                        
                                    @if ($subCategories->count() > 0)
                                        <li class="menuz-item menu-item-has-children {{ $isActiveMain ? 'active-menu' : '' }}">
                                            <a href="{{ route('category', $categorys->slag) }}">{{ $categorys->name }}</a>
                        
                                            <ul class="sub-menu">
                                                @foreach ($subCategories as $sub_cat)
                                                    <li class="menuz-item {{ request()->is($sub_cat->slag) ? 'active-submenu' : '' }}">
                                                        <a href="{{ route('category', $sub_cat->slag) }}">{{ $sub_cat->name }}</a>
                                                    </li>
                                                @endforeach
                                            </ul>
                        
                                            <span class="canvas-icon dropdown-toggle"></span>
                                        </li>
                        
                                    @else
                                        <li class="menuz-item {{ request()->is($categorys->slag) ? 'active-menu' : '' }}">
                                            <a href="{{ route('category', $categorys->slag) }}">{{ $categorys->name }}</a>
                                        </li>
                                    @endif
                        
                                @endforeach
                            @endisset
                            <!--<li class="menuz-item {{ request()->is('/') ? 'active-menu' : '' }}">-->
                            <!--    <a href="{{ url('/blog') }}">Blgos</a>-->
                            <!--</li>-->
                        </ul>

                    </div>
                </div>
            </div>
        </div>

            <!--Flash News-->
            <!--<div class="news-row">-->
            <!--    <div class="col-12" style="margin: 0;padding-left: 0;padding-right: 0;">-->
            <!--      <div class="trending-wrap" style="margin-top: -8px;">-->
            <!--        <ul class="trend-ul">-->
            <!--          <li class="trend-ultop" style="width: 30%;padding-top: 12px;padding-bottom: 5px;font-weight: 600;margin-top: 9px;">-->
            <!--          </li>-->
            <!--          <li style="width: 70%;font-weight: 600;">-->
            <!--            <marquee behavior="" direction="left" scrollamount="13" style="padding-top: 18px">-->
            <!--                @isset($trandingpostrunnings)-->
            <!--                @foreach ($trandingpostrunnings as $trandingporun)-->
            <!--                    <a href="{{ route('newsdetail', $trandingporun->post_slug) }}" style="color: black; padding-right:35px;font-size: 25px;color:white;">-->
            <!--                        #{{ $trandingporun->post_title }}-->
            <!--                    </a>-->
            <!--                @endforeach-->
            <!--                @endisset-->
            <!--            </marquee>-->
            <!--          </li>-->
            <!--        </ul>-->
            <!--      </div>-->
            <!--    </div>-->
            <!--</div>-->
    </div>
  </section>



  @yield('content')


    <!-- Skip Ads -->

    @isset($popupads)
    @if ($popupads->count() > 0)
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
{{-- popup ads left side --}}
      {{-- Popup Box Ads Left home & news page (150*150)   --}}
      <?php
      $pbalhnp = App\Models\Ads::where('adsposition_id','15')->where('status','active')->Orderby('sn','asc')->whereDate('display_to', '>=', now()->setTimezone('Asia/Kathmandu')->format('Y-m-d'))->take(5)->get();
      foreach($pbalhnp as $headera){
          $headera->viewcount += 1;
          $headera->save();
      }
      $pbalhnps = $pbalhnp;
  ?>
            @isset($pbalhnps)
            @if($pbalhnps->count() > 0)
  <div class="contentsticky-ad-left" id="left-ads-pop">
      <span class="sticky-close bk-icon" id="btn-hidden-ck">
          <svg width="22" height="22" viewBox="0 0 20 20" xmlns="http://www.w3.org/2000/svg" data-svg="close">
              <path fill="none" stroke="#fff" stroke-width="1.06" d="M16,16 L4,4"></path>
              <path fill="none" stroke="#fff" stroke-width="1.06" d="M16,4 L4,16"></path>
          </svg>
      </span>
      <div class="micky-position-wrap">
          <div class="micky-each-ads">
              <a href="{{ route('adsclickcount', $pbalhnps->first()->id) }}" target="_blank">
                  <img src="{{ asset($pbalhnps->first()->post_image()) }}" />
              </a>
          </div>
      </div>
  </div>
  @endif
  @endisset
  {{-- popup ads right side --}}
      {{-- Popup Box Ads right home & news page (150*150)   --}}
      <?php
      $pbarhnp = App\Models\Ads::where('adsposition_id','16')->where('status','active')->Orderby('sn','asc')->whereDate('display_to', '>=', now()->setTimezone('Asia/Kathmandu')->format('Y-m-d'))->take(5)->get();
      foreach($pbarhnp as $headera){
          $headera->viewcount += 1;
          $headera->save();
      }
      $pbarhnps = $pbarhnp;
  ?>
@isset($pbarhnps)
@if($pbarhnps->count() > 0)
  <div class="contentsticky-ad-right" id="right-ads-pop">
      <span class="sticky-close bk-icon" id="btn-hidden-ckright">
          <svg width="22" height="22" viewBox="0 0 20 20" xmlns="http://www.w3.org/2000/svg" data-svg="close">
              <path fill="none" stroke="#fff" stroke-width="1.06" d="M16,16 L4,4"></path>
              <path fill="none" stroke="#fff" stroke-width="1.06" d="M16,4 L4,16"></path>
          </svg>
      </span>
      <div class="micky-position-wrap">
          <div class="micky-each-ads">
            <a href="{{ route('adsclickcount', $pbarhnps->first()->id) }}" target="_blank">
                <img src="{{ asset($pbarhnps->first()->post_image()) }}" />
              </a>
          </div>
      </div>
  </div>
  @endif
  @endisset

  <footer class="bk-footer">
    <div class="news-bucket">
        <div class="footer-middle">
            <div class="news-row popdonw">
            {{-- Popup down long ads for home page ( 1000*100) --}}
            <?php
            $pdlafhp = App\Models\Ads::where('adsposition_id','17')->where('status','active')->Orderby('sn','asc')->whereDate('display_to', '>=', now()->setTimezone('Asia/Kathmandu')->format('Y-m-d'))->take(5)->get();
            foreach($pdlafhp as $headera){
                $headera->viewcount += 1;
                $headera->save();
            }
            $pdlafhps = $pdlafhp;
            // dd($pdlafhps);
            ?>
            @if($pdlafhps->count() > 0)
            <div class="news-row bannerSticky uk-text-center" id="bottom-ads-pop">
                <div class="footer-banner">
                    <div class="bannerSticky-desktop-view">
                        <span class="closebtn" id="btn-hidden-ckbottom">
                            <i class="uk-icon"><svg width="20" height="20" viewBox="0 0 20 20" xmlns="http://www.w3.org/2000/svg"
                                    data-svg="close">
                                    <path fill="none" stroke="#fff" stroke-width="1.06" d="M16,16 L4,4"></path>
                                    <path fill="none" stroke="#fff" stroke-width="1.06" d="M16,4 L4,16"></path>
                                </svg>
                            </i>
                        </span>
                    </div>
                    <div class="bannerSticky-mobile-view">
                        <div class="micky-position-wrap">
                            <div class="">
                                <a href="{{ route('adsclickcount', $pdlafhps->first()->id) }}" target="_blank">
                                    <img src="{{ asset($pdlafhps->first()->post_image()) }}" width="100%" />
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            @endisset
            </div>
            
            <hr>
            <div class="news-row" style="background-color: #004aad;padding: 25px;">
                <div class="col-sm-12 col-md-4 col-12 bk-grid-divide">
                    <div class="footer-contact-us mb-3">
                        @isset($setting)
                        <a href="{{ url('/') }}">
                            <img src="{{ asset($setting->logo) }}" alt="">
                        </a>
                        @endisset
                    </div>

                    {{-- <div class="app-download">
                        <h4 class="footer-title">
                            Download Our App
                        </h4>
                        <div class="app-logos">
                            <a href="" target="_blank" class="gplay">
                                <img src="https://www.nepalpress.com/wp-content/themes/nepalpress/assets/img/google-play.png" alt="">
                            </a>
                            <a href="" target="_blank" class="apple">
                                <img src="https://www.nepalpress.com/wp-content/themes/nepalpress/assets/img/app-store.png" alt="">
                            </a>
                        </div>
                    </div> --}}
                </div>
                <div class="col-sm-12 col-md-8 col-12 bk-grid-divide">
                    <div class="news-row">
                        <div class="col-md-7 col-12 col-sm-12 p-0">
                            <div class="footer-link">
                                <h4 class="footer-title">
                                    Our Team
                                </h4>
                                <div class="members-wrap">

                                    <div class="member-in">
                                        <span><strong>Chief Editor:</strong> Mandira Timsina</span>
                                    </div><br>
                                
                                    <div class="member-in">
                                        <span><strong>Director:</strong> CA Shree Hari Aacharya</span>
                                    </div><br>
                                
                                    <!-- अगर आगे और नाम जोड़ने हैं तो इसी format में add करें -->
                                    <!--
                                    <div class="member-in">
                                        <span><strong>Position:</strong> Name Here</span>
                                    </div><br>
                                    -->
                                
                                </div>

                            </div>
                        </div>
                        <div class="col-md-5 col-12 col-sm-12" style="padding-left:0px !important">
                            <h4 class="footer-title">
                                Contact Us
                            </h4>
                            <div class="members-wrap">

                                <div class="member-in">
                                    <span><strong>Location:</strong> Putalisadak, Kathmandu</span>
                                </div><br>
                            
                                <div class="member-in">
                                    <span><strong>Email:</strong> info@abroadkhabar.com</span>
                                </div><br>
                            
                                <div class="member-in">
                                    <span><strong>Phone:</strong> 9703723210 / 9863610637</span>
                                </div><br>
                            
                            </div>

                        </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
</footer>
 <button type="button" class="scroll-top" style="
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
        border: none;"><i class="fas fa-arrow-up"></i></button>

  <section id="copyright">
    <div class="news-bucket row-bg">
    <div class="news-rowbucw-bg row" style="border-top: solid 1px #c3884d;margin-right: 0;margin-left: 0">
        <div class="col-md-4  col-12 text-left">
            <div class="text-center" style="font-family: mukta,sans-serif !important;">
                © 2025 abroadkhabar.com सर्वाधिकार सुरक्षित
            </div>
        </div>
        <div class="col-md-4  col-12 text-left">
            <div class="text-center" style="font-family: mukta,sans-serif !important;">
                <a href="{{ url('/about-us') }}">About Us</a>
                <a href="{{ url('/contact-us') }}">Contact Us</a>
            </div>
        </div>
        <div class="col-md-4  col-12 text-right">
            <div class="text-center">
                Powered by: <a href="https://www.ppsgtech.com" target="_blank"><b>PPSG TECH Private Limited.</b></a>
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
    <script>

           // side-menu

        $(document).ready(function () {
            $(".sknavi").click(function () {
                $(".sticky-side-menus").toggle();
            });

        });

        $(document).mouseup(function (e) {
            var container = $(".sticky-side-menus");

            // if the target of the click isn't the container nor a descendant of the container
            if (!container.is(e.target) && container.has(e.target).length === 0) {
                container.hide();
                $(".vis_toc").removeClass("vis_toc_after");
            }
        });

        $(document).ready(function () {
            $(".closeThes").click(function () {
                $(".sticky-side-menus").hide();
                $(".vis_toc").removeClass("vis_toc_after");
            });

        });

        $(function() {
          $('.dropdown-toggles').on('click', function(e) {
            e.preventDefault();
            $('#toggle_submenu').toggle();
          });
        });

        $('#bg_filter').click(function (e) {
            e.preventDefault();
            console.log('clicked');
            $(".vis_toc").addClass("vis_toc_after");
            // $(".vis_toc").addClass(".cs-vis");
        });

        $(document).ready(function() {
        	var s = $(".news-header");
        	var pos = s.position();
        	$(window).scroll(function() {
        		var windowpos = $(window).scrollTop();
        		if (windowpos >= 400) {
        			s.addClass("header-sticky");
        		} else {
        			s.removeClass("header-sticky");
        		}
        	});
        });
    </script>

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

<script>
$(document).on("click", function (e) {
        if ($(e.target).is("p, img, a, span") === false) {
            $("#sub_cat_p").empty();
        }
    })</script>
<script>
    // topup ads left popup
    $('#btn-hidden-ck').click(function (e) {
        e.preventDefault();
        $('#left-ads-pop').hide();
        $('#btn-hidden-ck').hide();
    });
        // topup ads right popup
        $('#btn-hidden-ckright').click(function (e) {
        e.preventDefault();
        $('#right-ads-pop').hide();
        $('#btn-hidden-ckright').hide();
    });
    // bottom ads
    $('#btn-hidden-ckbottom').click(function (e) {
        e.preventDefault();
        $('#bottom-ads-pop').hide();
        $('#btn-hidden-ckbottom').hide();
    });
$(document).on("click", function (e) {
        if ($(e.target).is("p, img, a, span") === false) {
            $("#sub_cat_p").empty();
        }
    })</script>
<script>
    document.querySelectorAll('.dropdown-toggle').forEach(function(toggle) {
    toggle.addEventListener('click', function(e) {
        e.preventDefault();
        const parentLi = this.closest('li.menu-item-has-children');
        const submenu = parentLi.querySelector('.sub-menu');

        // Close other submenus
        document.querySelectorAll('.sub-menu').forEach(function(menu) {
            if(menu !== submenu) {
                menu.style.display = 'none';
            }
        });

        // Toggle current submenu
        if(submenu.style.display === 'block') {
            submenu.style.display = 'none';
        } else {
            submenu.style.display = 'block';
        }
    });
});

</script>
<script>
document.addEventListener("DOMContentLoaded", function() {
    const tagLinks = document.querySelectorAll(".scroll-to-tag");

    tagLinks.forEach(link => {
        link.addEventListener("click", function() {
            const tagWord = this.dataset.tag.toLowerCase();
            const paragraphs = document.querySelectorAll("p[id^='para-']");
            let targetPara = null;

            paragraphs.forEach(p => {
                if(!targetPara && p.textContent.toLowerCase().includes(tagWord)) {
                    targetPara = p;
                }
            });

            if(targetPara){
                targetPara.scrollIntoView({ behavior: "smooth", block: "start" });
                // Optional highlight
                targetPara.style.transition = "background 0.5s";
                targetPara.style.backgroundColor = "#fff3cd";
                setTimeout(() => { targetPara.style.backgroundColor = ""; }, 2000);
            }
        });
    });
});
</script>
<script>
document.addEventListener('DOMContentLoaded', function() {
    const tags = document.querySelectorAll('.tag-click');
    
    tags.forEach(tag => {
        tag.addEventListener('click', function() {
            const tagSlug = this.getAttribute('data-tag');
            const targetElement = document.querySelector('.tag-word[data-tag="' + tagSlug + '"]');
            
            if (targetElement) {
                targetElement.scrollIntoView({ 
                    behavior: 'smooth',
                    block: 'center'
                });
                
                // Highlight effect
                targetElement.style.backgroundColor = '#fff9c4';
                setTimeout(() => {
                    targetElement.style.backgroundColor = '';
                }, 2000);
            }
        });
    });
});
</script>

@yield('scripts')

</body>
</html>

