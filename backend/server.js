const express = require('express');
const cors = require('cors');
const db = require('./db');

const app = express();

app.use(cors());
app.use(express.json());

app.get('/patients', (req, res) => {
    db.query('SELECT * FROM Patients', (err, result) => {
        if(err) throw err;
        res.send(result);
    });
});

app.post('/patients', (req, res) => {
    const {PatientName, Age, Gender, Phone} = req.body;

    db.query(
        'INSERT INTO Patients(PatientName, Age, Gender, Phone) VALUES(?,?,?,?)',
        [PatientName, Age, Gender, Phone],
        (err, result) => {
            if(err) throw err;
            res.send('Patient Added');
        }
    );
});

app.listen(5000, () => {
    console.log('Server running on port 5000');
});
