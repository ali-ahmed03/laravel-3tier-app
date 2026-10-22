
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Laravel Task Manager</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            padding: 40px 16px;
            background: #f1f5f9;
            color: #172033;
            font-family: Arial, sans-serif;
        }
        .container {
            max-width: 700px;
            margin: auto;
            background: white;
            padding: 28px;
            border-radius: 14px;
            box-shadow: 0 8px 28px #0f172a12;
        }
        h1 { margin-top: 0; }
        .subtitle { color: #64748b; }
        .add-form { display: flex; gap: 10px; margin: 24px 0; }
        input {
            min-width: 0;
            flex: 1;
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
        }
        button {
            padding: 10px 14px;
            border: 0;
            border-radius: 7px;
            cursor: pointer;
            background: #2563eb;
            color: white;
        }
        .task {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            padding: 14px 0;
            border-top: 1px solid #e2e8f0;
        }
        .task-title { overflow-wrap: anywhere; }
        .completed { color: #64748b; text-decoration: line-through; }
        .actions { display: flex; gap: 8px; flex-shrink: 0; }
        .delete { background: #dc2626; }
        .error { color: #dc2626; }
        .empty { padding: 18px 0; color: #64748b; }
        @media (max-width: 480px) {
            .container { padding: 20px; }
            .task { align-items: flex-start; }
            .actions { flex-direction: column; }
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Task Manager</h1>
    <p class="subtitle">
        Laravel + Nginx + MySQL, deployed with Docker Compose
    </p>

    @if ($errors->any())
        <p class="error">{{ $errors->first() }}</p>
    @endif

    <form class="add-form" method="POST" action="/tasks">
        @csrf
        <input
            type="text"
            name="title"
            placeholder="Enter a new task..."
            maxlength="255"
            required
        >
        <button type="submit">Add task</button>
    </form>

    <h2>Your tasks ({{ $tasks->count() }})</h2>

    @forelse ($tasks as $task)
        <div class="task">
            <span class="task-title {{ $task->completed ? 'completed' : '' }}">
                {{ $task->title }}
            </span>

            <div class="actions">
                <form method="POST" action="/tasks/{{ $task->id }}/toggle">
                    @csrf
                    <button type="submit">
                        {{ $task->completed ? 'Undo' : 'Complete' }}
                    </button>
                </form>

                <form method="POST" action="/tasks/{{ $task->id }}/delete"
                      onsubmit="return confirm('Delete this task?')">
                    @csrf
                    <button class="delete" type="submit">Delete</button>
                </form>
            </div>
        </div>
    @empty
        <p class="empty">No tasks yet. Add your first task above.</p>
    @endforelse
</div>
</body>
</html>
