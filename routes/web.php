<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\BackendController;
use Illuminate\Support\Facades\Auth;
use App\Http\Controllers\UserController;
use App\Http\Controllers\HomeController;
use App\Http\Controllers\FrontendController;
use App\Http\Controllers\GalleryController;
use App\Http\Controllers\AdsController;
use App\Http\Controllers\LinksController;
use App\Http\Controllers\VideoController;
use App\Http\Controllers\TiktokController;
use App\Http\Controllers\TagsController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\AdspositionController;
use App\Http\Controllers\SubcategoryController;
use App\Http\Controllers\SettingController;
use App\Http\Controllers\EpaperController;
use App\Http\Controllers\BpaController;
use App\Http\Controllers\LiveController;
use App\Http\Controllers\PostController;
use App\Http\Controllers\FeedbackController;
use App\Http\Controllers\AboutusController;
use App\Http\Controllers\NepalipriceController;
use App\Http\Controllers\TermsandconditionsController;
use App\Http\Controllers\ContactusController;
use App\Http\Controllers\PrivacypolicyController;
use App\Http\Controllers\PostImageController;
use Illuminate\Support\Facades\Route as LaravelRoute;
/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/
Route::fallback(function () {
    return redirect('/'); // Redirect to home
});
LaravelRoute::get('/feed', function () {
    $content = '<?xml version="1.0" encoding="UTF-8"?>';
    $content .= '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">';

    $pages = [
        '/',
        '/about',
        '/contact',
        '/products',
    ];

    foreach ($pages as $page) {
        $content .= '<url>';
        $content .= '<loc>' . url($page) . '</loc>';
        $content .= '<lastmod>' . now()->toAtomString() . '</lastmod>';
        $content .= '<changefreq>weekly</changefreq>';
        $content .= '<priority>0.8</priority>';
        $content .= '</url>';
    }

    $content .= '</urlset>';

    file_put_contents(public_path('feed.xml'), $content);

    return 'Sitemap generated!';
});

Route::get('/privacy-policy', function () {
    return view('frontend.pages.privacypolicy');
});
Route::get('/terms-conditions', function () {
    return view('frontend.pages.termsandconditions');
});
Route::get('/about-us', function () {
    return view('frontend.pages.aboutus');
});
Route::get('/contact-us', function () {
    return view('frontend.pages.contactus');
});
Route::get('/gallery', function () {
    return view('frontend.pages.gallery');
});
Route::get('/video', function () {
    return view('frontend.pages.video');
});
Route::get('/tiktokvideo', function () {
    return view('frontend.pages.tiktokvideo');
});
Route::get('/epaper', function () {
    return view('frontend.pages.epaper');
});
Route::get('/', [FrontendController::class, 'homepage']) -> name('homepage');

Route::get('/blogs', [FrontendController::class, 'blogs']) -> name('blogs');
Route::get('/blogslist/{id}', [FrontendController::class, 'blogslist'])->name('blogslist');
Route::get('/blog', [FrontendController::class, 'blog'])->name('blog');
Route::get('/event', [FrontendController::class, 'event'])->name('event');
Route::get('/news', [FrontendController::class, 'news'])->name('news');
Route::get('/consultancy', [FrontendController::class, 'consultancy'])->name('consultancy');
Route::get('/indexcenter', [FrontendController::class, 'indexcenter']) -> name('indexcenter');
Route::get('/tiktokdata', [FrontendController::class, 'tiktokdata']) -> name('tiktokdata');
Route::get('/videodata', [FrontendController::class, 'videodata']) -> name('videodata');
Route::get('/catfirstdata', [FrontendController::class, 'catfirstdata']) -> name('catfirstdata');
Route::get('/catseconddata', [FrontendController::class, 'catseconddata']) -> name('catseconddata');
Route::get('/catthreedata', [FrontendController::class, 'catthreedata']) -> name('catthreedata');
Route::get('/catfourdata', [FrontendController::class, 'catfourdata']) -> name('catfourdata');
Route::get('/catfifthdata', [FrontendController::class, 'catfifthdata']) -> name('catfifthdata');
Route::get('/catsixdata', [FrontendController::class, 'catsixdata']) -> name('catsixdata');
Route::get('/catsevendata', [FrontendController::class, 'catsevendata']) -> name('catsevendata');
// Route::get('/indexcenter', [FrontendController::class, 'indexcenter']) -> name('indexcenter')->middleware('ajax');
Route::get('/{slag}', [FrontendController::class,'category'])->name('category');
Route::get('/news/{post_slug}', [FrontendController::class, 'newsdetail'])-> name('newsdetail');
Route::get('/newsdetail/center', [FrontendController::class, 'newsdetailcenter'])->name('newsdetailcenters');
Route::get('/ads/clickcount{id}', [FrontendController::class, 'adsclickcount'])->name('adsclickcount');
Route::get('/news/{post_slug}/feedback', [FeedbackController::class, 'store'])-> name('newsdetail.feedback');

