const express = require('express');
const cors = require('cors');
const mysql = require('mysql2');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
require('dotenv').config();

const app = express();
app.use(cors());
app.use(express.json());

const JWT_SECRET = process.env.JWT_SECRET || 'secret_key_menage_kgd';

// Connexion à la base de données MySQL
const db = mysql.createPool({
    host: 'localhost',
    user: 'root', // Modifie selon tes identifiants MySQL
    password: '', // Ton mot de passe MySQL
    database: 'menage_kgd_db'
});

// ROUTE 1 : Inscription utilisateur
app.post('/api/auth/register', async (req, res) => {
    const { nom, prenom, email, mot_de_passe, role } = req.body;
    try {
        const hashedPassword = await bcrypt.hash(mot_de_passe, 10);
        const query = 'INSERT INTO utilisateurs (nom, prenom, email, mot_de_passe, role) VALUES (?, ?, ?, ?, ?)';
        
        db.query(query, [nom, prenom, email, hashedPassword, role || 'CLIENT'], (err, result) => {
            if (err) return res.status(400).json({ error: 'Email déjà utilisé ou données invalides' });
            res.status(201).json({ message: 'Utilisateur créé avec succès' });
        });
    } catch (error) {
        res.status(500).json({ error: 'Erreur serveur' });
    }
});

// ROUTE 2 : Connexion utilisateur (Génération JWT)
app.post('/api/auth/login', (req, res) => {
    const { email, mot_de_passe } = req.body;
    const query = 'SELECT * FROM utilisateurs WHERE email = ?';

    db.query(query, [email], async (err, results) => {
        if (err || results.length === 0) return res.status(401).json({ error: 'Identifiants incorrects' });

        const user = results[0];
        const isMatch = await bcrypt.compare(mot_de_passe, user.mot_de_passe);

        if (!isMatch) return res.status(401).json({ error: 'Identifiants incorrects' });

        const token = jwt.sign({ id: user.id, role: user.role }, JWT_SECRET, { expiresIn: '24h' });
        res.json({ token, role: user.role, nom: user.nom, prenom: user.prenom });
    });
});

// ROUTE 3 : Créer une demande de ménage
app.post('/api/demandes', (req, res) => {
    const { utilisateur_id, superficie, type_menage, montant_total, date_intervention } = req.body;
    const query = 'INSERT INTO demandes (utilisateur_id, superficie, type_menage, montant_total, date_intervention) VALUES (?, ?, ?, ?, ?)';

    db.query(query, [utilisateur_id, superficie, type_menage, montant_total, date_intervention], (err, result) => {
        if (err) return res.status(500).json({ error: 'Erreur lors de l’enregistrement' });
        res.status(201).json({ message: 'Demande enregistrée', id: result.insertId });
    });
});

// ROUTE 4 : Récupérer toutes les demandes (Espace Direction)
app.get('/api/demandes', (req, res) => {
    const query = `
        SELECT d.*, u.nom, u.prenom, u.email 
        FROM demandes d 
        JOIN utilisateurs u ON d.utilisateur_id = u.id 
        ORDER BY d.created_at DESC`;

    db.query(query, (err, results) => {
        if (err) return res.status(500).json({ error: 'Erreur de récupération' });
        res.json(results);
    });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
    console.log(`Serveur Node.js démarré sur http://localhost:${PORT}`);
});