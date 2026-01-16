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
    $aboutus = App\Models\aboutus::all();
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
                @isset($aboutus)
                @if($aboutus->count() > 0)
<div class="col-md-12 col-12 news-cate-menu">
    <div class="pagegsection">
        <h3 style="    text-align: center;
    border-bottom: 1px solid red;
    padding: 11px;
    font-weight:700">About Us</h3>
        <!-- New About Details -->
        <div class="about-details mt-4">
            <p>
                Abroad Khabar is Nepal’s leading platform for Nepalese who are planning to study, work, and settle abroad. Think of us as that reliable source who gets you the latest trustworthy updates regarding abroad visa processes and opportunities. We share fully funded scholarships, real study-abroad options, step-by-step visa guides, and the newest job openings around the world. Our mission is to guide every dreamer from Nepal toward international success through verified news, practical tips, and real success stories.
            </p>
            <p>
                From Canada to Australia, the USA to Finland or the UK, we’ve got your back with honest advice, practical tips, and inspiring success stories from fellow Nepalese who’ve already made it to their dreams. Stick with Abroad Khabar, and let’s turn your “someday” into “I’m going!” together. Abroad Khabar is your trusted friend opening doors to the world for you!
            </p>

<!-- Director Message -->
<div class="director-message mt-5 d-flex flex-column flex-md-row align-items-start" 
     style="border: 1px solid red; padding: 20px;">

    <div class="director-image mb-3 mb-md-0 mr-md-3 text-center">
        <img src="{{ asset('director.png') }}" 
             alt="CA Shree Hari Aacharya" 
             class="img-fluid rounded" 
             style="max-width:150px;">
    </div>

    <div class="director-text">
        <h5><strong>Message from Director - CA Shree Hari Aacharya</strong></h5>
        <p>
            At Abroad Khabar, our mission is to empower students, youth, and the global Nepali community 
            through reliable news, educational insights, and international opportunities. 
            We aim to provide clear guidance, global awareness, and inspiring real-life stories 
            that help young people make smart decisions for their future.
        </p>
        <p>
            With a focus on education, career growth, and global connections, 
            we remain committed to uplifting our community and bridging Nepal with the wider world.
        </p>
    </div>

</div>

        </div>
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