Route::get('/new/search/', [PostController::class, 'search'])-> name('search');


// For Superadmin Only
Route::middleware(['check-permission:Superadmin'])->group(function () {
    //adsposition
    Route::get('/admin/adsposition', [adspositionController::class,'index'])->name('admin.adsposition.index');
    Route::get('/admin/adsposition/add', [adspositionController::class,'create']);
    Route::post('/admin/adsposition-store', [adspositionController::class,'store'])->name('adsposition.store');
    Route::get('/admin/adsposition-delet/{id}', [adspositionController::class,'deleteadsposition'])->name('adsposition.delet');
    Route::get('/admin/adsposition-edit/{id}', [adspositionController::class,'showadsposition'])->name('adsposition.edit');
    Route::post('/admin/adsposition-update/{id}', [adspositionController::class,'update'])->name('adsposition.update');
    Route::get('/admin/adsposition/status/{id}', [adspositionController::class,'adspositionstatus'])->name('adsposition.status');
});


Route::middleware(['auth','check-permission:Editor|Admin|Superadmin|Author'])->group(function () {

    // BACKEND SECTION
    Route::get('/admin/dashboard', [HomeController::class,'index']) -> name('admin');

    Route::get('/admin/users', [UserController::class,'index']) -> name('admin.user.index');
    Route::get('/admin/users/add', [UserController::class,'create']) -> name('admin.user.create');
    Route::post('/admin/users/store', [UserController::class,'store'])->name('admin.user.store');
    Route::get('/admin/users/delete/{id}', [UserController::class,'delete'])->name('admin.user.delete');
    Route::get('/admin/users/edit/{id}', [UserController::class,'show'])->name('admin.user.edit');
    Route::post('/admin/users/update/{id}', [UserController::class,'update'])->name('admin.user.update');
    Route::get('/admin/users/status/{id}', [UserController::class,'userstatus'])->name('users.status');
    Route::get('/admin/users/role/{id}', [UserController::class,'userrole'])->name('users.role');

    // Profile
    Route::get('/my/profile', [App\Http\Controllers\BackendController::class, 'profile'])->name('admin.profile.index');
    Route::post('/my/profile/{id}', [App\Http\Controllers\BackendController::class, 'profileUpdate'])->name('admin.profile.update');

    //category
    Route::get('/admin/category', [CategoryController::class,'index'])->name('admin.category.index');
    Route::get('/admin/category/add', [CategoryController::class,'create']);
    Route::post('/admin/category-store', [CategoryController::class,'store'])->name('category.store');
    Route::get('/admin/category-delet/{id}', [CategoryController::class,'deletecategory'])->name('category.delet');
    Route::get('/admin/category-edit/{id}', [CategoryController::class,'showcategory'])->name('category.edit');
    Route::post('/admin/category-update/{id}', [CategoryController::class,'update'])->name('category.update');
    Route::get('/admin/category/status/{id}', [CategoryController::class,'categorystatus'])->name('category.status');
    Route::get('/admin/category/nav_display/{id}', [CategoryController::class,'nav_display'])->name('category.nav.display');
    Route::post('/admin/category-edit/sn/{category_id}', [CategoryController::class,'sn_update'])->name('category.sn.update');

    //subcategory
    Route::get('/admin/subcategory', [SubcategoryController::class,'index'])->name('admin.subcategory.index');
    Route::get('/admin/subcategory/add', [SubcategoryController::class,'create']);
    Route::post('/admin/subcategory-store', [SubcategoryController::class,'store'])->name('subcategory.store');
    Route::get('/admin/subcategory-delet/{id}', [SubcategoryController::class,'deletesubcategory'])->name('subcategory.delet');
    Route::get('/admin/subcategory-edit/{id}', [SubcategoryController::class,'showsubcategory'])->name('subcategory.edit');
    Route::post('/admin/subcategory-update/{id}', [SubcategoryController::class,'update'])->name('subcategory.update');
    Route::get('/admin/subcategory/status/{id}', [SubcategoryController::class,'subcategorystatus'])->name('subcategory.status');

    //links
    Route::get('/admin/links', [LinksController::class,'index'])->name('admin.links.index');
    Route::get('/admin/links/add', [LinksController::class,'create']);
    Route::post('/admin/links-store', [LinksController::class,'store'])->name('links.store');
    Route::get('/admin/links-delet/{id}', [LinksController::class,'deletelinks'])->name('links.delet');
    Route::get('/admin/links-edit/{id}', [LinksController::class,'showlinks'])->name('links.edit');
    Route::post('/admin/links-update/{id}', [LinksController::class,'update'])->name('links.update');
    Route::get('/admin/links/status/{id}', [LinksController::class,'linksstatus'])->name('links.status');

    //gallery
    Route::get('/admin/gallery', [GalleryController::class,'index'])->name('admin.gallery.index');
    Route::get('/admin/gallery/add', [GalleryController::class,'create']);
    Route::post('/admin/gallery-store', [GalleryController::class,'store'])->name('gallery.store');
    Route::get('/admin/gallery-delet/{id}', [GalleryController::class,'deletegallery'])->name('gallery.delet');
    Route::get('/admin/gallery-edit/{id}', [GalleryController::class,'showgallery'])->name('gallery.edit');
    Route::post('/admin/gallery-update/{id}', [GalleryController::class,'update'])->name('gallery.update');
    Route::get('/admin/gallery/status/{id}', [GalleryController::class,'gallerystatus'])->name('gallery.status');

    //epaper
    Route::get('/admin/epaper', [EpaperController::class,'index'])->name('admin.epaper.index');
    Route::get('/admin/epaper/add', [EpaperController::class,'create']);
    Route::post('/admin/epaper-store', [EpaperController::class,'store'])->name('epaper.store');
    Route::get('/admin/epaper-delet/{id}', [EpaperController::class,'deleteepaper'])->name('epaper.delet');
    Route::get('/admin/epaper-edit/{id}', [EpaperController::class,'showepaper'])->name('epaper.edit');
    Route::post('/admin/epaper-update/{id}', [EpaperController::class,'update'])->name('epaper.update');
    Route::get('/admin/epaper/status/{id}', [EpaperController::class,'epaperstatus'])->name('epaper.status');

    //bpa
    Route::get('/admin/bpa', [BpaController::class,'index'])->name('admin.bpa.index');
    Route::get('/admin/bpa/add', [BpaController::class,'create']);
    Route::post('/admin/bpa-store', [BpaController::class,'store'])->name('bpa.store');
    Route::get('/admin/bpa-delet/{id}', [BpaController::class,'deletebpa'])->name('bpa.delet');
    Route::get('/admin/bpa-edit/{id}', [BpaController::class,'showbpa'])->name('bpa.edit');
    Route::post('/admin/bpa-update/{id}', [BpaController::class,'update'])->name('bpa.update');
    Route::get('/admin/bpa/status/{id}', [BpaController::class,'bpastatus'])->name('bpa.status');

    //live
    Route::get('/admin/live', [LiveController::class,'index'])->name('admin.live.index');
    Route::get('/admin/live/add', [LiveController::class,'create']);
    Route::post('/admin/live-store', [LiveController::class,'store'])->name('live.store');
    Route::get('/admin/live-delet/{id}', [LiveController::class,'deletelive'])->name('live.delet');
    Route::get('/admin/live-edit/{id}', [LiveController::class,'showlive'])->name('live.edit');
    Route::post('/admin/live-update/{id}', [LiveController::class,'update'])->name('live.update');
    Route::get('/admin/live/status/{id}', [LiveController::class,'livestatus'])->name('live.status');

    //ads
    Route::get('/admin/ads', [AdsController::class,'index'])->name('admin.ads.index');
    Route::get('/admin/ads/add', [AdsController::class,'create']);
    Route::get('/admin/ads/addlist{id}', [AdsController::class,'adslist'])->name('adslist.list');
    Route::get('/admin/ads/adsdetail{id}', [AdsController::class,'adsdetail'])->name('adsdetail');
    Route::post('/admin/ads-store', [AdsController::class,'store'])->name('ads.store');
    Route::get('/admin/ads-delet/{id}', [AdsController::class,'deleteads'])->name('ads.delet');
    Route::get('/admin/ads-edit/{id}', [AdsController::class,'showads'])->name('ads.edit');
    Route::post('/admin/ads-update/{id}', [AdsController::class,'update'])->name('ads.update');
    Route::get('/admin/ads/status/{id}', [AdsController::class,'adsstatus'])->name('ads.status');
    Route::post('/admin/ads-edit/sn/{ads_id}', [AdsController::class,'sn_update'])->name('ads.sn.update');

    //video
    Route::get('/admin/video', [VideoController::class,'index'])->name('admin.video.index');
    Route::get('/admin/video/add', [VideoController::class,'create']);
    Route::post('/admin/video-store', [VideoController::class,'store'])->name('video.store');
    Route::get('/admin/video-delet/{id}', [VideoController::class,'deletevideo'])->name('video.delet');
    Route::get('/admin/video-edit/{id}', [VideoController::class,'showvideo'])->name('video.edit');
    Route::post('/admin/video-update/{id}', [VideoController::class,'update'])->name('video.update');
    Route::get('/admin/video/status/{id}', [VideoController::class,'videostatus'])->name('video.status');

    //tiktok
    Route::get('/admin/tiktok', [TiktokController::class,'index'])->name('admin.tiktok.index');
    Route::get('/admin/tiktok/add', [TiktokController::class,'create']);
    Route::post('/admin/tiktok-store', [TiktokController::class,'store'])->name('tiktok.store');
    Route::get('/admin/tiktok-delet/{id}', [TiktokController::class,'deletetiktok'])->name('tiktok.delet');
    Route::get('/admin/tiktok-edit/{id}', [TiktokController::class,'showtiktok'])->name('tiktok.edit');
    Route::post('/admin/tiktok-update/{id}', [TiktokController::class,'update'])->name('tiktok.update');
    Route::get('/admin/tiktok/status/{id}', [TiktokController::class,'tiktokstatus'])->name('tiktok.status');

    //tags
    Route::get('/admin/tags', [TagsController::class,'index'])->name('admin.tags.index');
    Route::get('/admin/tags/add', [TagsController::class,'create']);
    Route::post('/admin/tags-store', [TagsController::class,'store'])->name('tags.store');
    Route::get('/admin/tags-delet/{id}', [TagsController::class,'deletetags'])->name('tags.delet');
    Route::get('/admin/tags-edit/{id}', [TagsController::class,'showtags'])->name('tags.edit');
    Route::post('/admin/tags-update/{id}', [TagsController::class,'update'])->name('tags.update');
    Route::get('/admin/tags/status/{id}', [TagsController::class,'tagsstatus'])->name('tags.status');

    //Setting
    Route::get('/admin/setting', [SettingController::class,'index'])->name('admin.setting.index');
    Route::get('/admin/setting/add', [SettingController::class,'create']);
    Route::post('/admin/setting-store', [SettingController::class,'store'])->name('setting.store');
    Route::get('/admin/setting-delet/{id}', [SettingController::class,'deletesetting'])->name('setting.delet');
    Route::get('/admin/setting-edit/{id}', [SettingController::class,'showsetting'])->name('setting.edit');
    Route::post('/admin/setting-update/{id}', [SettingController::class,'update'])->name('setting.update');
    Route::get('/admin/setting/status/{id}', [SettingController::class,'settingstatus'])->name('setting.status');

    //post
    Route::get('/admin/post', [PostController::class,'index'])->name('admin.post.index');
    Route::get('/admin/post/add', [PostController::class,'create']);
    Route::post('/admin/post-store', [PostController::class,'store'])->name('post.store');
    Route::get('/admin/post-delet/{id}', [PostController::class,'deletepost'])->name('post.delet');
    Route::get('/admin/post-edit/{id}', [PostController::class,'showpost'])->name('post.edit');
    Route::post('/admin/post-update/{id}', [PostController::class,'update'])->name('post.update');
    Route::get('/admin/post/status/{id}', [PostController::class,'poststatus'])->name('post.status');
    Route::get('/admin/post/is_featured/{id}', [PostController::class,'is_featured'])->name('post.is_featured');
    // post image
    Route::get('/admin/all_images', [PostImageController::class, 'index']);
    Route::post('/admin/store/image', [PostImageController::class, 'store_image']);
    Route::post('/admin/store/image/ads', [PostImageController::class, 'store_image_ads']);
    Route::post('/admin/update/image/{id}', [PostImageController::class, 'update_image']);


    //feedback
    Route::get('/admin/feedback', [FeedbackController::class,'index'])->name('admin.feedback.index');
    Route::get('/admin/feedback/add', [FeedbackController::class,'create']);
    Route::post('/admin/feedback-store', [FeedbackController::class,'store'])->name('feedback.store');
    Route::get('/admin/feedback-delet/{id}', [FeedbackController::class,'deletefeedback'])->name('feedback.delet');
    Route::get('/admin/feedback-edit/{id}', [FeedbackController::class,'showfeedback'])->name('feedback.edit');
    Route::post('/admin/feedback-update/{id}', [FeedbackController::class,'update'])->name('feedback.update');
    Route::get('/admin/feedback/status/{id}', [FeedbackController::class,'feedbackstatus'])->name('feedback.status');

    //aboutus
    Route::get('/admin/aboutus', [AboutusController::class,'index'])->name('admin.aboutus.index');
    Route::get('/admin/aboutus/add', [AboutusController::class,'create']);
    Route::post('/admin/aboutus-store', [AboutusController::class,'store'])->name('aboutus.store');
    Route::get('/admin/aboutus-delet/{id}', [AboutusController::class,'deleteaboutus'])->name('aboutus.delet');
    Route::get('/admin/aboutus-edit/{id}', [AboutusController::class,'showaboutus'])->name('aboutus.edit');
    Route::post('/admin/aboutus-update/{id}', [AboutusController::class,'update'])->name('aboutus.update');
    Route::get('/admin/aboutus/status/{id}', [AboutusController::class,'aboutusstatus'])->name('aboutus.status');
    //termsandconditions
    Route::get('/admin/termsandconditions', [termsandconditionsController::class,'index'])->name('admin.termsandconditions.index');
    Route::get('/admin/termsandconditions/add', [termsandconditionsController::class,'create']);
    Route::post('/admin/termsandconditions-store', [termsandconditionsController::class,'store'])->name('termsandconditions.store');
    Route::get('/admin/termsandconditions-delet/{id}', [termsandconditionsController::class,'deletetermsandconditions'])->name('termsandconditions.delet');
    Route::get('/admin/termsandconditions-edit/{id}', [termsandconditionsController::class,'showtermsandconditions'])->name('termsandconditions.edit');
    Route::post('/admin/termsandconditions-update/{id}', [termsandconditionsController::class,'update'])->name('termsandconditions.update');
    Route::get('/admin/termsandconditions/status/{id}', [termsandconditionsController::class,'termsandconditionsstatus'])->name('termsandconditions.status');
    //contactus
    Route::get('/admin/contactus', [ContactusController::class,'index'])->name('admin.contactus.index');
    Route::get('/admin/contactus/add', [ContactusController::class,'create']);
    Route::post('/admin/contactus-store', [ContactusController::class,'store'])->name('contactus.store');
    Route::get('/admin/contactus-delet/{id}', [ContactusController::class,'deletecontactus'])->name('contactus.delet');
    Route::get('/admin/contactus-edit/{id}', [ContactusController::class,'showcontactus'])->name('contactus.edit');
    Route::post('/admin/contactus-update/{id}', [ContactusController::class,'update'])->name('contactus.update');
    Route::get('/admin/contactus/status/{id}', [ContactusController::class,'contactusstatus'])->name('contactus.status');
    //privacypolicy
    Route::get('/admin/privacypolicy', [PrivacypolicyController::class,'index'])->name('admin.privacypolicy.index');
    Route::get('/admin/privacypolicy/add', [PrivacypolicyController::class,'create']);
    Route::post('/admin/privacypolicy-store', [PrivacypolicyController::class,'store'])->name('privacypolicy.store');
    Route::get('/admin/privacypolicy-delet/{id}', [PrivacypolicyController::class,'deleteprivacypolicy'])->name('privacypolicy.delet');
    Route::get('/admin/privacypolicy-edit/{id}', [PrivacypolicyController::class,'showprivacypolicy'])->name('privacypolicy.edit');
    Route::post('/admin/privacypolicy-update/{id}', [PrivacypolicyController::class,'update'])->name('privacypolicy.update');
    Route::get('/admin/privacypolicy/status/{id}', [PrivacypolicyController::class,'privacypolicystatus'])->name('privacypolicy.status');
    //nepaliprice
    Route::get('/admin/nepaliprice', [NepalipriceController::class,'index'])->name('admin.nepaliprice.index');
    Route::get('/admin/nepaliprice/add', [NepalipriceController::class,'create']);
    Route::post('/admin/nepaliprice-store', [NepalipriceController::class,'store'])->name('nepaliprice.store');
    Route::get('/admin/nepaliprice-delet/{id}', [NepalipriceController::class,'deletenepaliprice'])->name('nepaliprice.delet');
    Route::get('/admin/nepaliprice-edit/{id}', [NepalipriceController::class,'shownepaliprice'])->name('nepaliprice.edit');
    Route::post('/admin/nepaliprice-update/{id}', [NepalipriceController::class,'update'])->name('nepaliprice.update');
    Route::get('/admin/nepaliprice/status/{id}', [NepalipriceController::class,'nepalipricestatus'])->name('nepaliprice.status');
});

Auth::routes();
Route::get('/users/logout', [App\Http\Controllers\UserController::class, 'logout'])->name('logout');
