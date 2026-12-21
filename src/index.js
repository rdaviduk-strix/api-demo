const express = require('express');
const app = express();
app.get('/', (_req, res) => res.json({ status: 'ok' }));
app.listen(3000, () => console.log('api-demo escuchando en :3000'));
