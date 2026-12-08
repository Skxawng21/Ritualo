require('dotenv').config();
const express = require('express');
const cors = require('cors');
const mysql = require('mysql2/promise');

const app = express();
app.use(cors());
app.use(express.json());
app.use('/images',express.static('public/images'))

const pool = mysql.createPool({
    host:process.env.DB_HOST,
    user:process.env.DB_USER,
    password:process.env.DB_PASSWORD,
    datebase:process.env.DB_NAME
});

app.get('/api/mogilas',async(req,res)=>{
    try{
        const [rows] = await pool.query('SELECT ')
        res.json(rows);
    }catch(e){
        res.status(500).json({error:e.message})
    }
});
app.listen(process.env.PORT,() => console.log(`Server on http://localhost:${process.env.PORT}`))