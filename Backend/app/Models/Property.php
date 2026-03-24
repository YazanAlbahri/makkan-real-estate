<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Property extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'type',
        'rooms',
        'price',
        'location',
        'area',
        'property_for',
    ];

    protected $appends = ['image_url'];

    public function getImageUrlAttribute()
    {
        $image = $this->images()->first();
        return $image ? asset('storage/' . $image->image) : null;
    }

    // علاقة مع المستخدم
    public function user()
    {
        return $this->belongsTo(User::class);
    }
    
        public function images()
    {
        return $this->hasMany(PropertyImage::class);
    }

    // علاقة للصورة الرئيسية فقط
    public function mainImage()
    {
        return $this->hasOne(PropertyImage::class)->where('is_main', true);
    }

    public function likes()
{
    return $this->hasMany(PropertyLike::class);
}
}
