<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\API\AuthController;
use App\Http\Controllers\API\MessageController;
use App\Http\Controllers\API\PropertyController;
use App\Http\Controllers\API\ProfileController;
use App\Http\Controllers\ProfileController as ControllersProfileController;
use App\Models\Property;

Route::get('/', function () {
    return view('welcome');
});

// 7|CxIE77WQzPacMPdQUNi0joJB1OvKqEpcdUMkiLFyda29df13
Route::middleware(['auth:sanctum'])->group(function () {

});
Route::get('/login', [AuthController::class, 'loginForm'])->name('login');
Route::post('/login', [AuthController::class, 'login']);

Route::get('/register', [AuthController::class, 'registerForm'])->name('register');
Route::post('/register', [AuthController::class, 'register']);


Route::middleware('auth')->get('/dashboard', function () {
    return view('dashboard');
});

Route::middleware(['auth:sanctum', 'throttle:api'])->group(function () {

    Route::post('/logout', [AuthController::class, 'logout'])->name('logout');
    
    Route::post('/properties', [PropertyController::class, 'store']);

    Route::get('/user', function (Request $request) {
        return $request->user();
    });

    Route::get('/profile', [ProfileController::class, 'show']);
    Route::put('/profile', [ProfileController::class, 'update']);
    Route::put('/profile/password', [ProfileController::class, 'changePassword']);
});

Route::middleware('auth:sanctum')->group(function () {

    Route::get('/properties', [PropertyController::class, 'index']);      // عرض الكل
    Route::get('/properties/{property}', [PropertyController::class, 'show']); // عرض واحد
    Route::put('/properties/{property}', [PropertyController::class, 'update']); // تعديل
    Route::delete('/properties/{property}', [PropertyController::class, 'destroy']); // حذف
    Route::post('/properties/{property}/images',[PropertyController::class, 'uploadImages']);
    Route::post('/properties/{id}/like', [PropertyController::class,'toggleLike']);
    Route::get('/recommended-properties', function () {
    return Property::with(['user','images','mainImage'])
        ->withCount('likes')
        ->orderByDesc('likes_count')
        ->take(5)
        ->get();
});
});

Route::middleware('auth:sanctum')->group(function  () {
    // Route::get('/conversations/{conversation}/messages', [MessageController::class, 'inbox']);

    // 📨 إنشاء / جلب محادثة لعقار
    Route::post('/conversations', [MessageController::class, 'storeMessages']);

    // ✉️ إرسال رسالة
    Route::post('/conversations/{conversation}/messages', [MessageController::class, 'sendMessage']);

    Route::get('/conversations/{conversation}/messages',[MessageController::class, 'conversationMessages']);
});

Route::get('/ping', fn() => ['message' => 'pong!']);
