@extends('layout')

@section('content')
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h2>Student Details</h2>
            <div>
                <a href="{{ route('students.edit', $student->id) }}" class="btn btn-primary btn-sm">
                    <i class="fa fa-pencil-square-o" aria-hidden="true"></i> Edit
                </a>
                <a href="{{ route('students.index') }}" class="btn btn-secondary btn-sm">
                    <i class="fa fa-arrow-left" aria-hidden="true"></i> Back to List
                </a>
            </div>
        </div>
        <div class="card-body">
            <div class="row mb-3">
                <div class="col-md-3">
                    <strong>ID:</strong>
                </div>
                <div class="col-md-9">
                    {{ $student->id }}
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-3">
                    <strong>Name:</strong>
                </div>
                <div class="col-md-9">
                    {{ $student->name }}
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-3">
                    <strong>Address:</strong>
                </div>
                <div class="col-md-9">
                    {{ $student->address }}
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-3">
                    <strong>Phone Number:</strong>
                </div>
                <div class="col-md-9">
                    {{ $student->phone_number ?? 'N/A' }}
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-3">
                    <strong>Created At:</strong>
                </div>
                <div class="col-md-9">
                    {{ $student->created_at->format('F d, Y h:i A') }}
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-3">
                    <strong>Updated At:</strong>
                </div>
                <div class="col-md-9">
                    {{ $student->updated_at->format('F d, Y h:i A') }}
                </div>
            </div>

            <div class="mt-4">
                <form method="POST" action="{{ route('students.destroy', $student->id) }}" style="display:inline">
                    @method('DELETE')
                    @csrf
                    <button type="submit" class="btn btn-danger" onclick="return confirm('Are you sure you want to delete this student?')">
                        <i class="fa fa-trash-o" aria-hidden="true"></i> Delete Student
                    </button>
                </form>
            </div>
        </div>
    </div>
@endsection

