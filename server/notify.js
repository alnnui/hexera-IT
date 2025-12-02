import express from 'express';
import dotenv from 'dotenv';
import fetch from 'node-fetch';

dotenv.config();

const app = express();
const PORT = process.env.PORT || 4000;

// Enable CORS for all routes
app.use((req, res, next) => {
  res.header('Access-Control-Allow-Origin', '*');
  res.header('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS');
  res.header('Access-Control-Allow-Headers', 'Content-Type, Authorization');

  if (req.method === 'OPTIONS') {
    return res.sendStatus(200);
  }
  next();
});

app.use(express.json());

const escapeHtml = (str) => {
  if (str === undefined || str === null) return '';
  return String(str)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;');
};

app.post('/notify', async (req, res) => {
  const { type, data } = req.body;

  console.log(
    `[${new Date().toISOString()}] Received ${type} submission:`,
    data
  );

  if (!type || !data) {
    return res.status(400).json({ error: 'Missing type or data' });
  }

  const BOT = process.env.TELEGRAM_BOT_TOKEN;
  const CHAT = process.env.TELEGRAM_CHAT_ID;

  if (!BOT || !CHAT) {
    console.error('Missing TELEGRAM_BOT_TOKEN or TELEGRAM_CHAT_ID');
    return res.status(500).json({ error: 'Missing credentials' });
  }

  let text = '';
  try {
    switch (type) {
      case 'volunteer':
        text =
          `New volunteer application:\n` +
          `Full name: ${escapeHtml(data.full_name)}\n` +
          `Email: ${escapeHtml(data.email)}\n` +
          `Phone: ${escapeHtml(data.phone)}\n` +
          `City: ${escapeHtml(data.city)}\n` +
          `Motivation: ${escapeHtml(data.motivation)}\n` +
          `Availability: ${escapeHtml(data.availability)}\n` +
          `Skills: ${escapeHtml(data.skills)}`;
        break;
      case 'psychologist':
        text =
          `New psychologist application:\n` +
          `Full name: ${escapeHtml(data.full_name)}\n` +
          `Email: ${escapeHtml(data.email)}\n` +
          `Phone: ${escapeHtml(data.phone)}\n` +
          `City: ${escapeHtml(data.city)}\n` +
          `Specialization: ${escapeHtml(data.specialization)}\n` +
          `Experience years: ${escapeHtml(data.experience_years)}\n` +
          `License: ${escapeHtml(data.license_number)}\n` +
          `About: ${escapeHtml(data.about)}`;
        break;
      case 'partner':
        text =
          `New partner inquiry:\n` +
          `Company: ${escapeHtml(data.company_name)}\n` +
          `Contact: ${escapeHtml(data.contact_name)}\n` +
          `Email: ${escapeHtml(data.email)}\n` +
          `Phone: ${escapeHtml(data.phone)}\n` +
          `Type: ${escapeHtml(data.company_type)}\n` +
          `Message: ${escapeHtml(data.message)}`;
        break;
      case 'chapter':
        text =
          `New chapter application:\n` +
          `Full name: ${escapeHtml(data.full_name)}\n` +
          `Email: ${escapeHtml(data.email)}\n` +
          `Phone: ${escapeHtml(data.phone)}\n` +
          `City: ${escapeHtml(data.city)}\n` +
          `Institution: ${escapeHtml(data.institution)}\n` +
          `Team size: ${escapeHtml(data.team_size)}\n` +
          `Proposal: ${escapeHtml(data.proposal)}`;
        break;
      default:
        text =
          `New submission (${escapeHtml(type)}): \n` + JSON.stringify(data);
    }
  } catch (err) {
    text = `New submission (${escapeHtml(type)}): \n` + JSON.stringify(data);
  }

  try {
    const response = await fetch(
      `https://api.telegram.org/bot${BOT}/sendMessage`,
      {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          chat_id: CHAT,
          text,
          disable_notification: false,
        }),
      }
    );

    const json = await response.json();
    if (!response.ok) {
      console.warn('❌ Telegram API error', json);
      return res
        .status(502)
        .json({ error: 'Telegram API error', details: json });
    }

    console.log(
      `✅ Successfully sent ${type} notification to Telegram (chat_id: ${CHAT})`
    );
    res.status(200).json({ ok: true, message: 'Notification sent' });
  } catch (err) {
    console.error('❌ Failed to send Telegram message', err);
    res.status(502).json({ error: 'Failed to contact Telegram' });
  }
});

app.listen(PORT, () => {
  console.log(`Notification server running on http://localhost:${PORT}`);
  console.log(`POST /notify to send Telegram messages`);
});
