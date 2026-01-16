<?php

namespace App\Http\Controllers;

use App\Models\Post;
use Auth;
use App\Models\Category;
use Illuminate\Auth\AuthManager;
use Illuminate\Http\Request;
use Illuminate\Pagination\Paginator;
use Illuminate\Support\Facades\Auth as FacadesAuth;
use Illuminate\Support\Str;

class PostController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */

    public function index()
    {
        $post = Post::orderby('id','desc')->paginate(100);
        Paginator::useBootstrap();
        return view('backend.pages.post.index',compact('post'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $categories = Category::where('is_parent',1)->get();
        return view('backend.pages.post.create',compact('categories'));
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */

    public function store(Request $request)
    {
        $request->validate([
            'post_author' => 'nullable|exists:users,id',
        ]);
        $post = new Post();
        $post->post_title = $request->post_title;
        $post->post_content = $request->post_content;
        $post->post_export = $request->post_export;
        $post->post_tags = $request->post_tags;
        $post->post_keywords = $request->post_keywords;
        $post->post_author = $request->post_author;
        $post->post_tags = $request->post_tags;
        $post->post_status = $request->post_status;
        if($request->post_slug){
            $post->post_slug = Str::random(2).'-'.now()->format('Y-m-d-his');
            // $post->post_slug = Str::slug($request->post_slug,'-');
            // $check = Post::where('post_slug',$post->post_slug)->first();
            // if($check != null){
            //     $post->post_slug = Str::slug($request->post_slug,'-').'-'. now()->format('Y-m-d-his');
            // }
        }else{
            $post->post_slug = Str::random(6).'-'. now()->format('Y-m-d-his');
        }

        if($request->image != null){
            $post->image_id = $request->image;
        }
        if($request->is_main){
            $post->is_main = 1;
        }
        if($request->is_featured){
            $post->is_featured = 1;
            $post->feature_time = $request->feature_date;
        }
        $post->save();
        $post->categories()->sync($request->categories);
        return redirect()->route('admin.post.index')->with('status','post Added Sucessfully');

    }
    /**
     * Display the specified resource.
     *
     * @param  \App\Models\post  $post
     * @return \Illuminate\Http\Response
     */
    public function deletepost($post_id)
    {
        $post = Post::where('id',$post_id)->first();
        $post->delete();
        return back()->with('status', 'post has been successfully delete!');
    }

    public function showpost($id)
    {
        $data = Post::find($id);
        $categories = Category::where('is_parent',1)->get();
        return view('backend.pages.post.edit',compact('categories'), ['data' => $data])->with('edit',$data);
    }

    public function update(Request $request, $id)
    {
        $request->validate([
            'post_author' => 'nullable|exists:users,id',
        ]);
        $post = Post::find($id);
        $post->post_title = $request->post_title;
        $post->post_content = $request->post_content;
        $post->post_export = $request->post_export;
        $post->post_tags = $request->post_tags;
        $post->post_keywords = $request->post_keywords;
        $post->post_author = $request->post_author;
        $post->post_status = $request->post_status;
        if($request->image != null){
            $post->image_id = $request->image;
        }
        if($request->is_main){
            $post->is_main = 1;
        }else{
            $post->is_main = 0;
        }
        if($request->is_featured){
            $post->is_featured = 1;
            $post->feature_time = $request->feature_date;
        }else{
            $post->is_featured = 0;
            $post->feature_time = null;
        }
        $post->categories()->sync($request->categories);
        $post->save();
        return redirect()->route('admin.post.index')->with('status','post Updated Successfully');
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Models\post  $post
     * @return \Illuminate\Http\Response
     */
    public function edit(post $post)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\post  $post
     * @return \Illuminate\Http\Response
     */


    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Models\post  $post
     * @return \Illuminate\Http\Response
     */

    // update Status
    public function poststatus($id){
        $post = Post::findorfail($id);
        if($post != null){
            if($post->post_status == 'active'){
                $post->post_status = 'inactive';
            }else{
                $post->post_status = 'active';
            }
            $post->save();
            return back()->with('success','Status Updated Succesfully !');
        }else{
            return back()->with('error','Sorry post Didnot Found.');
        }
    }



    // update featured
    public function is_featured($id){
        $post = Post::findorfail($id);
        if($post != null){
            if($post->is_featured == 1){
                $post->is_featured = 0;
            }else{
                $post->is_featured = 1;
                $post->is_main = 1;
            }
            $post->save();
            return back()->with('success','Featured Updated Succesfully !');
        }else{
            return back()->with('error','Sorry post Didnot Found.');
        }
    }

    public function search(Request $request){
        // dd($request->input('search'));
        // Get the search value from the request
        $search = $request->input('search');
        // Search in the title and body columns from the posts table
        $posts = Post::query()
            ->where('post_title', 'LIKE', "%{$search}%")
            // ->orWhere('body', 'LIKE', "%{$search}%")
            ->orderby('id','desc')->paginate(100);
            Paginator::useBootstrap();
        // Return the search view with the resluts compacted
        return view('frontend.pages.search', compact('posts'));
    }
}
