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
    $tiktok = App\Models\Tiktok::where('status','active')->orderby('id','desc')->paginate(4);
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
            <div class="news-row">
                <div class="col-md-12">
                    <div class="big-news" style="background: repeat #e3e3e3;"><hr>
                        <div class="center-title">
                            <span class="title-line-left"></span>
                            <a href="#">
                            </a><h4 class="style-01 samanaheader" style="background-color: #000000;"><a href="#">
                            </a><ul class="post-categories"><a href="#">
                            </a><li><a href="#"></a><a href="" rel="category">
                                <img class=""  src="{{ asset('frontend/images/tiktok.gif') }}" alt="" width="20%">
                            </a></li></ul>
                            </h4>
                            <span class="title-line-right"></span>
                        </div>
                            <div class="row big-news-wrap clearfix" style="display: flex">
                                @if($tiktok != null)
                                @foreach ($tiktok as $tiktokv)
                                <div class="col-md-3 pt-2">
                                {!! $tiktokv->tiktok !!}
                                </div>
                                @endforeach
                                @endif
                                {{ $tiktok->links() }}
                            </div><hr>
                    </div>
                </div>
            </div>

        </div>
    </section>
    @section('scripts')
    <script src="https://cdnjs.cloudflare.com/ajax/libs/lightbox2/2.8.2/js/lightbox.min.js"></script>
    @endsection
@endsection
