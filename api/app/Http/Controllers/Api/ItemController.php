<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Item;
use Exception;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class ItemController extends Controller
{
    // GET /api/items
    public function index()
    {
        try {
            $items = Item::orderBy('id', 'desc')->get();

            return response()->json([
                'success' => true,
                'message' => 'Items retrieved successfully',
                'data' => $items,
            ], 200);
        } catch (Exception $e) {
            return $this->serverError();
        }
    }

    // GET /api/items/{id}
    public function show($id)
    {
        try {
            $item = Item::find($id);

            if (!$item) {
                return response()->json([
                    'success' => false,
                    'message' => 'Item not found',
                    'data' => null,
                ], 404);
            }

            return response()->json([
                'success' => true,
                'message' => 'Item retrieved successfully',
                'data' => $item,
            ], 200);
        } catch (Exception $e) {
            return $this->serverError();
        }
    }

    // POST /api/items
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'description' => 'required|string',
            'category' => 'required|string|max:100',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'errors' => $validator->errors(),
            ], 422);
        }

        try {
            $item = Item::create($validator->validated());

            return response()->json([
                'success' => true,
                'message' => 'Item created successfully',
                'data' => $item,
            ], 201);
        } catch (Exception $e) {
            return $this->serverError();
        }
    }

    private function serverError()
    {
        return response()->json([
            'success' => false,
            'message' => 'Something went wrong on the server',
            'data' => null,
        ], 500);
    }
}
