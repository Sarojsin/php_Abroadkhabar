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


<div class="news-row"><hr>
    <div class="col-12">
      <div class="news-type1">
          <img class=""  src="{{ asset('frontend/images/tiktok.png') }}" alt="" width="100%">
      </div>
    </div>
      <div class="col-md-12">
          <div class="big-news" style="background: repeat #e3e3e3;">
                  <div class="row big-news-wrap clearfix" style="display: flex">
                      @if($tiktok != null)
                      @foreach ($tiktok as $tiktokv)
                      <div class="col-md-3 pt-2">
                       {!! $tiktokv->tiktok !!}
                      </div>
                      @endforeach
                      @endif
                      <br>
                      <div class="tiktokview" style="background: repeat #e3e3e3;display:flex;">
                          <a class="page-link" href="https://livenepaltv.com/tiktokvideo"><input type="button" value="VIEW_ALL" /></a><a class="page-link" href="https://livenepaltv.com/tiktokvideo" rel="next" aria-label="Next »">›</a>
                      </div>
                  </div><hr>
          </div>
      </div>
  </div>
