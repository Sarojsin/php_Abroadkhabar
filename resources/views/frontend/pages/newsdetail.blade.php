@extends('frontend.layouts.hf')


@section('content')

<?php
    $setting = App\Models\Setting::first();
    $nepalidate = new App\Http\Controllers\NepalidateController();
    $tajaupdate = App\Models\Post::where('post_status','active')->latest()->take(5)->get();
    $to = now()->format('Y/m/d');
    $from = \carbon\Carbon::now()->subDays(385)->format('Y/m/d');
    $trandingpost = App\Models\Post::where('post_status','active')->whereBetween('created_at',[$from, $to])->orderby('post_view','desc')->take(5)->get();
    $cat = App\Models\Category::where('status','active')->orderby('sn','asc')->get();
    $news = App\Models\Post::where('post_slug',$post_slug)->first();
    $news->post_view += 10;
    $news->update();
    $title = App\Models\Post::where('post_slug',$post_slug)->first()->post_title;
    $description = App\Models\Post::where('post_slug',$post_slug)->first()->post_content;
    $post_export = App\Models\Post::where('post_slug',$post_slug)->first()->post_export;
    $news_url = App\Models\Post::where('post_slug',$post_slug)->first()->post_slug;
    $url_image = $news;
    $postdetail = $news;


    $bodylongad = App\Models\Ads::where('adsposition_id','1')->where('status','active')->orderby('sn','asc')->get();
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
    $popupad =  App\Models\Ads::where('adsposition_id','18')->where('status','active')->whereDate('display_to', '>=', now()->setTimezone('Asia/Kathmandu')->format('Y-m-d'))->first();
    if($popupad != null){
        $popupad->viewcount += 1;
        $popupad->save();
    }
    $popupads = $popupad;

