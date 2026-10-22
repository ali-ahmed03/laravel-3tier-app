<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    $tasks = DB::table('tasks')
        ->orderByDesc('id')
        ->get();

    return view('tasks', compact('tasks'));
});

Route::post('/tasks', function (Request $request) {
    $validated = $request->validate([
        'title' => ['required', 'string', 'max:255'],
    ]);

    DB::table('tasks')->insert([
        'title' => $validated['title'],
        'completed' => false,
        'created_at' => now(),
        'updated_at' => now(),
    ]);

    return redirect('/');
});

Route::post('/tasks/{id}/toggle', function (int $id) {
    $task = DB::table('tasks')->where('id', $id)->first();

    abort_unless($task, 404);

    DB::table('tasks')->where('id', $id)->update([
        'completed' => !$task->completed,
        'updated_at' => now(),
    ]);

    return redirect('/');
});

Route::post('/tasks/{id}/delete', function (int $id) {
    DB::table('tasks')->where('id', $id)->delete();

    return redirect('/');
});
