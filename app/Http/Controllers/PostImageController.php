<?php

namespace App\Http\Controllers;

use App\Models\PostImage;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Image;

class PostImageController extends Controller
{
    public function index(Request $request)
    {
        $images = PostImage::query();
        if($request->q){
            $images = $images->where('title','LIKE','%'.$request->q.'%')->orWhere('alt_text','LIKE','%'.$request->q.'%')->orWhere('caption_text','LIKE','%'.$request->q.'%');
        }
        $images = $images->latest()->take(18)->get();
        return response()->json([
            'images' => $images,
        ]);
    }

    public static function store($title, $alt = null, $caption = null)
    {
        $post_image = new PostImage();
        $post_image->title = $title;
        $post_image->alt_text = $alt;
        $post_image->caption_text = $caption;
        $post_image->save();
        return $post_image;
    }

    public function store_image(Request $request)
    {
        if($request->file('image')){

            $img_file = $request->file('image');
            $img_name = Str::slug($img_file->getClientOriginalName(), '_') .Str::lower(Str::random(9)).'.'.$img_file->getClientOriginalExtension();
            $img_path = 'content/upload/post_image/';
            $success = $img_file->move($img_path,$img_name);
            $title = $img_path.$img_name;

            // return public_path( $title);
            // Image Compressor
            $img = Image::make(public_path( $title));
            $img->resize(720, 450, function ($constraint) {
                $constraint->aspectRatio();
            });
            // $img->crop(620, 450);
            // $img->insert(public_path('/frontend/images/watermark.png'), 'bottom-right', 10, 10);
            $title =  $img_path .'hp-'. Str::slug($img_file->getClientOriginalName()) .Str::lower(Str::random(9)).'.'.$img_file->getClientOriginalExtension();
            // return public_path( $title);
            $img->save(public_path($title));

            $post_image = new PostImage();
            $post_image->title = $title;
            // $post_image->alt_text = $request->alt;
            // $post_image->caption_text = $$request->caption;
            $post_image->save();
            return response()->json([
                'status' => true,
                'image' => $post_image,
            ]);
        }
        return response()->json([
            'status' => false
        ]);
    }
    public function update_image(Request $request, $id)
    {

        // return response()->json([
        //     'data' => $request->all()
        // ]);
        $post_image = PostImage::where('id',$id)->first();
        if($post_image != null){
            $post_image->alt_text = $request->alt_text;
            $post_image->caption_text = $request->caption_text;
            $post_image->save();
            return response()->json([
                'status' => true,
                'image' => $post_image,
            ],200);
        }
        return response()->json([
            'status' => false
        ]);
    }



    public function store_image_ads(Request $request)
    {
        if($request->file('image')){

            $img_file = $request->file('image');
            $img_name = 'ad-' .Str::slug($img_file->getClientOriginalName()).Str::lower(Str::random(9)).$img_file->getClientOriginalExtension();
            $img_path = 'content/upload/post_image/';
            $success = $img_file->move($img_path,$img_name);
            $title = $img_path.$img_name;

            // Image Compressor
            // $img = Image::make(public_path( $title));
            // // $img->resize(720, 450, function ($constraint) {
            // //     $constraint->aspectRatio();
            // // });
            // // return public_path( $title);
            // // $img->crop(620, 450);
            // // $img->insert(public_path('/frontend/images/watermark.png'), 'bottom-right', 10, 10);
            // $title =  $img_path . 'ad-' .Str::slug($img_file->getClientOriginalName()).Str::lower(Str::random(9)).$img_file->getClientOriginalExtension();
            // $img->save(public_path($title));

            $post_image = new PostImage();
            $post_image->title = $title;
            $post_image->save();
            return response()->json([
                'status' => true,
                'image' => $post_image,
            ]);
        }
        return response()->json([
            'status' => false
        ]);
    }
}
