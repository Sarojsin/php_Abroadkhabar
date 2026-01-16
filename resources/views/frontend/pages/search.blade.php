@extends('frontend.layouts.hf')
@section('content')
<?php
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
?>

<section class="body-content">
    <div class="news-bucket bg-white">
        <div class="news-row pt-2"><hr>
            <div class="col-md-8 col-12 news-cate-menu">
                <ul>
                    @isset($posts)
                    @foreach ($posts as $poltlists)
                    @php
                        $nepalidate = new App\Http\Controllers\NepalidateController();
                        $date = $nepalidate->get_nepali_date($poltlists->created_at->setTimezone('Asia/Kathmandu')->format('Y'),
                        $poltlists->created_at->setTimezone('Asia/Kathmandu')->format('m'),
                        $poltlists->created_at->setTimezone('Asia/Kathmandu')->format('d'));
                        $dates = $date['d'] . ' ' . $date['M'] . ' ' . $date['y']  ;
                    @endphp
                    <li style="margin-top: 10px !important;margin-bottom: 10px !important;">
                        <div class="news-post clearfix deco-left">
                            <a href="{{ route('newsdetail', $poltlists->post_slug) }}">
                                <div class="thumb Float-Left">
                                  <a href="{{ route('newsdetail', $poltlists->post_slug) }}">
                                    <img src="{{ asset( $poltlists->post_image() ) }}" alt="{{ $poltlists->post_image_alt() }}">
                                  </a>
                                </div>
                                <h2 class="news-title">
                                    <a href="{{ route('newsdetail', $poltlists->post_slug) }}">
                                    {!! Str::words($poltlists->post_title, 15,'....')  !!}
                                    </a>
                                </h2>
                                <div class="post-date">
                                    <div>
                                      <i class="far fa-calendar-alt"></i>
                                      <span class="show-nepali-date">
                                        <a href="{{ route('newsdetail', $poltlists->post_slug) }}">
                                            {{ $dates }}
                                        </a>
                                      </span>
                                    </div>
                                </div>
                            </a>
                        </div>
                    </li>
                    @endforeach
                    {{ $posts->links() }}
                    @endisset
                </ul>
            </div>
            <div class="col-md-4 col-12">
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
              {{-- BodySideAds-5  --}}
              @isset($bodysideads)
              @if($bodysideads->skip(4)->count() > 0)
                  <div class="ads-box">
                      <a href="{{ route('adsclickcount', $bodysideads->skip(4)->first()->id) }}" target="_blank">
                          <img class="lazy" src="{{ asset($bodysideads->skip(4)->first()->post_image()) }}" alt="">
                      </a>
                  </div>
              @endif
              @endisset
              {{-- BodySideAds-6  --}}
              @isset($bodysideads)
              @if($bodysideads->skip(5)->count() > 0)
                  <div class="ads-box">
                      <a href="{{ route('adsclickcount', $bodysideads->skip(5)->first()->id) }}" target="_blank">
                          <img class="lazy" src="{{ asset($bodysideads->skip(5)->first()->post_image()) }}" alt="">
                      </a>
                  </div>
              @endif
              @endisset
            </div>
        </div>
    </div>
</section>

@endsection
