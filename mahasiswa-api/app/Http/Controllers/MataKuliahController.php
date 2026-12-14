<?php

namespace App\Http\Controllers;

use App\Models\MataKuliah;
use Illuminate\Http\Request;

class MataKuliahController extends Controller
{
    public function index()
    {
        return MataKuliah::all();
    }

    public function store(Request $request)
    {
        $request->validate([
            'kode' => 'required|string|unique:mata_kuliah',
            'matakuliah' => 'required|string',
            'sks' => 'required|integer',
            'semester' => 'required|integer',
        ]);

        return MataKuliah::create($request->all());
    }

    public function show($id)
    {
        return MataKuliah::findOrFail($id);
    }

    public function update(Request $request, $id)
    {
        $mk = MataKuliah::findOrFail($id);
        $request->validate([
            'kode' => 'sometimes|required|string|unique:mata_kuliah,kode,' . $mk->id,
            'matakuliah' => 'sometimes|required|string',
            'sks' => 'sometimes|required|integer',
            'semester' => 'sometimes|required|integer',
        ]);

        $mk->update($request->all());
        return $mk;
    }

    public function destroy($id)
    {
        $mk = MataKuliah::findOrFail($id);
        $mk->delete();
        return response()->noContent();
    }
}