<?php

namespace App\Http\Controllers;

use App\Models\Live;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class LiveController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $live = Live::orderby('id','desc')->get();
        return view('backend.pages.live.index',compact('live'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        return view('backend.pages.live.create');
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */

    public function store(Request $request)
    {
        $live = new Live();
        $live->link = $request->link;
        $live->name = $request->name;
        $live->description = $request->description;
        $live->slag = Str::slug($request->name) . Str::random(8);
        if($request->image != null){
            $live->image_id = $request->image;
        }
        $live->save();
        return redirect()->back()->with('status','live Added Sucessfully');

    }
    /**
     * Display the specified resource.
     *
     * @param  \App\Models\live  $live
     * @return \Illuminate\Http\Response
     */
    public function deletelive($live_id)
    {
        $live = Live::where('id',$live_id)->first();
        $live->delete();
        return back()->with('status', 'live has been successfully delete!');
    }

    public function showlive($id)
    {
        $data = Live::find($id);
        return view('backend.pages.live.edit', ['data' => $data]);
    }

    public function update(Request $request, $id)
    {
        $live = Live::find($id);
        $live->link = $request->link;
        $live->name = $request->name;
        $live->description = $request->description;
        if($request->image != null){
            $live->image_id = $request->image;
        }
        $live->save();
        return redirect()->route('admin.live.index')->with('status','live Updated Successfully');
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Models\live  $live
     * @return \Illuminate\Http\Response
     */
    public function edit(live $live)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\live  $live
     * @return \Illuminate\Http\Response
     */


    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Models\live  $live
     * @return \Illuminate\Http\Response
     */

    // update Status
    public function livestatus($id){
        $live = Live::findorfail($id);
        if($live != null){
            if($live->status == 'active'){
                $live->status = 'inactive';
            }else{
                $live->status = 'active';
            }
            $live->save();
            return back()->with('success','Status Updated Succesfully !');
        }else{
            return back()->with('error','Sorry live Didnot Found.');
        }
    }
}