?>
<section class="body-content">
    <div class="news-bucket bg-white">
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
        <div class="news-row pt-2">
            @isset($postdetail)
            <div class="col-md-12 col-sm-12 col-12 p-0">
                <div class="entry-header clearfix">
                    <div class="news-header">
                        <h1 class="entry-title">
                            {{ $postdetail->post_title }}
                        </h1>
                    
                        @php
                            // Decode JSON tags
                            $tags = json_decode($postdetail->post_tags, true);
                        @endphp
                    
                        @if (!empty($tags)) 
                            <div class="news-tags mt-3">
                                @foreach ($tags as $tag)
                                    @if (!empty($tag['value']))
                                        <a href="#{{ Str::slug($tag['value'], '-') }}" 
                                           class="badge badge-primary mr-2"
                                           style="text-decoration:none; font-size:14px; padding:6px 10px; background:#0056b3; color:#fff; border-radius:20px;margin: 4px;">
                                            {{ ucfirst($tag['value']) }}
                                        </a>
                                    @endif
                                @endforeach
                            </div>
                        @endif
                    </div>
                    
                    {{-- Example post content where tags appear --}}
                    <div class="post-content mt-4" style="scroll-behavior: smooth;">
                        @if (!empty($tags))
                            @foreach ($tags as $tag)
                                @if (!empty($tag['value']))
                                    <!--<h3 id="{{ Str::slug($tag['value'], '-') }}" style="margin-top:60px; scroll-margin-top:100px;">-->
                                    <!--    {{ ucfirst($tag['value']) }}-->
                                    <!--</h3>-->
                                    <!--<p>-->
                                    <!--    Lorem ipsum content related to <strong>{{ ucfirst($tag['value']) }}</strong> goes here...-->
                                    <!--</p>-->
                                @endif
                            @endforeach
                        @endif
                    </div>

                    <!-- ShareThis END -->
                    <div class="post-header">
                        <div class="news-row">
                            <div class="col-md-6 col-12">
                                <span class="posted-on-nepali d-flex">
                                    <div class="post-user" style="margin: 3px;display:flex">
                                        
                                        <span class="show-nepali-date pt-2" style="display:block;">
                                            {{-- <img src="{{ asset("https://emustangnews.com/".$postdetail->Authorname ? $postdetail->Authorname->image : '') }}" class="img-fluid rounded-circle" style="max-width:50px;" alt=""> --}}
                                           {{ $postdetail->Authorname ? $postdetail->Authorname->name : '' }}
                                        </span>
                                    </div>
                                    <div class="post-date" style="margin: 12px;">
                                        <div>
                                            <i class="fas fa-history"></i>
                                            <span class="show-date">
                                                {{ $postdetail->created_at->format('F d, Y') }}
                                            </span>
                                            {{-- 
                                            <span class="show-view-count">
                                                <i class="fas fa-eye"></i>
                                                {{ $postdetail->post_view }}
                                            </span> 
                                            --}}
                                        </div>
                                    </div>

                                </span>
                            </div>
                            <div class="col-md-6 col-12">
                            <!-- ShareThis BEGIN -->
                            <div class="sharethis-inline-share-buttons"></div>
                            <!-- ShareThis END -->
                            </div>
                        </div>
                    </div>
                </div>
                <div class="entry-content">
                    <div class="news-row">
                        <div class="col-md-8 col-sm-12 col-12">
                          {{-- BodyLongAds-2  --}}
                    @isset($bodylongads)
                    @if($bodylongads->skip(1)->count() > 0)
                        <div class="news-row">
                            <div class="col-md-12 ads-box">
                                <a href="{{ route('adsclickcount', $bodylongads->skip(1)->first()->id) }}" target="_blank">
                                    <img class="" src="{{ asset($bodylongads->skip(1)->first()->post_image()) }}" alt="">
                                </a>
                            </div>
                        </div>
                    @endif
                    @endisset
                              <div class="entry-content-image pk-detail-img d-block p-0">
                                @isset($postdetail)
                                <a href="">
                                    <img src=" {{ asset($postdetail->post_image()) }}" alt="{{ $postdetail->post_image_alt() }}" title style="object-fit: cover;height:100%;background:none !important; padding:0px !important;">
                                </a>
                                @endisset
                            </div>
                    {{-- BodyLongAds-3  --}}
                    @isset($bodylongads)
                    @if($bodylongads->skip(2)->count() > 0)
                        <div class="news-row">
                            <div class="col-md-12 ads-box">
                                <a href="{{ route('adsclickcount', $bodylongads->skip(2)->first()->id) }}" target="_blank">
                                    <img class="" src="{{ asset($bodylongads->skip(2)->first()->post_image()) }}" alt="">
                                </a>
                            </div>
                        </div>
                    @endif
                    @endisset

                    <?php
                    $news_detail = $postdetail->post_content;
                    $seperate = explode('</p>',$news_detail);
                    $adsp = App\Models\Ads::where('adsposition_id','13')->orderby('sn','asc')->whereDate('display_to', '>=', now()->setTimezone('Asia/Kathmandu')->format('Y-m-d'))->take(12)->get();
                    foreach($adsp as $adsparagraph){
                        $adsparagraph->viewcount += 1;
                        $adsparagraph->save();
                    }
                    $ad = $adsp;
                    $ad_count = 0;
                        foreach($seperate as $key=>$n){
                        echo $n . '</p>';
                        if(($key % 2) == 0){
                            if(isset($ad[$ad_count])){
                            $output = '
                                <a href="'. route('adsclickcount', $ad[$ad_count]->id) .'" target="_blank">
                                <div class="ads-box">
                                    <img class="long-ad-image-njn lazy" src="'."/".$ad[$ad_count]->post_image() .'" alt="" srcset="">
                                </div>
                                </a>
                            ';
                            echo $output;
                            $ad_count += 1;
                            }
                        }
                        }
                    ?>
                        <div class="news-row">
                            <div class="col-md-12 col-12">
                            <!-- ShareThis BEGIN --><div class="sharethis-inline-reaction-buttons"></div><!-- ShareThis END -->
                            </div>
                        </div>
                        <!--<div class="news-row">-->
                        <!--    <div class="col-md-6 col-12">-->
                            <!-- ShareThis BEGIN -->
                        <!--    <div class="sharethis-inline-share-buttons"></div>-->
                            <!-- ShareThis END -->
                        <!--    </div>-->
                        <!--</div>-->
                        <div class="news-row">

                        {{-- BodyLongAds-4  --}}
                    @isset($bodylongads)
                    @if($bodylongads->skip(3)->count() > 0)
                        <div class="news-row">
                            <div class="col-md-12 ads-box">
                                <a href="{{ route('adsclickcount', $bodylongads->skip(3)->first()->id) }}" target="_blank">
                                    <img class="" src="{{ asset($bodylongads->skip(3)->first()->post_image()) }}" alt="">
                                </a>
                            </div>
                        </div>
                    @endif
                    @endisset

                    {{-- BodyLongAds-5  --}}
                            @isset($bodylongads)
                            @if($bodylongads->skip(4)->count() > 0)
                                <div class="news-row">
                                    <div class="col-md-12 ads-box">
                                        <a href="{{ route('adsclickcount', $bodylongads->skip(4)->first()->id) }}" target="_blank">
                                            <img class="" src="{{ asset($bodylongads->skip(4)->first()->post_image()) }}" alt="">
                                        </a>
                                    </div>
                                </div>
                            @endif
                            @endisset
                            <div class="container">
                                <div class="cn-sp-title-container" style="border-bottom: solid 6px #092e57;
                    display: flex;
                    padding-top: 20px;">
                                    <div class="cn-l-box cn-sm-title text-light" style="    padding: 8px 10px;
                    padding-right: 30px;
                    background-color: #092e57;
                    border-top-right-radius: 20px;
                    margin-bottom: -2px;
                    display: block;
                    font-size: 16px;
                    font-weight: 500;
                    color: #f8f9fa!important;">
                                        Feedback
                                    </div>
                                    <a href="javascript:void(0);" class="cn-r-box cn-sm-title text-light">
                                        <div class="cn-r-shape-b"></div>
                                    </a>
                                </div>
                                <form action="{{ route('newsdetail.feedback',['post_slug' => $news->post_slug]) }}" class="news-row pt-3">
                                    <div class="form-group col-6">
                                        <label for="name">Full Name *</label>
                                        <input type="text" name="name" id="name" class="form-control" placeholder="Enter Name">
                                    </div>
                                    <div class="form-group col-6">
                                        <label for="email">Email *</label>
                                        <input type="email" name="email" id="email" class="form-control" placeholder="Enter Email">
                                    </div>
                                    <div class="form-group col-12">
                                        <label for="comment">Description *</label>
                                        <textarea name="feedback" id="comment" class="form-control" placeholder="Enter Comment"></textarea>
                                    </div>
                                    <div class="col-12">
                                        <button type="submit" class="btn btn-square btn-primary" style="background-color:#092e57">Submit</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                        </div>
                        <div class="col-md-4 col-sm-12 col-12">
                            <!--<iframe src="https://www.facebook.com/plugins/page.php?href=https%3A%2F%2Fwww.facebook.com%2Fprofile.php%3Fid%3D100087049298936&tabs=timeline&width=500&height=500&small_header=true&adapt_container_width=true&hide_cover=false&show_facepile=true&appId=5799272886753647" width="500" height="500" style="border:none;overflow:hidden" scrolling="no" frameborder="0" allowfullscreen="true" allow="autoplay; clipboard-write; encrypted-media; picture-in-picture; web-share"></iframe>-->
                            {{-- BodySideAds-1  --}}
                @isset($bodysideads)
                @if($bodysideads->count() > 0)
                    <div class="ads-box">
                        <a href="{{ route('adsclickcount', $bodysideads->first()->id) }}" target="_blank">
                            <img class="lazy" src="{{ asset($bodysideads->first()->post_image()) }}" alt="">
                        </a>
                    </div>
                @endif
                @endisset
                {{-- BodySideAds-2  --}}
                @isset($bodysideads)
                @if($bodysideads->skip(1)->count() > 0)
                    <div class="ads-box">
                        <a href="{{ route('adsclickcount', $bodysideads->skip(1)->first()->id) }}" target="_blank">
                            <img class="lazy" src="{{ asset($bodysideads->skip(1)->first()->post_image()) }}" alt="">
                        </a>
                    </div>
                @endif
                @endisset
                {{-- BodySideAds-3  --}}
                @isset($bodysideads)
                @if($bodysideads->skip(2)->count() > 0)
                    <div class="ads-box">
                        <a href="{{ route('adsclickcount', $bodysideads->skip(2)->first()->id) }}" target="_blank">
                            <img class="lazy" src="{{ asset($bodysideads->skip(2)->first()->post_image()) }}" alt="">
                        </a>
                    </div>
                @endif
                @endisset
                {{-- BodySideAds-4  --}}
                @isset($bodysideads)
                @if($bodysideads->skip(3)->count() > 0)
                    <div class="ads-box">
                        <a href="{{ route('adsclickcount', $bodysideads->skip(3)->first()->id) }}" target="_blank">
                            <img class="lazy" src="{{ asset($bodysideads->skip(3)->first()->post_image()) }}" alt="">
                        </a>
                    </div>
                @endif
                @endisset
                
            </div>
                        </div>


                </div>

                </div>
            @endisset

        </div>
        <div class="news-row">
            <div class="col-md-12 col-12">
                {{-- Second Category News Section --}}
                <div class="misc-news mb-30">
                  @isset($trandingposts)
                  <div class="sec-news-title">
                    <a href="">
                      <span>
                        सम्बन्धित खवर
                      </span>
                    </a>
                  </div>
                  <div class="misc-news-wrap clearfix row">
                      @foreach ($trandingpost->take(4) as $trandingposts)
                      @php
                          $date = $nepalidate->get_nepali_date($trandingposts->created_at->setTimezone('Asia/Kathmandu')->format('Y'), $trandingposts->created_at->setTimezone('Asia/Kathmandu')->format('m'), $trandingposts->created_at->setTimezone('Asia/Kathmandu')->format('d'));
                          $dates = $date['d'] . ' ' . $date['M'] . ' ' . $date['y']  ;
                      @endphp
                      <div class="col-md-3 col-12 mb-20">
                        <div class="ms-news-box news-post">
                          <div class="ms-thumb-wrap">
                              <a href="{{ route('newsdetail', $trandingposts->post_slug) }}" class="ms-thumb">
                                  <img class="alignnone size-full" src="{{ asset($trandingposts->post_image()) }}" alt="{{ $trandingposts->post_image_alt() }}">
                              </a>
                            <div class="ms-term-name">
                                <div class="post-date">
                                    <div>
                                      <i class="far fa-calendar-alt" style="color: white !important"></i>
                                      <span class="show-nepali-date" style="color: white !important">
                                        {{ $dates }}
                                      </span>
                                    </div>
                                </div>
                            </div>
                          </div>
                          <h2 class="news-title text-center p-1">
                              <a href="{{ route('newsdetail', $trandingposts->post_slug) }}"> {!! Str::words($trandingposts->post_title, 10,'....')  !!} </a>
                          </h2>
                        </div>
                      </div>
                      @endforeach
                    </div>
                  </div>
                  @endisset
            </div>
        </div>
    </div>
</section>


@endsection

@section('scripts')
  {{-- For Social Sahre code --}}
  <script type='text/javascript' src='https://platform-api.sharethis.com/js/sharethis.js#property=692f23e9c51d7643d914383e&product=sop' async='async'></script>
  <div id="fb-root"></div>
    <script async defer crossorigin="anonymous" src="https://connect.facebook.net/en_US/sdk.js#xfbml=1&version=v11.0&appId=2897094240575006&autoLogAppEvents=1" nonce="aQPnfbRt"></script>
@endsection
