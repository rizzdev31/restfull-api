<?php

namespace App\Models;

use CodeIgniter\Model;

class MahasiswaModel extends Model
{
    protected $table = 'mahasiswa';
    protected $primaryKey = 'id';
    protected $allowedFields = ['nim', 'nama', 'jurusan', 'email'];
    protected $useTimestamps = true;
    protected $createdField = 'created_at';
    protected $updatedField = 'updated_at';

    protected $validationRules = [
        'nim' => 'required|min_length[5]|max_length[20]|is_unique[mahasiswa.nim,id,{id}]',
        'nama' => 'required|min_length[3]|max_length[100]',
        'jurusan' => 'required|min_length[3]|max_length[50]',
        'email' => 'required|valid_email|max_length[100]'
    ];

    protected $validationMessages = [
        'nim' => [
            'required' => 'NIM harus diisi',
            'is_unique' => 'NIM sudah terdaftar'
        ],
        'nama' => [
            'required' => 'Nama harus diisi'
        ],
        'email' => [
            'required' => 'Email harus diisi',
            'valid_email' => 'Format email tidak valid'
        ]
    ];
}