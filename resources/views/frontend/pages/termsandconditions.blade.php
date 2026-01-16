@extends('frontend.layouts.hf')


<?php
    $nepalidate = new App\Http\Controllers\NepalidateController();
    $bodylongad = App\Models\Ads::where('adsposition_id','1')->where('status','active')->orderby('sn','asc')->get();
    foreach($bodylongad as $bodylonga){
        $bodylonga->viewcount += 1;
        $bodylonga->save();
    }
    $bodylongads = $bodylongad;

    $bodysidead = App\Models\Ads::where('adsposition_id','3')->where('status','active')->orderby('sn','asc')->get();
    foreach($bodysidead as $bodysidea){
        $bodysidea->viewcount += 1;
        $bodysidea->save();
    }
    $bodysideads = $bodysidead;
    $tajaupdate = App\Models\Post::where('post_status','active')->latest()->take(5)->get();
    $trandingpost = App\Models\Post::where('post_status','active')->latest()->take(3)->get();
    $termsandconditions = App\Models\termsandconditions::all();
?>

@section('content')

    <section class="body-content">
        <div class="news-bucket bg-white">

            {{-- BodyLongAds-1  --}}
            @isset($bodylongads)
            @if($bodylongads->count() > 0)
            <div class="news-row mb-30">
            <div class="ads-box">
                <a href="{{ $bodylongads->first()->url }}" target="_blank">
                    <img src="{{ asset($bodylongads->first()->post_image()) }}" alt="">
                </a>
            </div>
            </div>
            @endif
            @endisset
            <div class="news-row pt-2 pb-2">
                @isset($termsandconditions)
                @if($termsandconditions->count() > 0)
                <div class="col-md-12 col-12 news-cate-menu">
                    <div class="pagegsection">
                        {!! $termsandconditions->first()->termsandconditions !!}
                    </div>
                </div>
                @endisset
                @endif
            </div>
            {{-- BodyLongAds-2  --}}
            @isset($bodylongads)
            @if($bodylongads->skip(1)->count() > 0)
            <div class="news-row mb-30">
                <div class="ads-box">
                    <a href="{{ $bodylongads->skip(1)->first()->url }}" target="_blank">
                        <img src="{{ asset($bodylongads->skip(1)->first()->post_image()) }}" alt="">
                    </a>
                </div>
            </div>
            @endif
            @endisset
        </div>
    </section>

@endsection
