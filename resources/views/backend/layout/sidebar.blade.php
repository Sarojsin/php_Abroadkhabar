<div class="nav-left-sidebar sidebar-dark">
    <div class="menu-list">
        <nav class="navbar navbar-expand-lg navbar-light">
            <a class="d-xl-none d-lg-none" href="#">Dashboard</a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav flex-column">
                    <li class="nav-item ">
                        <a class="nav-link active" href="{{ route('admin')}}"><i class="fa fa-fw fa-user-circle"></i>Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ (request()->segment(2) == 'post') ? 'active' : '' }}" data-toggle="collapse" aria-expanded="false" data-target="#submenu-1" aria-controls="submenu-1">
                          <i class="far fa-clone"></i></i>Post
                        </a>
                        <div id="submenu-1" class="collapse submenu {{ (request()->segment(2) == 'post') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'post') && (request()->segment(3) == null)) ? 'active' : '' }}" href="/admin/post">All Post </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'post') && (request()->segment(3) == null)) ? 'active' : '' }}" href="/admin/post/add"> Add Post </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'post') && (request()->segment(3) == null)) ? 'active' : '' }}" href="/admin/tags"> Tags </a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    {{-- <li class="nav-item">
                        <a class="nav-link {{ (request()->segment(2) == 'nepaliprice') ? 'active' : '' }}" data-toggle="collapse" aria-expanded="false" data-target="#submenu-125" aria-controls="submenu-125">
                            <i class="fas fa-dollar-sign"></i>Nepali Oil Price
                        </a>
                        <div id="submenu-125" class="collapse submenu {{ (request()->segment(2) == 'nepaliprice') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'nepaliprice') && (request()->segment(3) == null)) ? 'active' : '' }}" href="/admin/nepaliprice">Nepali Rates </a>
                                </li>
                            </ul>
                        </div>
                    </li> --}}
                    <li class="nav-item ">
                        <a class="nav-link {{ (request()->segment(2) == 'gallery') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-4" aria-controls="submenu-4">
                            <i class="fas fa-images"></i>Gallery
                        </a>
                        <div id="submenu-4" class="collapse submenu {{ (request()->segment(2) == 'gallery') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'gallery') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/gallery') }}"> All Image </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'gallery') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/gallery/add') }}"> Add Image </a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    <li class="nav-item ">
                        <a class="nav-link {{ (request()->segment(2) == 'epaper') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-444" aria-controls="submenu-444">
                            <i class="fas fa-images"></i>Epaper
                        </a>
                        <div id="submenu-444" class="collapse submenu {{ (request()->segment(2) == 'epaper') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'epaper') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/epaper') }}"> All epaper </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'epaper') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/epaper/add') }}"> Add Image </a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    <li class="nav-item ">
                        <a class="nav-link {{ (request()->segment(2) == 'link') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-4444" aria-controls="submenu-4444">
                            <i class="far fa-flag"></i>Live Video Link
                        </a>
                        <div id="submenu-4444" class="collapse submenu {{ (request()->segment(2) == 'live') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'live') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/live') }}"> All Live </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'live') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/live/add') }}"> Add Live </a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    <li class="nav-item ">
                        <a class="nav-link {{ (request()->segment(2) == 'video') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-9" aria-controls="submenu-9">
                            <i class="far fa-calendar-alt"></i>Videos
                        </a>
                        <div id="submenu-9" class="collapse submenu {{ (request()->segment(2) == 'video') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'video') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/video') }}"> All Video </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'video') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/video/add') }}"> Add Video </a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    <!--<li class="nav-item ">-->
                    <!--    <a class="nav-link {{ (request()->segment(2) == 'tiktok') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-999" aria-controls="submenu-999">-->
                    <!--        <i class="far fa-calendar-alt"></i>Tiktok Videos-->
                    <!--    </a>-->
                    <!--    <div id="submenu-999" class="collapse submenu {{ (request()->segment(2) == 'tiktok') ? 'show' : '' }}" style="">-->
                    <!--        <ul class="nav flex-column">-->
                    <!--            <li class="nav-item">-->
                    <!--                <a class="nav-link {{ ((request()->segment(2) == 'tiktok') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/tiktok') }}"> All Tiktok </a>-->
                    <!--            </li>-->
                    <!--            <li class="nav-item">-->
                    <!--                <a class="nav-link {{ ((request()->segment(2) == 'tiktok') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/tiktok/add') }}"> Add Tiktok </a>-->
                    <!--            </li>-->
                    <!--        </ul>-->
                    <!--    </div>-->
                    <!--</li>-->
                    <li class="nav-item">
                        <a class="nav-link {{ (request()->segment(2) == 'ads') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-19" aria-controls="submenu-19">
                            <i class="fas fa-images"></i>Ads</a>
                        <div id="submenu-19" class="collapse submenu {{ (request()->segment(2) == 'ads') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'ads') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/ads') }}"> All ads </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'ads') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/ads/add') }}"> Add ads </a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    <!--<li class="nav-item">-->
                    <!--    <a class="nav-link {{ (request()->segment(2) == 'bpa') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-533" aria-controls="submenu-533">-->
                    <!--        <i class="fas fa-users"></i>Business Promotion Advertising</a>-->
                    <!--    <div id="submenu-533" class="collapse submenu {{ (request()->segment(2) == 'bpa') ? 'show' : '' }}" style="">-->
                    <!--        <ul class="nav flex-column">-->
                    <!--            <li class="nav-item">-->
                    <!--                <a class="nav-link {{ ((request()->segment(2) == 'bpa') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/bpa') }}"> All bpa </a>-->
                    <!--            </li>-->
                    <!--            <li class="nav-item">-->
                    <!--                <a class="nav-link {{ ((request()->segment(2) == 'bpa') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/bpa/add') }}"> Add bpa </a>-->
                    <!--            </li>-->
                    <!--        </ul>-->
                    <!--    </div>-->
                    <!--</li>-->
                    <li class="nav-item">
                        <a class="nav-link {{ (request()->segment(2) == 'category') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-3" aria-controls="submenu-3">
                            <i class="far fa-flag"></i>Category
                        </a>
                        <div id="submenu-3" class="collapse submenu {{ (request()->segment(2) == 'category') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'category') && (request()->segment(3) == null)) ? 'active' : '' }}" href="/admin/category">  Category </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'category') && (request()->segment(3) == null)) ? 'active' : '' }}" href="/admin/category/add"> Add Category</a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ (request()->segment(2) == 'subcategory') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-10" aria-controls="submenu-10">
                            <i class="far fa-flag"></i>Sub-Category
                        </a>
                        <div id="submenu-10" class="collapse submenu {{ (request()->segment(2) == 'subcategory') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'subcategory') && (request()->segment(3) == null)) ? 'active' : '' }}" href="/admin/subcategory">  Sub-Category </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'subcategory') && (request()->segment(3) == null)) ? 'active' : '' }}" href="/admin/subcategory/add"> Add Sub-Category</a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ (request()->segment(2) == 'links') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-5" aria-controls="submenu-5">
                            <i class="fas fa-users"></i>Social MediaLinks</a>
                        <div id="submenu-5" class="collapse submenu {{ (request()->segment(2) == 'links') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'links') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/links') }}"> All Links </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'links') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/links/add') }}"> Add Links </a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ (request()->segment(2) == 'links') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-52" aria-controls="submenu-52">
                            <i class="fas fa-comment-dots"></i>Feedback or Comments</a>
                        <div id="submenu-52" class="collapse submenu {{ (request()->segment(2) == 'links') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'links') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/feedback') }}"> All Feedback </a>
                                </li>
                                <!--<li class="nav-item">-->
                                <!--    <a class="nav-link {{ ((request()->segment(2) == 'links') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/feedback/add') }}"> Add Feedback </a>-->
                                <!--</li>-->
                            </ul>
                        </div>
                    </li>
                    @if(checkPermission(['Superadmin','Admin']))
                    <li class="nav-item">
                        <a class="nav-link {{ (request()->segment(2) == 'feedback') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-88" aria-controls="submenu-17">
                            <i class="far fa-clone"></i>Pages</a>
                        <div id="submenu-88" class="collapse submenu {{ (request()->segment(2) == 'feedback') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'feedback') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/aboutus') }}"> Aboutus </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'feedback') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/contactus') }}"> Contactus </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'feedback') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/privacypolicy') }}"> PrivacyPolicy </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'feedback') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/termsandconditions') }}"> Termsandconditions </a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    <li class="nav-divider">
                        Users
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ (request()->segment(2) == 'users') ? 'active' : '' }}" data-toggle="collapse" aria-expanded="false" data-target="#submenu-7" aria-controls="submenu-7">
                            <i class="fas fa-user"></i> Manage Users </a>
                        <div id="submenu-7" class="collapse submenu {{ (request()->segment(2) == 'users') ? 'show' : '' }}">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'users') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/users') }}"> Users </a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    @endif
                    @if(checkPermission(['Superadmin']))
                    <li class="nav-item">
                        <a class="nav-link {{ (request()->segment(2) == 'setting') ? 'active' : '' }}" data-toggle="collapse" aria-expanded="false" data-target="#submenu-11" aria-controls="submenu-11">
                            <i class="fas fa-cogs"></i> Setting </a>
                        <div id="submenu-11" class="collapse submenu {{ (request()->segment(2) == 'setting') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'setting') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/setting') }}"> Manage Site.all info. </a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ (request()->segment(2) == 'adsposition') ? 'active' : '' }}" href="#" data-toggle="collapse" aria-expanded="false" data-target="#submenu-18" aria-controls="submenu-18">
                            <i class="fas fa-images"></i>Ads Position</a>
                        <div id="submenu-18" class="collapse submenu {{ (request()->segment(2) == 'adsposition') ? 'show' : '' }}" style="">
                            <ul class="nav flex-column">
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'adsposition') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/adsposition') }}"> Ads Position </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link {{ ((request()->segment(2) == 'adsposition') && (request()->segment(3) == null)) ? 'active' : '' }}" href="{{ url('/admin/adsposition/add') }}"> Add Ads Position </a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    @endif
                    <li class="nav-item" style="height: 70px">
                    </li>
                </ul>
            </div>
        </nav>
    </div>
</div>
