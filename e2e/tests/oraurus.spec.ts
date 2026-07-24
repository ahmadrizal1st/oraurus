import { test, expect } from '@playwright/test';

test.describe('Oraurus Web App E2E Visual & Functional Suite', () => {
  test('1. Verify Home Screen loads and capture screenshot', async ({ page }) => {
    await page.goto('http://localhost:8080/#/', { waitUntil: 'domcontentloaded' });
    await page.waitForTimeout(3000);
    await expect(page).toHaveTitle(/oraurus/i);
    await page.screenshot({ path: 'e2e/screenshots/home-screen.png' });
  });

  test('2. Direct navigation to Focus Session screen and capture screenshot', async ({ page }) => {
    await page.goto('http://localhost:8080/#/focus', { waitUntil: 'domcontentloaded' });
    await page.waitForTimeout(3000);
    await expect(page).toHaveTitle(/oraurus/i);
    await page.screenshot({ path: 'e2e/screenshots/focus-screen.png' });
  });

  test('3. Direct navigation to Stats screen and capture screenshot', async ({ page }) => {
    await page.goto('http://localhost:8080/#/stats', { waitUntil: 'domcontentloaded' });
    await page.waitForTimeout(3000);
    await expect(page).toHaveTitle(/oraurus/i);
    await page.screenshot({ path: 'e2e/screenshots/stats-screen.png' });
  });

  test('4. Direct navigation to Profile screen and capture screenshot', async ({ page }) => {
    await page.goto('http://localhost:8080/#/profile', { waitUntil: 'domcontentloaded' });
    await page.waitForTimeout(3000);
    await expect(page).toHaveTitle(/oraurus/i);
    await page.screenshot({ path: 'e2e/screenshots/profile-screen.png' });
  });

  test('5. Direct navigation to Block List screen and capture screenshot', async ({ page }) => {
    await page.goto('http://localhost:8080/#/blocklist', { waitUntil: 'domcontentloaded' });
    await page.waitForTimeout(3000);
    await expect(page).toHaveTitle(/oraurus/i);
    await page.screenshot({ path: 'e2e/screenshots/blocklist-screen.png' });
  });
});
