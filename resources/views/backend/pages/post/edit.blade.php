@extends('backend.layout.master')
@section('title', 'Edit-Post')
@section('main-content')

<div class="container-fluid  dashboard-content">

    <form action="{{ route('post.update', $data['id']) }}" id="" method="POST" enctype="multipart/form-data">
        @csrf
    <div class="row">
        <div class="col-md-8 col-12">
            <div class="card">
                <h5 class="card-header">Add post</h5>
                @error('name')
                <div class="alert alert-danger" role="alert">
                    <strong>{{ $message }}</strong>
                </div>
                @enderror
                @error('email')
                    <div class="alert alert-danger" role="alert">
                        <strong>{{ $message }}</strong>
                    </div>
                @enderror
                @error('phone')
                    <div class="alert alert-danger" role="alert">
                        <strong>{{ $message }}</strong>
                    </div>
                @enderror
                @error('password')
                <div class="alert alert-danger" role="alert">
                    <strong>{{ $message }}</strong>
                </div>
                @enderror
                @error('role')
                <div class="alert alert-danger" role="alert">
                    <strong>{{ $message }}</strong>
                </div>
                @enderror
                @if (session('status'))
                    <div class="alert alert-success" role="alert">
                        <strong>{{ session('status') }}</strong>
                    </div>
                @endif
                <div class="card-body">
                        <div class="form-group">
                            <label for="catname">Post Title</label>
                            <input type="text" value="{{$data['post_title']}}"  name="post_title" class="form-control" id="catname12" placeholder="post_title">
                        </div>
                        <div class="form-group">
                            <label for="catname">Sub Title or Export</label>
                            <input type="text" name="post_export" value="{{$data['post_export']}}" class="form-control" id="catname12" placeholder="post_export">
                        </div>
                        <div class="form-group">
                            <label for="catname">Author</label>
                            <?php
                                $users = DB::table('users')->where('role','user')
                                ->orwhere('role','Editor')
                                ->orwhere('role','Author')
                                ->orwhere('role','Admin')
                                ->get();
                            ?>
                            <select class="form-control" name="post_author">
                                @foreach($users as $user)
                                    <option value="{{ $user->id }}" {{ $data['post_author'] == $user->id ? 'selected' : '' }}>{{ $user->name }}</option>
                                @endforeach
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="catname"></label>
                            <textarea  type="text" name="post_content" class="form-control" id="summernote" placeholder="post_content"> {{$data['post_content']}} </textarea>
                        </div>
                        <section id='section-dropdown-tags'>
                                        <style contenteditable>
                                        .tags-look .tagify__dropdown__item{
                                        display: inline-block;
                                        border-radius: 3px;
                                        padding: .3em .5em;
                                        border: 1px solid #CCC;
                                        background: #F3F3F3;
                                        margin: .2em;
                                        font-size: .85em;
                                        color: black;
                                        transition: 0s;
                                        }

                                        .tags-look .tagify__dropdown__item--active{
                                        color: black;
                                        }

                                        .tags-look .tagify__dropdown__item:hover{
                                        background: lightyellow;
                                        border-color: gold;
                                        }
                                        </style>
                            <aside class='rightSide'>
                                <label for="catname">Tags</label>
                                <input name='post_tags'  class='tagify--custom-dropdown' placeholder='write some tags' value=''>
                                <p style="text-align: right">Separate tags with commas</p>
                            </aside>
                        </section>
                        <div class="row pt-2">
                            <div class="col-sm-12 pl-0">
                                <p class="text-center">
                                    <button type="submit" name="submit" class="btn btn-space btn-primary">Publish</button>
                                    <a href="{{ url('/admin/post') }}" class="btn btn-space btn-danger"> Back </a>
                                </p>
                            </div>
                        </div>
                </div>
            </div>
        </div>
        <div class="col-md-4 col-12">
            <div class="card">
                <h5 class="card-header">Publish</h5>
                <div class="tab-content  pl-3 pt-2" id="myTabContent">
                    <div class="tab-pane fade show active text-align form-new" id="home" role="tabpanel" aria-labelledby="home-tab">
                            <div class="form-group">
                                <input type="radio"  class="d-inline" name="post_status" value="active" id="publish" checked>
                                <label class="nested_label active" for="publish">Visibility: Public</label>
                            </div>
                            <div class="form-group">
                                <input type="radio"  class="d-inline"  name="post_status" value="inactive" id="draft">
                                <label class="nested_label" for="draft">Status: Draft</label>
                            </div>
                            {{-- <div class="form-group">
                                <input type="checkbox"  class="d-inline"  name="is_main" {{ $data['is_main'] == 1 ? 'checked' : '' }} value="1" id="is_main">
                                <label class="nested_label" for="is_main">Is Main</label>
                            </div> --}}
                            <hr>
                            <div class="form-group">
                                <input type="checkbox"  class="d-inline"  name="is_featured" {{ $data['is_main'] == 1 ? 'checked' : '' }} value="1" id="is_featured">
                                <label class="nested_label" for="is_featured">Is BREAKING</label>
                            </div>
                    </div>
                </div>
            </div>
            <div class="card pr-4 pl-4">
                <h5 class="card-header">Select Categories </h5>                      <hr>
                <div class="card" style="height: 400px;overflow-x: hidden;overflow-y: scroll;">
                <ul class="nav nav-tabs nav-justified" id="myTab" role="tablist" style="background-color: #efeff6;">
                    <li class="nav-item">
                        <a class="nav-link active" id="home-tab" data-toggle="tab" href="#home" role="tab" aria-controls="home" aria-selected="true"> All Categories </a>
                    </li>
                </ul>
                <div class="tab-content p-2" id="myTabContent">
                    <div class="tab-pane fade show active text-align form-new" id="home" role="tabpanel" aria-labelledby="home-tab">

                            @isset($categories)
                                @foreach ($categories as $cat)
                                    <div class="form-group">
                                        <input type="checkbox" id="{{ $cat->id }}abc"  name="categories[]" value="{{ $cat->id }}"
                                            @php
                                                if($edit->categories()->where('category_id',$cat->id)->first() != null)
                                                {
                                                    echo 'checked';
                                                }
                                            @endphp
                                            >
                                        <label class="nested_label" for="{{ $cat->id }}abc">{{ $cat->name }}</label>
                                        @isset($cat->sub_category)
                                            <ul style="list-style: none">
                                                @foreach ($cat->sub_category as $s_cat)
                                                    <li>
                                                        <div class="form-group">
                                                            <input type="checkbox" id="{{ $s_cat->id }}abc" name="categories[]" value="{{ $s_cat->id }}"
                                                            @php
                                                                if($edit->categories()->where('category_id',$s_cat->id)->first() != null)
                                                                {
                                                                    echo 'checked';
                                                                }
                                                            @endphp
                                                            >
                                                            <label class="nested_label" for="{{ $s_cat->id }}abc">{{ $s_cat->name }}</label>
                                                        </div>
                                                    </li>
                                                @endforeach
                                            </ul>
                                        @endisset

                                    </div>
                                @endforeach
                            @endisset

                    </div>
                </div>
                </div>
            </div>
            <div class="card">
                <h5 class="card-header">Featured Image</h5>
                <div class="form-group">
                    <button type="button" id="open_model" class="waves-effect" data-toggle="modal" data-target="#Modal-taza">
                    <i class="far fa-clock"></i><label for="image">Choose Image</label>
                    </button>
                </div>
                <div class="form-group">
                    <input type="hidden" name="image" placeholder="" autocomplete="off" class="form-control" id="ads_image" />
                    <input type="hidden" name="image_alt" placeholder="" autocomplete="off" class="form-control" id="ads_alt_image" />
                    <input type="hidden" name="image_caption" placeholder="" autocomplete="off" class="form-control" id="ads_caption_image" />
                    <img id="image_show" name="image" style="width: 50%;padding:5px;" src="{{ asset($edit->post_image()) }}" alt="{{ $edit->post_image_alt() }}">
                </div>
            </div>
        </div>
    </div>

