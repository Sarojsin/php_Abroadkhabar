<?php

namespace App\Http\Controllers;

use App\Models\Tiktok;
use Illuminate\Pagination\Paginator;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class TiktokController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $tiktok = Tiktok::orderby('id','desc')->paginate(100);
        Paginator::useBootstrap();
        return view('backend.pages.tiktok.index',compact('tiktok'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        return view('backend.pages.tiktok.create');
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */

    public function store(Request $request)
    {
        $tiktok = new tiktok();
        $tiktok->name = $request->name;
        $tiktok->tiktok = $request->tiktok;
        $tiktok->slag = Str::slug($request->name) . Str::random(8);
        $tiktok->save();
        return redirect()->back()->with('status','tiktok Added Sucessfully');

    }
    /**
     * Display the specified resource.
     *
     * @param  \App\Models\tiktok  $tiktok
     * @return \Illuminate\Http\Response
     */
    public function deletetiktok($tiktok_id)
    {
        $tiktok = Tiktok::where('id',$tiktok_id)->first();
        $tiktok->delete();
        return back()->with('status', 'tiktok has been successfully delete!');
    }

    public function showtiktok($id)
    {
        $data = Tiktok::find($id);
        return view('backend.pages.tiktok.edit', ['data' => $data]);
    }

    public function update(Request $request, $id)
    {
        $tiktok = Tiktok::find($id);
        $tiktok->name = $request->name;
        $tiktok->tiktok = $request->tiktok;
        $tiktok->save();
        return redirect()->route('admin.tiktok.index')->with('status','tiktok Updated Successfully');
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Models\tiktok  $tiktok
     * @return \Illuminate\Http\Response
     */
    public function edit(tiktok $tiktok)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\tiktok  $tiktok
     * @return \Illuminate\Http\Response
     */


    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Models\tiktok  $tiktok
     * @return \Illuminate\Http\Response
     */

    // update Status
    public function tiktokstatus($id){
        $tiktok = Tiktok::findorfail($id);
        if($tiktok != null){
            if($tiktok->status == 'active'){
                $tiktok->status = 'inactive';
            }else{
                $tiktok->status = 'active';
            }
            $tiktok->save();
            return back()->with('success','Status Updated Succesfully !');
        }else{
            return back()->with('error','Sorry tiktok Didnot Found.');
        }
    }
}
