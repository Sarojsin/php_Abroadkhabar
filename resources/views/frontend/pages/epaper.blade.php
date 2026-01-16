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
    $epaper = App\Models\Epaper::where('status','active')->orderby('id','desc')->paginate(12);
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
            <div class="news-row pt-2">
                <div class="col-md-12 col-12 news-cate-menu">
                    <div class=" pagegsection">
                        <div class="row">
                            <div class="">
                                <div class="intro p-2">
                                    <h2 class="text-center" style="font-size:20px"><b>Epaper</b></h2><hr>
                                </div>
                                <div class="row">
                                    @isset($epaper)
                                        @foreach ($epaper as $post)

                                            <div class="col-lg-3 col-md-3 col-xs-6">
                                                <a href="{{ asset($post->image) }}" class="fancybox" rel="ligthbox" style="text-align: center">
                                                    <!--<img  src="{{ asset($post->image) }}" class="zoom img-fluid "  alt="">-->
                                                <a href="{{ asset($post->image) }}" class="fancybox" rel="ligthbox" style="text-align:center">Date:- {{ date('d-m-Y', strtotime($post->created_at)) }}</a>

                                                    <iframe src="{{ asset($post->image) }}" style="width:100%; height:100px;" frameborder="0"></iframe>
                                                    <button type="button" class="btn btn-info" style="width:100%"><a href="{{ asset($post->image) }}" class="fancybox" rel="ligthbox" style="color:white">View</a></button>
                                                </a>
                                            </div>
                                        @endforeach
                                    @endisset
                                    {{ $epaper->links() }}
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
