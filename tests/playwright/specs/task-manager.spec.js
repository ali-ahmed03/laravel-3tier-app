const { test, expect } = require('@playwright/test');

function uniqueTaskName(action) {
    return `E2E-${action}-${Date.now()}-${Math.floor(Math.random() * 10000)}`;
}

async function openTaskManager(page) {
    await page.goto('/');
    await expect(page.locator('h1')).toHaveText('Task Manager');
}

async function addTask(page, title) {
    await page.locator('input[name="title"]').fill(title);
    await page.getByRole('button', { name: 'Add task' }).click();

    const task = page.locator('.task').filter({
        hasText: title,
    });

    await expect(task).toBeVisible();

    return task;
}

test('homepage loads successfully', async ({ page }) => {
    await openTaskManager(page);

    await expect(
        page.getByRole('heading', { name: /your tasks/i })
    ).toBeVisible();
});

test('a new task can be added', async ({ page }) => {
    await openTaskManager(page);

    const title = uniqueTaskName('Add');

    await addTask(page, title);

    // Clean up the test task.
    const task = page.locator('.task').filter({ hasText: title });

    page.once('dialog', dialog => dialog.accept());

    await task.getByRole('button', { name: 'Delete' }).click();

    await expect(task).toHaveCount(0);
});

test('empty task title is rejected by browser validation', async ({ page }) => {
    await openTaskManager(page);

    const input = page.locator('input[name="title"]');

    await expect(input).toHaveAttribute('required', '');

    const isValid = await input.evaluate(element => element.checkValidity());

    expect(isValid).toBe(false);
});

test('a task can be completed and uncompleted', async ({ page }) => {
    await openTaskManager(page);

    const title = uniqueTaskName('Toggle');
    const task = await addTask(page, title);

    const taskTitle = task.locator('.task-title');

    await task.getByRole('button', { name: 'Complete' }).click();

    await expect(taskTitle).toHaveClass(/completed/);
    await expect(task.getByRole('button', { name: 'Undo' })).toBeVisible();

    await task.getByRole('button', { name: 'Undo' }).click();

    await expect(taskTitle).not.toHaveClass(/completed/);
    await expect(task.getByRole('button', { name: 'Complete' })).toBeVisible();

    // Clean up.
    page.once('dialog', dialog => dialog.accept());

    await task.getByRole('button', { name: 'Delete' }).click();

    await expect(task).toHaveCount(0);
});

test('a task can be deleted', async ({ page }) => {
    await openTaskManager(page);

    const title = uniqueTaskName('Delete');
    const task = await addTask(page, title);

    page.once('dialog', dialog => dialog.accept());

    await task.getByRole('button', { name: 'Delete' }).click();

    await expect(task).toHaveCount(0);
});