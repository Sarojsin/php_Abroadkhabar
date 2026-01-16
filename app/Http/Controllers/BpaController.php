<?php

namespace App\Http\Controllers;

use App\Models\bpa;
use Illuminate\Support\Str;
use Illuminate\Http\Request;

class BpaController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $bpa = bpa::orderby('id','desc')->get();
        return view('backend.pages.bpa.index',compact('bpa'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        return view('backend.pages.bpa.create');
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */

    public function store(Request $request)
    {
        $bpa = new bpa();
        $bpa->name = $request->name;
        $bpa->description = $request->description;
        $bpa->href = $request->href;
        $img_name = '';
        $img_path = '';
        if($request->file('image')){
            $img_file = $request->file('image');
            $img_name = 'image'.Str::lower(Str::random(9)).'.'.$img_file->getClientOriginalExtension();
            $img_path = 'content/bpa/';
            $success = $img_file->move($img_path,$img_name);
        }
        $bpa->image = $img_path.$img_name;
        $bpa->slag = Str::slug($request->name) . Str::random(8);
        $bpa->save();
        return redirect()->back()->with('status','bpa Added Sucessfully');

    }
    /**
     * Display the specified resource.
     *
     * @param  \App\Models\bpa  $bpa
     * @return \Illuminate\Http\Response
     */
    public function deletebpa($bpa_id)
    {
        $bpa = bpa::where('id',$bpa_id)->first();
        $bpa->delete();
        return back()->with('status', 'bpa has been successfully delete!');
    }

    public function showbpa($id)
    {
        $data = bpa::find($id);
        return view('backend.pages.bpa.edit', ['data' => $data]);
    }

    public function update(Request $request, $id)
    {
        $bpa = bpa::find($id);
        $bpa->name = $request->name;
        $bpa->description = $request->description;
        $bpa->href = $request->href;
        $img_name = '';
        $img_path = '';
        if($request->file('image')){
            $img_file = $request->file('image');
            $img_name = 'image'.Str::lower(Str::random(9)).'.'.$img_file->getClientOriginalExtension();
            $img_path = 'content/bpa/';
            $success = $img_file->move($img_path,$img_name);
            $bpa->image = $img_path.$img_name;
        }
        $bpa->slag = Str::slug($request->name) . Str::random(8);
        $bpa->save();
        return redirect()->route('admin.bpa.index')->with('status','bpa Updated Successfully');
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Models\bpa  $bpa
     * @return \Illuminate\Http\Response
     */
    public function edit(bpa $bpa)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\bpa  $bpa
     * @return \Illuminate\Http\Response
     */


    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Models\bpa  $bpa
     * @return \Illuminate\Http\Response
     */

    // update Status
    public function bpastatus($id){
        $bpa = bpa::findorfail($id);
        if($bpa != null){
            if($bpa->status == 'active'){
                $bpa->status = 'inactive';
            }else{
                $bpa->status = 'active';
            }
            $bpa->save();
            return back()->with('success','Status Updated Succesfully !');
        }else{
            return back()->with('error','Sorry bpa Didnot Found.');
        }
    }
}
