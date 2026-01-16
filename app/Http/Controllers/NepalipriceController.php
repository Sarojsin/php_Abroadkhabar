<?php

namespace App\Http\Controllers;

use App\Models\Nepaliprice;
use Illuminate\Http\Request;

class NepalipriceController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $nepaliprice = Nepaliprice::all();
        return view('backend.pages.nepaliprice.index',compact('nepaliprice'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        return view('backend.pages.nepaliprice.create');
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */

    public function store(Request $request)
    {
        $nepaliprice = new Nepaliprice();
        $nepaliprice->fine_gold = $request->fine_gold;
        $nepaliprice->tejabi_gold = $request->tejabi_gold;
        $nepaliprice->silver = $request->silver;
        $nepaliprice->petrol = $request->petrol;
        $nepaliprice->diesel = $request->diesel;
        $nepaliprice->kerosen = $request->kerosen;
        $nepaliprice->lpgas = $request->lpgas;
        $nepaliprice->wticrude = $request->wticrude;
        $nepaliprice->brentcrude = $request->brentcrude;
        $nepaliprice->naturalgas = $request->naturalgas;
        $nepaliprice->heatingoil = $request->heatingoil;
        $nepaliprice->opecbasket = $request->opecbasket;
        $nepaliprice->save();
        return redirect()->back()->with('status','nepaliprice Sent Sucessfully');

    }
    /**
     * Display the specified resource.
     *
     * @param  \App\Models\nepaliprice  $nepaliprice
     * @return \Illuminate\Http\Response
     */
    public function deletenepaliprice($nepaliprice_id)
    {
        $nepaliprice = Nepaliprice::where('id',$nepaliprice_id)->first();
        $nepaliprice->delete();
        return back()->with('status', 'nepaliprice has been successfully delete!');
    }

    public function shownepaliprice($id)
    {
        $data = Nepaliprice::find($id);
        return view('backend.pages.nepaliprice.edit', ['data' => $data]);
    }

    public function update(Request $request, $id)
    {
        $nepaliprice = Nepaliprice::find($id);
        $nepaliprice->fine_gold = $request->fine_gold;
        $nepaliprice->tejabi_gold = $request->tejabi_gold;
        $nepaliprice->silver = $request->silver;
        $nepaliprice->petrol = $request->petrol;
        $nepaliprice->diesel = $request->diesel;
        $nepaliprice->kerosen = $request->kerosen;
        $nepaliprice->lpgas = $request->lpgas;
        $nepaliprice->wticrude = $request->wticrude;
        $nepaliprice->brentcrude = $request->brentcrude;
        $nepaliprice->naturalgas = $request->naturalgas;
        $nepaliprice->heatingoil = $request->heatingoil;
        $nepaliprice->opecbasket = $request->opecbasket;
        $nepaliprice->save();
        return redirect()->route('admin.nepaliprice.index')->with('status','nepaliprice Updated Successfully');
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Models\nepaliprice  $nepaliprice
     * @return \Illuminate\Http\Response
     */
    public function edit(nepaliprice $nepaliprice)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\nepaliprice  $nepaliprice
     * @return \Illuminate\Http\Response
     */


    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Models\nepaliprice  $nepaliprice
     * @return \Illuminate\Http\Response
     */

    // update Status
    public function nepalipricestatus($id){
        $nepaliprice = Nepaliprice::findorfail($id);
        if($nepaliprice != null){
            if($nepaliprice->status == 'active'){
                $nepaliprice->status = 'inactive';
            }else{
                $nepaliprice->status = 'active';
            }
            $nepaliprice->save();
            return back()->with('success','Status Updated Succesfully !');
        }else{
            return back()->with('error','Sorry nepaliprice Didnot Found.');
        }
    }
}
