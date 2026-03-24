<?php

namespace App\Http\Controllers\API;
use App\Http\Controllers\Controller;
use App\Models\Conversation;
use Illuminate\Http\Request;
use App\Models\Property;

class MessageController extends Controller
{
public function storeMessages(Request $request)
{
    $property = Property::findOrFail($request->property_id);

    $conversation = Conversation::firstOrCreate([
        'property_id' => $property->id,
        'owner_id' => $property->user_id,
        'user_id' => $request->user()->id,
    ]);

    return response()->json($conversation);
}

public function conversationMessages(Conversation $conversation, Request $request)
{
    if (!in_array($request->user()->id, [
        $conversation->owner_id,
        $conversation->user_id
    ])) {
        return response()->json(['message' => 'Forbidden'], 403);
    }

return response()->json(
    $conversation->messages()->latest()->get()->map(function ($msg) use ($conversation, $request) {
        return [
            'id' => $msg->id,
            'sender_id' => $msg->sender_id,
            'receiver_id' => $msg->sender_id == $conversation->owner_id
                ? $conversation->user_id
                : $conversation->owner_id,
            'message' => $msg->message,
            'created_at' => $msg->created_at,
        ];
    })
);
}

public function sendMessage(Request $request, Conversation $conversation)
{
    if (!in_array($request->user()->id, [
        $conversation->owner_id,
        $conversation->user_id
    ])) {
        return response()->json(['message' => 'Forbidden'], 403);
    }

    $msg = $conversation->messages()->create([
        'sender_id' => $request->user()->id,
        'message' => $request->message,
    ]);

    return response()->json([
    'id' => $msg->id,
    'sender_id' => $msg->sender_id,
    'receiver_id' => $msg->sender_id == $conversation->owner_id
        ? $conversation->user_id
        : $conversation->owner_id,
    'message' => $msg->message,
    'created_at' => $msg->created_at,
], 201);
}

// public function inbox(Request $request)
// {
//     $userId = $request->user()->id;

//     $conversations = Conversation::where('owner_id', $userId)
//         ->orWhere('user_id', $userId)
//         ->with(['property'])
//         ->latest()
//         ->get();

//     return response()->json($conversations);
// }

}
