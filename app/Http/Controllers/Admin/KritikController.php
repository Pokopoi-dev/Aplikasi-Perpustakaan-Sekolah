<?php

namespace App\Http\Controllers\Admin;

use App\Models\Kritik;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Http\Controllers\Controller;

class KritikController extends Controller
{
    public function index()
    {
        $data = Kritik::latest()->paginate(10);

        return view('admin.kritik.index', compact('data'));
    }

    public function bulkDelete(Request $request)
    {
        try {
            $ids = $request->ids;

            if (!$ids || !is_array($ids)) {
                return redirect()->back()->with('error', 'Tidak ada data dipilih');
            }

            DB::table('kritik')
                ->whereIn('id_kritik', $ids)
                ->delete();

            return redirect()->back()->with('success', 'Data berhasil dihapus');

        } catch (\Throwable $e) {
            return redirect()->back()->with('error', $e->getMessage());
        }
    }
}