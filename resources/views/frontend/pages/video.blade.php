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
    $video = App\Models\Video::where('status','active')->orderby('id','desc')->paginate(9);
    use Illuminate\Pagination\Paginator;
    Paginator::useBootstrap();
?>
@section('content')
    @section('links')
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/lightbox2/2.8.2/css/lightbox.min.css">
        <style>
            .lightbox{
                display:none;
            }
            .vid iframe{
                width:100%;
            }
        </style>
    @endsection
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
            <div class="news-row">
                <div class="col-md-12 col-12 news-cate-menu">
                    <div class="pagegsection">
                        <div class="">
                            <div class="">
                            <div class=""><hr>
                                <div class="intro">
                                    <h2 class="text-center" style="color:black;font-size:20px; padding:0">भिडियो</h2>
                                </div><hr>
                                <div class="row photos">
                                    @isset($video)
                                    @foreach($video as $videos)
                                        <div class="col-sm-6 col-md-6 col-lg-6 col-12 item videoforvideopage"><a href="{{ $videos->video }}" data-lightbox="photos" class="vid">{!! $videos->video !!}</a></div>
                                    @endforeach
                                    @endisset
                                        {{ $video->links() }}
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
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
    @section('scripts')
    <script src="https://cdnjs.cloudflare.com/ajax/libs/lightbox2/2.8.2/js/lightbox.min.js"></script>
    @endsection
@endsection
