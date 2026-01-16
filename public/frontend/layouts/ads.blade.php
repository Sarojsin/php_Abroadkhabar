
Top Head Ads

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
<div class="col-md-8 col-12  pt-2 pb-1">
    {{-- Top Header 2nd Ads --}}
    @isset($headerads)
    @if($headerads->skip(1)->count() > 0)
      <div class="ads-bucket">
        <a href="{{ route('adsclickcount', $headerads->skip(1)->first()->id) }}" target="_blank">
            <img src="{{ asset($headerads->skip(1)->first()->post_image()) }}" alt="">
        </a>
      </div>
    @endif
    @endisset
</div>
<div class="col-md-12 col-12  pt-2 pb-1">
    {{-- Top Header 3nd Ads --}}
    @isset($headerads)
    @if($headerads->skip(2)->count() > 0)
        <div class="ads-bucket">
        <a href="{{ $headerads->skip(2)->first()->url }}" target="_blank">
            <img src="{{ asset($headerads->skip(2)->first()->post_image()) }}" alt="">
        </a>
        </div>
    @endif
    @endisset
</div>


Body Long Ads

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

Body Side Ads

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
{{-- BodySideAds-3  --}}
@isset($bodysideads)
@if($bodysideads->skip(2)->count() > 0)
    <div class="ads-box">
        <a href="{{ route('adsclickcount', $bodysideads->skip(2)->first()->id) }}" target="_blank">
            <img class="lazy" data-src="{{ asset($bodysideads->skip(2)->first()->post_image()) }}" alt="">
        </a>
    </div>
@endif
@endisset
{{-- BodySideAds-4  --}}
@isset($bodysideads)
@if($bodysideads->skip(3)->count() > 0)
    <div class="ads-box">
        <a href="{{ route('adsclickcount', $bodysideads->skip(3)->first()->id) }}" target="_blank">
            <img class="lazy" data-src="{{ asset($bodysideads->skip(3)->first()->post_image()) }}" alt="">
        </a>
    </div>
@endif
@endisset
{{-- BodySideAds-5  --}}
@isset($bodysideads)
@if($bodysideads->skip(4)->count() > 0)
    <div class="ads-box">
        <a href="{{ route('adsclickcount', $bodysideads->skip(4)->first()->id) }}" target="_blank">
            <img class="lazy" data-src="{{ asset($bodysideads->skip(4)->first()->post_image()) }}" alt="">
        </a>
    </div>
@endif
@endisset
{{-- BodySideAds-6  --}}
@isset($bodysideads)
@if($bodysideads->skip(5)->count() > 0)
    <div class="ads-box">
        <a href="{{ route('adsclickcount', $bodysideads->skip(5)->first()->id) }}" target="_blank">
            <img class="lazy" data-src="{{ asset($bodysideads->skip(5)->first()->post_image()) }}" alt="">
        </a>
    </div>
