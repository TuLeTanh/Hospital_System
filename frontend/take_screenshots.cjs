const puppeteer = require('puppeteer');

(async () => {
  const browser = await puppeteer.launch();
  const page = await browser.newPage();
  
  await page.goto('http://localhost:5173', { waitUntil: 'networkidle0' });
  
  // Wait for React to render
  await page.waitForSelector('.search-input');
  
  // Enter query
  await page.type('.search-input', 'danh sách bệnh nhân');
  await page.click('.search-button');
  
  // Wait for table to appear
  await page.waitForSelector('table', { timeout: 30000 });
  
  // Click Split Mode
  const buttons = await page.$$('.toggle-btn');
  if (buttons.length > 1) {
      await buttons[1].click(); // Click Split View
  }
  
  // Wait for transition
  await new Promise(r => setTimeout(r, 500));
  
  // 1. Laptop
  await page.setViewport({ width: 1366, height: 768 });
  await new Promise(r => setTimeout(r, 500));
  await page.screenshot({ path: 'public/layout_1366.png' });
  
  // 2. Large
  await page.setViewport({ width: 1920, height: 1080 });
  await new Promise(r => setTimeout(r, 500));
  await page.screenshot({ path: 'public/layout_1920.png' });
  
  // 3. Maximized
  await page.setViewport({ width: 2560, height: 1440 });
  await new Promise(r => setTimeout(r, 500));
  await page.screenshot({ path: 'public/layout_2560.png' });
  
  // Also take default view screenshots just in case
  if (buttons.length > 0) {
      await buttons[0].click(); // Default View
  }
  await new Promise(r => setTimeout(r, 500));
  await page.screenshot({ path: 'public/layout_2560_default.png' });
  
  await browser.close();
  console.log("Screenshots captured in public folder.");
})();
