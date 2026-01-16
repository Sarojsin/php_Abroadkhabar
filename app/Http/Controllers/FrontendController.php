<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\User;
use App\Models\Ads;
use App\Models\Setting;
use App\Models\Video;
use App\Models\Post;
use App\Models\aboutus;
use App\Http\Controllers\NepalidateController;
use App\Models\termsandconditions;
use App\Models\contactus;
use App\Models\privacypolicy;
use App\Models\Nepaliprice;
use Illuminate\Pagination\Paginator;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Redirect;

class FrontendController extends Controller
{
    public function homepage(){
        return view('frontend.pages.index');
    }
    public function blogs(){
        $users = User::latest()->get();   // latest() = created_at DESC
        // $users = User::where('role', 'Author')->latest()->get();
        return view('frontend.pages.blog', compact('users'));
    }
    public function blog(){
        $posts = Post::where('post_status', 'active')
                     ->whereHas('categories', function($q){
                         $q->where('category_id', 83);
                     })
                     ->latest()
                     ->get();
        return view('frontend.pages.blogslistall', compact('posts'));
    }
    public function event(){
        $posts = Post::where('post_status', 'active')
                     ->whereHas('categories', function($q){
                         $q->where('category_id', 92);
                     })
                     ->latest()
                     ->get();
        return view('frontend.pages.event', compact('posts'));
    }
    public function news(){
        $posts = Post::where('post_status', 'active')
                     ->whereHas('categories', function($q){
                         $q->where('category_id', 1);
                     })
                     ->latest()
                     ->get();
        return view('frontend.pages.news', compact('posts'));
    }
    public function consultancy(){
        $posts = Post::where('post_status', 'active')
                     ->whereHas('categories', function($q){
                         $q->where('category_id', 88);
                     })
                     ->latest()
                     ->get();
        return view('frontend.pages.consultancy', compact('posts'));
    }
    public function blogslist($id){
        $user = User::findOrFail($id);
        $users = User::latest()->get();   // latest() = created_at DESC
        $posts = Post::where('post_author', $id)
                     ->where('post_status', 'active') // optional: only active posts
                     ->latest() // latest first
                     ->get();
        return view('frontend.pages.blogslist', compact('users','user','posts'));
    }
    public function indexcenter(){
        return view('frontend.pages.indexcenter');
    }

    public function catfirstdata(){
        return view('frontend.pages.data.catfirstdata');
    }
    public function catseconddata(){
        return view('frontend.pages.data.catseconddata');
    }
    public function catthreedata(){
        return view('frontend.pages.data.catthreedata');
    }
    public function catfourdata(){
        return view('frontend.pages.data.catfourdata');
    }
    public function catfifthdata(){
        return view('frontend.pages.data.catfifthdata');
    }
    public function catsixdata(){
        return view('frontend.pages.data.catsixdata');
    }
    public function catsevendata(){
        return view('frontend.pages.data.catsevendata');
    }

    public function tiktokdata(){
        return view('frontend.pages.tiktokdata');
    }
    public function videodata(){
        return view('frontend.pages.videodata');
    }
    public function category($slag){
        return view('frontend.pages.category',compact('slag'));
    }
    public function newsdetail($post_slug){
        return view('frontend.pages.newsdetail',compact('post_slug'));
    }
    public function adsclickcount($id){
        $ads = Ads::where('id',$id)->first();
        $ads->clickcount += 1;
        $ads->update();
        return Redirect::to($ads->url);
    }
}
