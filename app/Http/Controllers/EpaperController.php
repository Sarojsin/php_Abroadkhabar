<?php

namespace App\Http\Controllers;

use App\Models\Epaper;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class EpaperController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $epaper = Epaper::orderby('id','desc')->get();
        return view('backend.pages.epaper.index',compact('epaper'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        return view('backend.pages.epaper.create');
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */

    public function store(Request $request)
    {
        $epaper = new Epaper();
        $epaper->name = $request->name;
        $epaper->description = $request->description;
        $img_name = '';
        $img_path = '';
        if($request->file('image')){
            $img_file = $request->file('image');
            $img_name = 'image'.Str::lower(Str::random(9)).'.'.$img_file->getClientOriginalExtension();
            $img_path = 'content/epaper/';
            $success = $img_file->move($img_path,$img_name);
        }
        $epaper->image = $img_path.$img_name;
        $epaper->slag = Str::slug($request->name) . Str::random(8);
        $epaper->save();
        return redirect()->back()->with('status','epaper Added Sucessfully');

    }
    /**
     * Display the specified resource.
     *
     * @param  \App\Models\epaper  $epaper
     * @return \Illuminate\Http\Response
     */
    public function deleteepaper($epaper_id)
    {
        $epaper = Epaper::where('id',$epaper_id)->first();
        $epaper->delete();
        return back()->with('status', 'epaper has been successfully delete!');
    }

    public function showepaper($id)
    {
        $data = Epaper::find($id);
        return view('backend.pages.epaper.edit', ['data' => $data]);
    }

    public function update(Request $request, $id)
    {
        $epaper = Epaper::find($id);
        $epaper->name = $request->name;
        $epaper->description = $request->description;
        $img_name = '';
        $img_path = '';
        if($request->file('image')){
            $img_file = $request->file('image');
            $img_name = 'image'.Str::lower(Str::random(9)).'.'.$img_file->getClientOriginalExtension();
            $img_path = 'content/epaper/';
            $success = $img_file->move($img_path,$img_name);
        }
        $epaper->image = $img_path.$img_name;
        $epaper->slag = Str::slug($request->name) . Str::random(8);
        $epaper->save();
        return redirect()->route('admin.epaper.index')->with('status','epaper Updated Successfully');
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Models\epaper  $epaper
     * @return \Illuminate\Http\Response
     */
    public function edit(epaper $epaper)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\epaper  $epaper
     * @return \Illuminate\Http\Response
     */


    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Models\epaper  $epaper
     * @return \Illuminate\Http\Response
     */

    // update Status
    public function epaperstatus($id){
        $epaper = Epaper::findorfail($id);
        if($epaper != null){
            if($epaper->status == 'active'){
                $epaper->status = 'inactive';
            }else{
                $epaper->status = 'active';
            }
            $epaper->save();
            return back()->with('success','Status Updated Succesfully !');
        }else{
            return back()->with('error','Sorry epaper Didnot Found.');
        }
    }
}
