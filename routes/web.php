<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controller\studentController;

Route::get('/', function () {
    return view('layout');
});


Route::resource('/students',StudentController::class);

