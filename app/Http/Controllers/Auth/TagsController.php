<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Tags;
use Illuminate\Support\Str;

class TagsController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $tags = Tags::latest()->get();
        return view('backend.pages.tags.index',compact('tags'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        return view('backend.pages.tags.index');
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */

    public function store(Request $request)
    {
        $tags = new Tags();
        $tags->name = $request->name;
        $tags->slag = $request->slag;
        $tags->description = $request->description;
        $tags->save();
        return redirect()->back()->with('status','tags Added Sucessfully');

    }
    /**
     * Display the specified resource.
     *
     * @param  \App\Models\tags  $tags
     * @return \Illuminate\Http\Response
     */
    public function deletetags($tags_id)
    {
        $tags = Tags::where('id',$tags_id)->first();
        $tags->delete();
        return back()->with('status', 'tags has been successfully delete!');
    }

    public function showtags($id)
    {
        $data = Tags::find($id);
        return view('backend.pages.tags.edit', ['data' => $data]);
    }

    public function update(Request $request, $id)
    {
        $tags = Tags::find($id);
        $tags->name = $request->name;
        $tags->slag = $request->slag;
        $tags->description = $request->description;
        $tags->save();
        return redirect()->route('admin.tags.index')->with('status','tags Updated Successfully');
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Models\tags  $tags
     * @return \Illuminate\Http\Response
     */
    public function edit(tags $tags)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\tags  $tags
     * @return \Illuminate\Http\Response
     */


    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Models\tags  $tags
     * @return \Illuminate\Http\Response
     */

    // update Status
    public function tagsstatus($id){
        $tags = Tags::findorfail($id);
        if($tags != null){
            if($tags->status == 'active'){
                $tags->status = 'inactive';
            }else{
                $tags->status = 'active';
            }
            $tags->save();
            return back()->with('success','Status Updated Succesfully !');
        }else{
            return back()->with('error','Sorry tags Didnot Found.');
        }
    }
}
