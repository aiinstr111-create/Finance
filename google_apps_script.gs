// Вставте цей код у Google Apps Script, вкажіть ID таблиці,
// розгорніть як Web app (Execute as: Me, Who has access: Anyone).
const SPREADSHEET_ID = "14bEq6T2T3TY7pzs6sYOYxho_7OT7VrUNduYNp-_njQk";
const SHEET_NAME = "Витрати";

function doPost(e) {
  const payload = JSON.parse(e.postData.contents || "{}");
  const expenses = Array.isArray(payload.expenses) ? payload.expenses : [];
  const spreadsheet = SpreadsheetApp.openById(SPREADSHEET_ID);
  const sheet = spreadsheet.getSheetByName(SHEET_NAME) || spreadsheet.insertSheet(SHEET_NAME);
  const headers = ["ID", "Назва", "Категорія", "Сума, ₴", "Дата", "Коментар"];
  if (sheet.getLastRow() === 0) {
    sheet.getRange(1, 1, 1, headers.length).setValues([headers]);
  }

  const oldDataRows = Math.max(sheet.getLastRow() - 1, 0);
  if (oldDataRows > 0) sheet.deleteRows(2, oldDataRows);

  const rows = expenses.map(item => [
    item.id || "", item.title || "", item.category || "Інше",
    Number(item.amount) || 0, item.date || "", item.comment || ""
  ]);
  if (rows.length > 0) {
    sheet.getRange(2, 1, rows.length, headers.length).setValues(rows);
  }
  const deleted = Math.max(oldDataRows - rows.length, 0);

  return ContentService.createTextOutput(JSON.stringify({ ok: true, count: expenses.length, deleted }))
    .setMimeType(ContentService.MimeType.JSON);
}
