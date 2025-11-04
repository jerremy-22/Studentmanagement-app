<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\student;
use Illuminate\View\View;
class StudentController extends Controller
{

    public function index()
    {
        $students = student::all();
        return view ('students.index')->with('students', $students);
    }
    //


}