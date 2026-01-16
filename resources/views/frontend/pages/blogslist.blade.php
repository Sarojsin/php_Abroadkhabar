@extends('frontend.layouts.hf')
@section('content')

<section class="body-content">
    <div class="news-bucket bg-white">

        <div class="news-row pt-2">
            <div class="col-md-12 col-sm-12 col-12 p-0">

                <div class="news-row">

                    <!-- Blogs Section -->
                    <div class="col-md-12 col-sm-12 col-12">

                        <div class="row">

                            <!-- Decorative Blog Title -->
                            <div class="col-md-12 col-12 text-center mb-4">
                                <hr style="border-top:2px solid #3A6FF8;width:80px;margin:auto;">
                                <h1 style="
                                    font-size:30px;
                                    font-weight:700;
                                    color:#0b2c97;
                                    margin-top:10px;
                                    letter-spacing:1px;
                                ">
                                   Blogs by  {{ $user-> name }}  
                                </h1>
                                <hr style="border-top:2px solid #3A6FF8;width:80px;margin:auto;">
                                <br>
                            </div>

                            <!-- Users Loop -->
                            @foreach($posts as $user)
                            <div class="col-md-3 col-12 mb-4">

                                <a href="{{ route('newsdetail', $user->post_slug) }}" style="text-decoration:none;color:inherit;">  
                                    <!-- CLICKABLE LINK -->

                                    <div class="card p-3 shadow-lg text-center" 
                                        style="border-radius:12px;border:none;transition:0.3s;cursor:pointer;"
                                        onmouseover="this.style.transform='scale(1.03)';this.style.boxShadow='0 5px 18px rgba(0,0,0,.25)';"
                                        onmouseout="this.style.transform='scale(1)';this.style.boxShadow='';">

                                        <!-- Fallback Image if Null -->
                                        <img src="{{ asset($user->post_image()) }}" 
                                            style="width:100%;height:170px;object-fit:cover;border-radius:10px;">

                                        <h5 class="mt-3" style="font-weight:700;color:#222;">{{ $user->post_title }}</h5>

                                    </div>
                                </a>

                            </div>
                            @endforeach

                        </div>
                    </div>

                </div>

            </div>
        </div>

    </div>
</section>

@endsection
