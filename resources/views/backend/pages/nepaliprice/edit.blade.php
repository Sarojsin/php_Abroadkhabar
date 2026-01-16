@extends('backend.layout.master')
@section('title', 'Edit-NepaliRates')
@section('main-content')

<div class="container-fluid  dashboard-content">

    <div class="row">
        <div class="col-md-6 mx-auto col-12">
            <div class="card">
                <h5 class="card-header">Update nepaliprice - Page</h5>
                @error('name')
                <div class="alert alert-danger" role="alert">
                    <strong>{{ $nepaliprice }}</strong>
                </div>
                @enderror
                @error('email')
                    <div class="alert alert-danger" role="alert">
                        <strong>{{ $nepaliprice }}</strong>
                    </div>
                @enderror
                @error('phone')
                    <div class="alert alert-danger" role="alert">
                        <strong>{{ $nepaliprice }}</strong>
                    </div>
                @enderror
                @error('password')
                <div class="alert alert-danger" role="alert">
                    <strong>{{ $nepaliprice }}</strong>
                </div>
                @enderror
                @error('role')
                <div class="alert alert-danger" role="alert">
                    <strong>{{ $nepaliprice }}</strong>
                </div>
                @enderror
                @if (session('status'))
                    <div class="alert alert-success" role="alert">
                        <strong>{{ session('status') }}</strong>
                    </div>
                @endif
                <div class="card-body">
                    <form action="{{ route('nepaliprice.update', $data['id']) }}" id="" method="POST" enctype="multipart/form-data">
                        @csrf
                        <div class="form-group">
                            <label for="catname">Fine Gold</label>
                            <input type="text" value="{{$data['fine_gold']}}"  name="fine_gold" class="form-control" id="catname12" placeholder="name">
                        </div>
                        <div class="form-group">
                            <label for="catname">Tejabi Ggold</label>
                            <input type="text" value="{{$data['tejabi_gold']}}"  name="tejabi_gold" class="form-control" id="catname12" placeholder="tejabi_gold">
                        </div>
                        <div class="form-group">
                            <label for="catname">Silver</label>
                            <input type="text" value="{{$data['silver']}}"  name="silver" class="form-control" id="catname12" placeholder="silver">
                        </div>
                        <div class="form-group">
                            <label for="catname">Petrol</label>
                            <input type="text" value="{{$data['petrol']}}"  name="petrol" class="form-control" id="catname12" placeholder="petrol">
                        </div>
                        <div class="form-group">
                            <label for="catname">Diesel</label>
                            <input type="text" value="{{$data['diesel']}}"  name="diesel" class="form-control" id="catname12" placeholder="diesel">
                        </div>
                        <div class="form-group">
                            <label for="catname">Kerosen</label>
                            <input type="text" value="{{$data['kerosen']}}"  name="kerosen" class="form-control" id="catname12" placeholder="kerosen">
                        </div>
                        <div class="form-group">
                            <label for="catname">LP Gas</label>
                            <input type="text" value="{{$data['lpgas']}}"  name="lpgas" class="form-control" id="catname12" placeholder="lpgas">
                        </div>
                        <div class="form-group">
                            <label for="catname">Wticrude</label>
                            <input type="text" value="{{$data['wticrude']}}"  name="wticrude" class="form-control" id="catname12" placeholder="wticrude">
                        </div>
                        <div class="form-group">
                            <label for="catname">BrentCrude</label>
                            <input type="text" value="{{$data['brentcrude']}}"  name="brentcrude" class="form-control" id="catname12" placeholder="brentcrude">
                        </div>
                        <div class="form-group">
                            <label for="catname">Natural Gas</label>
                            <input type="text" value="{{$data['naturalgas']}}"  name="naturalgas" class="form-control" id="catname12" placeholder="naturalgas">
                        </div>
                        <div class="form-group">
                            <label for="catname">Heating Oil</label>
                            <input type="text" value="{{$data['heatingoil']}}"  name="heatingoil" class="form-control" id="catname12" placeholder="heatingoil">
                        </div>
                        <div class="form-group">
                            <label for="catname">OpecBasket</label>
                            <input type="text" value="{{$data['opecbasket']}}"  name="opecbasket" class="form-control" id="catname12" placeholder="opecbasket">
                        </div>
                        <div class="row">
                            <div class="col-sm-12 pl-0">
                                <p class="text-center">
                                    <button type="submit" name="submit" class="btn btn-space btn-primary">Update</button>
                                    <a href="{{ url('/admin/nepaliprice') }}" class="btn btn-space btn-danger"> Back </a>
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
