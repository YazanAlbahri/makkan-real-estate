<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Property;
use Illuminate\Support\Facades\Storage;
use App\Models\PropertyImage;
use App\Models\PropertyLike;
use App\Models\User;

use Illuminate\Support\Facades\Auth;
use Illuminate\Foundation\Auth\Access\AuthorizesRequests;

class PropertyController extends Controller
{
    use AuthorizesRequests;

    // إنشاء عقار جديد
    public function store(Request $request)
    {

        if (!Auth::check()) {
            return response()->json(['error' => 'Unauthorized'], 401);
        }

        try {
            $validated = $request->validate([
                'type' => 'required|string',
                'rooms' => 'nullable|integer',
                'location' => 'required|string',
                'area' => 'nullable|integer',
                'property_for' => 'required|string',
            ]);

            $predictedPrice = $this->predictPrice($request->all());

            // $property = Auth()->user()->properties()->create($validated);

            $property = Property::create([
                'type' => $request->type,
                'rooms' => $request->rooms,
                'location' => $request->location,
                'area' => $request->area,
                'property_for' => $request->property_for,
                'price' => $predictedPrice,
                'user_id' => $request->user()->id,
            ]);

            return response()->json($property, 201);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json([
                'errors' => $e->errors()
            ], 422);
        } catch (\Exception $e) {
            return response()->json([
                'message' => 'Server Error',
                'error' => $e->getMessage()
            ], 500);
        }
    }

// عرض كل العقارات مع الفلترة والـ Pagination
    public function index(Request $request)
    {
        // إزالة الفاصلة المنقوطة المزدوجة التي كانت موجودة بالخطأ
        $query = Property::with(['user', 'mainImage', 'images'])->withCount('likes');

        // 🔍 فلترة السعر
        if ($request->filled('min_price')) {
            $query->where('price', '>=', $request->min_price);
        }

        if ($request->filled('max_price')) {
            $query->where('price', '<=', $request->max_price);
        }

        // 📍 الموقع
        if ($request->filled('location')) {
            $query->where('location', 'LIKE', '%' . $request->location . '%');
        }

        // 🏠 النوع (مهم جداً: تحويل النص القادم من Flutter إلى مصفوفة)
        if ($request->filled('type')) {
            // يحول "House,Apartment" إلى ['House', 'Apartment']
            $typesArray = explode(',', $request->type);
            $query->whereIn('type', $typesArray);
        }

        // 🚪 عدد الغرف (بشرط ألا تكون القيمة القادمة "Any")
        if ($request->filled('rooms') && $request->rooms !== 'Any') {
            $query->where('rooms', $request->rooms);
        }

        // 🔑 نوع العقار (مفقودة في كودك: للبيع أم للإيجار)
        if ($request->filled('property_for') && $request->property_for !== 'Any') {
            $query->where('property_for', $request->property_for);
        }

        // جلب البيانات مع الباجينيشن (15 عنصر في كل صفحة)
        $properties = $query->latest()->paginate(15);

        return response()->json($properties);
    }

    // عرض عقار واحد
    public function show(Property $property)
    {
        return response()->json($property->load(['user', 'images', 'mainImage']));
    }

    // تعديل عقار
    public function update(Request $request, Property $property)
    {
        $this->authorize('update', $property);

        $data = $request->validate([
            'type' => 'required|string',
            'rooms' => 'nullable|integer',
            'location' => 'required|string',
            'area' => 'nullable|integer',
            'property_for' => 'required|string',
        ]);

        $property->update($data);

        return response()->json([
            'message' => 'Property updated successfully',
            'property' => $property
        ]);
    }

    public function uploadImages(Request $request, Property $property)
    {
        // بس صاحب العقار
        if ($request->user()->id !== $property->user_id) {
            return response()->json(['message' => 'Forbidden'], 403);
        }

        $request->validate([
            'images' => 'required|array',
            'images.*' => 'image|mimes:jpg,jpeg,png|max:2048'
        ]);

        $urls = [];

        $hasMain = $property->images()->where('is_main', true)->exists();

        foreach ($request->file('images') as $index => $image) {

            $path = $image->store('properties', 'public');

            $property->images()->create([
                'image' => $path,
                'is_main' => !$hasMain && $index === 0
            ]);

            $urls[] = asset('storage/' . $path);
        }
        return response()->json([
            'message' => 'Images uploaded successfully',
            'images' => $urls
        ]);
    }

    // حذف عقار
    public function destroy(Property $property)
    {
        $this->authorize('delete', $property);

        $property->delete();

        return response()->json([
            'message' => 'Property deleted successfully'
        ]);
    }

public function toggleLike($propertyId)
{
    $user = Auth::user();

    if (!$user) {
        return response()->json(['message' => 'Unauthorized'], 401);
    }

    $property = Property::findOrFail($propertyId); 

    $like = PropertyLike::where('user_id', $user->id)
        ->where('property_id', $propertyId)
        ->first();

    if ($like) {
        $like->delete();

        return response()->json([
            'liked' => false,
            'likes_count' => $property->likes()->count()
        ]);
    }

    PropertyLike::create([
        'user_id' => $user->id,
        'property_id' => $propertyId
    ]);

    return response()->json([
        'liked' => true,
        'likes_count' => $property->likes()->count()
    ]);
}
    // دالة مؤقتة للتقييم (ممكن نربطها مع AI لاحقاً)
    private function predictPrice($data)
    {
        $basePrice = 50000;

        return $basePrice;
    }
}
