@extends('backend.layout.master')
@section('title', 'Nepali-Market-Rates')
@section('main-content')

<div class="container-fluid  dashboard-content">

    <div class="row">
        <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0 text-center p-2"> Nepaliprice - Page </h5>
                    @isset($nepaliprice)
                    @foreach ($nepaliprice as $user)
                    <a href="{{ route('nepaliprice.edit', $user->id) }}" class="btn btn-primary btn-sm float-right" data-toggle="tooltip" data-placement="bottom" title="Add User">Update - Nepaliprice</a>
                    @endforeach
                    @endisset
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table id="example" class="table table-striped table-bordered second" style="width:100%">
                            <thead>
                                <tr>
                                    <th> Fine Gold </th>
                                    <th> Tejabi Ggold </th>
                                    <th> Silver </th>
                                    <th> Petrol </th>
                                    <th> Diesel </th>
                                    <th> Kerosen </th>
                                    <th> LP Gas </th>
                                    <th> Wticrude </th>
                                    <th> BrentCrude </th>
                                    <th> Natural Gas </th>
                                    <th> Heating Oil </th>
                                    <th> OpecBasket </th>
                                    {{-- <th> Action </th> --}}
                                </tr>
                            </thead>
                            <tbody>
                                @isset($nepaliprice)
                                @foreach ($nepaliprice as $user)
                                <tr>
                                    <td> {{ $user->fine_gold }} </td>
                                    <td> {{ $user->tejabi_gold }} </td>
                                    <td> {{ $user->silver }} </td>
                                    <td> {{ $user->petrol }} </td>
                                    <td> {{ $user->diesel }} </td>
                                    <td> {{ $user->kerosen }} </td>
                                    <td> {{ $user->lpgas }} </td>
                                    <td> {{ $user->wticrude }} </td>
                                    <td> {{ $user->brentcrude }} </td>
                                    <td> {{ $user->naturalgas }} </td>
                                    <td> {{ $user->heatingoil }} </td>
                                    <td> {{ $user->opecbasket }} </td>
                                    {{-- <td>
                                        <div class="form-button-action">
                                            <a href="{{ route('nepaliprice.edit', $user->id) }}" type="button" data-toggle="tooltip" title="" class="btn btn-link btn-primary" data-original-title="Edit">
                                                <i class="fa fa-edit" style="color: white"></i>
                                            </a>
                                            <a href="{{ route('nepaliprice.delet', $user->id) }}" data-toggle="tooltip" title="" class="btn btn-link btn-danger" data-original-title="Remove">
                                                <i class="fa fa-times" style="color: white"></i>
                                            </a>
                                        </div>
                                    </td> --}}
                                </tr>
                                @endforeach
                                @endisset
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

@endsection
