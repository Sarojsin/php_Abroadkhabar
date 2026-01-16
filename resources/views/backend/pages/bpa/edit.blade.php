@extends('backend.layout.master')
@section('title', 'Edit-bpa')
@section('main-content')

<div class="container-fluid  dashboard-content">

    <div class="row">
        <div class="col-md-6 mx-auto col-12">
            <div class="card">
                <h5 class="card-header">Updatee Business Promotion Advertising</h5>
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
                    <form action="{{ route('bpa.update', $data['id']) }}" id="" method="POST" enctype="multipart/form-data">
                        @csrf
                        <div class="card p-4">
                            <h5 class="card-header">Choose Image</h5>
                            <div class="form-group">
                                <input type="file" name="image" class="form-control" id="catname12" placeholder="title">
                                </button>
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="catname">Name(*optional)</label>
                            <input type="text" value="{{$data['name']}}"  name="name" class="form-control" id="catname12" placeholder="name">
                        </div>
                        <div class="form-group">
                            <label for="catname">Website Link(*optional)</label>
                            <input type="text" value="{{$data['href']}}"  name="href" class="form-control" id="catname12" placeholder="name">
                        </div>
                        {{-- <div class="form-group">
                            <label for="catname">description(*optional)</label>
                            <input type="text"  value="{{$data['description']}}" name="description" class="form-control" id="catname12" placeholder="description">
                        </div> --}}
                        <div class="row">
                            <div class="col-sm-12 pl-0">
                                <p class="text-center">
                                    <button type="submit" name="submit" class="btn btn-space btn-primary">update</button>
                                    <a href="{{ url('/admin/bpa') }}" class="btn btn-space btn-danger"> Back </a>
                                </p>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>


</div>

@endsection