@endif
@endisset




    {{-- Nepali Date --}}
    <div class="post-date">
        <div>
          <i class="fa fa-clock"></i>
          <span class="show-nepali-date">
            {{ $nepalidate->diffForHuman_nepaliConvert(\Carbon\Carbon::parse($trandingpostshf->created_at)->diffForHumans()) }}
          </span>
        </div>
    </div>
    {{-- English Date --}}
    <div class="post-date">
        <div>
          <i class="fa fa-clock"></i>
          <span class="show-nepali-date">
            {{ $postdetail->created_at->format('M d, Y h:i A') }}
          </span>
        </div>
    </div>
















      {{-- Provance News Section --}}
      {{-- <div class="news-row">
        <div class="col-md-8 col-12">
          <div class="up-news mb-30 clearfix">
            <div class="sec-news-title">
                @isset($provancecat)
              <a href="{{ route('category', $provancecat->slag) }}">
                <span>
                  {{ $provancecat->name }}
                </span>
              </a>
                @endisset
              <nav style="float: right; padding: 8px 0;">
                <div class="nav nav-tab navi-tab" id="nav-tab" role="tablist">
                    @isset($provancecat)
                    <?php
                        $provancesubcat = $provancecat->sub_category()->where('status','active')->get();
                    ?>
                    @foreach ($provancesubcat as $provancesubcategoryname)

                    <a class="nav-item {{ $loop->index == 0 ? 'show active' : '' }}" id="nav-ek-tab" data-toggle="tab" href="#nav-ek{{ $loop->index }}" role="tab"
                      aria-controls="nav-ek" aria-selected="true"> {{ $provancesubcategoryname->name }} </a>

                    @endforeach
                    @endisset
                </div>
              </nav>

            </div>

            <div class="misc-news-wrap clearfix">
              <div class="tab-content" id="nav-tabContent">
                @isset($provancecat)
                <?php
                    $provancesubcat = $provancecat->sub_category()->where('status','active')->get();
                ?>
                @foreach ($provancesubcat as $provancesubcategory)
                <?php
                    $provancesubcatnewsdata = $provancesubcategory->posts()->orderby('id','desc')->get();
                ?>
                <div class="tab-pane fade {{ $loop->index == 0 ? 'show active' : '' }}" id="nav-ek{{ $loop->index }}" role="tabpanel" aria-labelledby="nav-ek-tab">
                    <?php
                        $provancesubcatnewsdatafirstpost = $provancesubcatnewsdata->take(2);
                        $provancesubcatnewsdataotherpost = $provancesubcatnewsdata->skip(2)->take(5);
                    ?>
                    <div class="news-row" style="margin: 0 -15px;">
                      <div class="col-md-6 col-12">
                          @isset($provancesubcatnewsdatafirstpost)
                          @foreach ($provancesubcatnewsdatafirstpost as $provancesubcatnewsdatafirstposts)
                          <div class="news-post">
                            <div class="basic-thumb">
                              <a href="{{ route('newsdetail', $provancesubcatnewsdatafirstposts->post_slug) }}">
                                <img loading="lazy" class="alignnone size-full lazy" data-src="{{ asset($provancesubcatnewsdatafirstposts->post_image()) }}" alt="">
                              </a>
                            </div>
                            <h2 class="news-title text-center pt-2">
                              <a href="{{ route('newsdetail', $provancesubcatnewsdatafirstposts->post_slug) }}"> {!! Str::words($provancesubcatnewsdatafirstposts->post_title, 8,'....')  !!}</a>
                            </h2>
                            <p class="text-center">
                            </p>
                              <div class="post-date" style="text-align: center">
                              <div>
                                  <i class="far fa-calendar-alt"></i>
                                  <span class="show-nepali-date">
                                  {{ $provancesubcatnewsdatafirstposts->created_at->format('M d, Y h:i A') }}
                                  </span>
                              </div>
                              </div>
                          </div>
                          @endforeach
                          @endisset
                      </div>

                      <div class="col-md-6 col-12">
                      @foreach ($provancesubcatnewsdataotherpost as $provancesubcatnewsdataotherpost)
                        <div class="news-post clearfix pt-1 pb-1">
                          <div class="thumb Float-Left">
                            <a href="{{ route('newsdetail', $provancesubcatnewsdataotherpost->post_slug) }}">
                              <img loading="lazy" class="alignnone size-full lazy" data-src="{{ asset($provancesubcatnewsdataotherpost->post_image()) }}" alt="">
                            </a>
                          </div>
                          <h2 class="news-title">
                            <a href="{{ route('newsdetail', $provancesubcatnewsdataotherpost->post_slug) }}"> {!! Str::words($provancesubcatnewsdataotherpost->post_title, 8,'....')  !!}</a>
                          </h2>
                          <div class="post-date">
                            <div>
                              <i class="far fa-calendar-alt"></i>
                              <span class="show-nepali-date">
                                {{ $provancesubcatnewsdataotherpost->created_at->format('M d, Y h:i A') }}
                              </span>
                            </div>
                          </div>
                        </div>
                      @endforeach

                      </div>
                    </div>
                  </div>
                @endforeach
                @endisset

              </div>
            </div>
          </div>
        </div>
        <div class="col-md-4 col-12 up-news">
            {{-- BodySideAds-3  --}}
            {{-- @isset($bodysideads)
            @if($bodysideads->skip(2)->count() > 0)
            <div class="ads-box">
                <a href="{{ $bodysideads->skip(2)->first()->url }}" target="_blank">
                    <img class="lazy" data-src="{{ asset($bodysideads->skip(2)->first()->post_image()) }}" alt="">
                </a>
            </div>
            @endif
            @endisset
            {{-- BodySideAds-4  --}}
            {{-- @isset($bodysideads)
            @if($bodysideads->skip(3)->count() > 0)
            <div class="ads-box">
                <a href="{{ $bodysideads->skip(3)->first()->url }}" target="_blank">
                    <img class="lazy" data-src="{{ asset($bodysideads->skip(3)->first()->post_image()) }}" alt="">
                </a>
            </div>
            @endif
            @endisset
        </div> --}}
      {{-- </div> --}}

      {{-- Video Section --}}
      {{-- <div class="news-row">
        <div class="col-md-12 col-12 news-cate-menu">
            <div class="pagegsection">
                <div class="">
                    <div class="">
                        <div class="center-title pt-4">
                            <span class="title-line-left" style="width: 42% !important"></span>
                            <a href="#">
                            </a><h4 class="style-01 samanaheader"><a href="#">
                            </a><ul class="post-categories"><a href="#">
                            </a><li><a href="#"></a><a href="https://kanchan24.com/?cat=3" rel="category">
                               <b>LIVE NEPAL TELEVISION</b>
                            </a></li></ul>
                            </h4>
                            <span class="title-line-right" style="width: 42% !important"></span>
                        </div>
                        <div class="row photos">
                            <div class="col-sm-3 col-md-3 col-lg-3 item">
                                @isset($videofirst)
                                @if($videofirst->count() > 0)
                                    @foreach($videofirst as $videofir)
                                        <a href="{{ $videofir->video }}" data-lightbox="photos" class="vid">
                                            <div class="container videosidefixed pb-3">
                                                <div class="container videosidefixed pb-3">
                                                {!! $videofir->video !!}
                                            </div>
                                        </div>
                                        </a>
                                    @endforeach
                                @endif
                                @endisset
                            </div>
                            <div class="col-sm-6 col-md-6 col-lg-6 item">
                                @isset($videosecond)
                                @if($videosecond->count() > 0)
                                <a href="{{ $videosecond->video }}" data-lightbox="photos" class="vid">
                                    <div class="container videosidefixed-center px-0">
                                        {!! $videosecond->video !!}
                                    </div>
                                </a>
                                @endif
                                @endisset
                            </div>
                            <div class="col-sm-3 col-md-3 col-lg-3 item">
                                @isset($videothird)
                                @if($videothird->count() > 0)
                                @foreach($videothird as $videothir)
                                <a href="{{ $videothir->video }}" data-lightbox="photos" class="vid">
                                    <div class="container videosidefixed pb-3">
                                        <div class="container videosidefixed pb-3">
                                        {!! $videothir->video !!}
                                    </div>
                                </div>
                                </a>
                                @endforeach
                                @endif
                                @endisset
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
      </div> --}}
      {{-- end Video Section --}}
