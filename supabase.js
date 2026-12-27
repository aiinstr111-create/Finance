
const SUPABASE_URL = "https://hnbbxzgolikpmixtxvvn.supabase.co";

const SUPABASE_PUBLISHABLE_KEY = "sb_publishable_2h6kWGPmDczTgmoyC1iMvg_S1v-Nh-e";

// Google Apps Script Web App URL. Заповніть після створення Web App,
// якщо потрібна двостороння синхронізація з Google Sheets.
const GOOGLE_SHEETS_WEBHOOK_URL = "https://script.google.com/macros/s/AKfycbzYNRbct9s_5RSkCBUdij6CnOvOFDXz_d9fpluaHe6iRX0geComopwdo2jsrfQOA9OI/exec";
const GOOGLE_SHEETS_ID = "14bEq6T2T3TY7pzs6sYOYxho_7OT7VrUNduYNp-_njQk";
const GOOGLE_SHEETS_URL = `https://docs.google.com/spreadsheets/d/${GOOGLE_SHEETS_ID}/edit?gid=0#gid=0`;

window.GOOGLE_SHEETS_WEBHOOK_URL = GOOGLE_SHEETS_WEBHOOK_URL;
window.GOOGLE_SHEETS_ID = GOOGLE_SHEETS_ID;
window.GOOGLE_SHEETS_URL = GOOGLE_SHEETS_URL;

const supabaseClient = window.supabase.createClient(
  SUPABASE_URL,
  SUPABASE_PUBLISHABLE_KEY,
  {
    auth: {
      autoRefreshToken: true,
      persistSession: true,
      detectSessionInUrl: true
    }
  }
);

window.supabaseClient = supabaseClient;