</form>

</div>


        {{-- Media Library --}}
        {{-- Model Image Library --}}
        <div class="modal fade modal-flex" id="Modal-taza" tabindex="-1" role="dialog" aria-hidden="true">
            <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-body">
                <button type="button" class="close close-modal" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">
                    <i class="fa fa-times-circle" style="font-size: 30px; color: rgb(2, 111, 138);"></i>
                    </span>
                </button>
                <form action="">
                    <div class="form-group">
                        <span class="input-title">
                        <label for="upload" style="font-size: 30px; font-weight: 600;color: black;"> Featured image </label>
                        </span>
                    </div><hr>
                    <form id="form_img" enctype="multipart/form-data" method="POST">
                        @csrf
                    <div class="form-group">
                        <span class="input-title">
                        <label for="upload" style="font-size: 22px; font-weight: 600;color: black;"> Choose to
                            Upload </label><br>
                        <input type="file" name="photo" id="upload_image" value="" size="40" class="" placeholder="">
                        <button type="button" id="store_image" class="btn btn-info">Upload</button>
                        </span><hr>

                        <small id="image_upload_status" class="text-success" style="display: none">Image Upload Successfully</small>
                    </div>
                    </form>
                    <div class="row">
                        <div class="col-12">
                            <div class="form-group col-md-6">
                                <label for="search_image"> Search Image </label>
                                <input type="text" class="form-control" id="search_image" placeholder="">
                            </div>
                        </div>
                        <div class="col-md-8 col-12">
                            <label for="upload" style="font-size: 22px; font-weight: 600;color: black;"> Select Image</label>
                            <hr>
                            <div class="row" id="new_image">
                            </div>
                            <div class="row" id="image_place">
                            </div><hr>
                        </div>
                        <div class="col-md-4 col-12">
                            <div class="form-group">
                                <label for="catname"> Alt Text </label>
                                <input type="text" name="alt" class="form-control" id="alt_text" placeholder="">
                            </div>
                            <div class="form-group">
                                <label for="catname"> Image Caption </label>
                                <input type="text" name="title" class="form-control" id="caption_text" placeholder="">
                            </div>
                            <div class="form-group">
                            <small id="not_updetd" class="text-danger" style="display: none">Detail did not updated</small>
                            <small id="yest_updetd" class="text-success" style="display: none">Updated Successfully</small>
                            </div>
                            <button type="button" id="update_detail" class="btn btn-block btn-success">Update</button>
                            <button type="button" id="select_image" class="btn btn-success mt-3 close-modal" data-dismiss="modal" aria-label="Close" style=" width: 100%; max-width: 100%;  background-color: rgb(2, 111, 138); color: white;  font-size: 20px; text-transform: uppercase;  font-weight: 600; padding: 5px; letter-spacing: 2px; float: right;"> Select </button>
                            <div style="width: 100%">
                            </div>
                        </div>
                    </div>
                </form>
                </div>
            </div>
            </div>
        </div>
        {{-- Media Library --}}
        @section('scripts')
            <script>
                var all_images = {};

                $('#open_model').click(function () {
                    call_image();
                });
                $('#search_image').change(function () {
                    call_image();
                });
                function call_image() {
                    $('#new_image').empty();
                    var q = $('#search_image').val();
                    $.ajax({
                        type: "get",
                        data: {
                            q: q,
                        },
                        url: "/admin/all_images",
                        success: function (response) {
                            console.log(response);
                            all_images = response.images;
                            var images = all_images;
                            var output = '';
                            $.each(images, function (index) {
                                output += ' <div class="col-md-2 col-6"> <div class="form-group"> <label class="sel-news-img"> <input class="form-control control-check photoselectfor_lib" type="radio" value="'+ images[index]["id"] +'" title="'+ images[index]["title"] +'" name="sel"> <img class="photoselectfor_img" src="/'+ images[index]["title"] +'" data-id="'+ images[index]["id"] +'" width="100%" alt=""></label> </div> </div>';
                            });
                            $('#image_place').empty();
                            $('#image_place').append(output);
                        }
                    });
                }


                $(document).ajaxStop(function(){
                    $('.photoselectfor_img').click(function (e) {
                        e.preventDefault();
                        var id = $(this).attr('data-id');
                        if(id != null){
                            take_desc(id);
                        }
                        $('#not_updetd').hide();
                    });
                });


                var file;
                $('#upload_image').change(function (e) {
                    e.preventDefault();
                    file = this.files[0];
                });
                $('#store_image').click(function (e) {
                    e.preventDefault();
                    var formdata= new FormData();
                    formdata.append('image', file, file.name);

                    $.ajaxSetup({
                        headers: {
                            'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                        }
                    });
                    $.ajax({
                        type: "post",
                        url: "/admin/store/image",
                        enctype: 'multipart/form-data',
                        cache : false,
                        contentType : false,
                        processData : false,
                        // traditional: true,
                        data: formdata,
                        // dataType: "json",
                        success: function (response) {
                            if(response.status){
                                var images = response.image;
                                all_images.push(images);
                                $('#image_upload_status').show().delay(2000).fadeOut();
                                $('#upload_image').val("");
                                var output = ' <div class="col-md-6 col-12"> <div class="form-group"> <label class="sel-news-img selectedimagelibrary"> <input class="form-control control-check photoselectfor_lib" checked="checked"  type="radio" value="'+ images["id"] +'" title="'+ images["title"] +'" name="sel"> <img class="photoselectfor_img" src="/'+ images["title"] +'" data-id="'+ images["id"] +'" width="100%" alt=""></label> </div> </div>';
                                $('#new_image').append(output);
                            }else{
                                console.log('not_uploded');
                            }
                        }
                    });
                });

                function take_desc(id){
                    var obj = getObjects(all_images, 'id', id);
                    if(obj != null){
                        $('#alt_text').val(obj[0]['alt_text']);
                        $('#caption_text').val(obj[0]['caption_text']);
                        $('#update_detail').val(obj[0]['id']);
                    }
                }


                $('#update_detail').click(function (e) {
                    e.preventDefault();
                    $('#not_updetd').hide();
                    var alt_text = $('#alt_text').val();
                    var caption_text = $('#caption_text').val();
                    var image_id = $(this).val();

                    $.ajaxSetup({
                        headers: {
                            'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                        }
                    });
                    $.ajax({
                        type: "post",
                        url: "/admin/update/image/"+image_id,
                        data: {
                            alt_text: alt_text,
                            caption_text: caption_text,
                        },
                        dataType: "json",
                        success: function (response) {
                            if(response.status){
                                console.log(response.status);
                                $('#not_updetd').hide();
                                $('#yest_updetd').show().delay(2000).fadeOut();

                            }else{
                                $('#not_updetd').show().delay(2000).fadeOut();
                            }
                        },
                        error: function(error){
                            console.log(error);
                        }
                    });
                });


                function getObjects(obj, key, val) {
                    var objects = [];
                    for (var i in obj) {
                        if (!obj.hasOwnProperty(i)) continue;
                        if (typeof obj[i] == 'object') {
                            objects = objects.concat(getObjects(obj[i], key, val));
                        } else if (i == key && obj[key] == val) {
                            objects.push(obj);
                        }
                    }
                    return objects;
                }
            </script>
            <script>
            </script>
            <script>
                $('#select_image').click(function (e) {
                    e.preventDefault();
                    var image = $('input[name="sel"]:checked').attr('title');
                    var image_id = $('input[name="sel"]:checked').val();
                    if(image != null){
                        var alt_text = $('#alt_text').val();
                        var caption_text = $('#caption_text').val();
                        $('#ads_image').val(image_id);
                        $('#ads_alt_image').val(alt_text);
                        $('#ads_caption_image').val(caption_text);
                        $('#image_show').removeAttr('src');
                        $('#image_show').attr('src', '/'+image);
                    }
                });
            </script>
        @endsection

        {{-- end Model Image Library --}}
@endsection
