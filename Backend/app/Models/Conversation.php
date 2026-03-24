<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Conversation extends Model
{
    protected $fillable = [
        'property_id',
        'owner_id',
        'user_id',
    ];

    public function messages()
    {
        return $this->hasMany(Message::class);
    }

    public function property()
    {
        return $this->belongsTo(Property::class);
    }
}

