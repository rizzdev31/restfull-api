<?php

namespace App\Controllers\Api;

use App\Models\MahasiswaModel;
use CodeIgniter\RESTful\ResourceController;
use CodeIgniter\API\ResponseTrait;

class Mahasiswa extends ResourceController
{
    use ResponseTrait;

    protected $model;

    public function __construct()
    {
        $this->model = new MahasiswaModel();
    }

    // GET: /api/mahasiswa
    public function index()
    {
        $data = $this->model->findAll();
        
        return $this->respond([
            'status' => 'success',
            'message' => 'Data mahasiswa berhasil diambil',
            'data' => $data
        ], 200);
    }

    // GET: /api/mahasiswa/{id}
    public function show($id = null)
    {
        $data = $this->model->find($id);
        
        if (!$data) {
            return $this->failNotFound('Mahasiswa tidak ditemukan');
        }
        
        return $this->respond([
            'status' => 'success',
            'message' => 'Data mahasiswa ditemukan',
            'data' => $data
        ], 200);
    }

    // POST: /api/mahasiswa
    public function create()
    {
        $input = $this->request->getJSON(true);
        
        if (!$this->model->insert($input)) {
            return $this->fail([
                'status' => 'error',
                'message' => 'Gagal menambah data',
                'errors' => $this->model->errors()
            ], 400);
        }
        
        $data = $this->model->find($this->model->getInsertID());
        
        return $this->respondCreated([
            'status' => 'success',
            'message' => 'Data mahasiswa berhasil ditambahkan',
            'data' => $data
        ]);
    }

    // PUT: /api/mahasiswa/{id}
    public function update($id = null)
    {
        $input = $this->request->getJSON(true);
        
        $existing = $this->model->find($id);
        if (!$existing) {
            return $this->failNotFound('Mahasiswa tidak ditemukan');
        }
        
        if (!$this->model->update($id, $input)) {
            return $this->fail([
                'status' => 'error',
                'message' => 'Gagal mengupdate data',
                'errors' => $this->model->errors()
            ], 400);
        }
        
        $data = $this->model->find($id);
        
        return $this->respond([
            'status' => 'success',
            'message' => 'Data mahasiswa berhasil diupdate',
            'data' => $data
        ], 200);
    }

    // DELETE: /api/mahasiswa/{id}
    public function delete($id = null)
    {
        $existing = $this->model->find($id);
        if (!$existing) {
            return $this->failNotFound('Mahasiswa tidak ditemukan');
        }
        
        if (!$this->model->delete($id)) {
            return $this->fail([
                'status' => 'error',
                'message' => 'Gagal menghapus data'
            ], 400);
        }
        
        return $this->respondDeleted([
            'status' => 'success',
            'message' => 'Data mahasiswa berhasil dihapus'
        ]);
    }

    // --- TAMBAHAN PENTING UNTUK CORS ---
    // Method ini menangani pre-flight request dari browser
    public function options()
    {
        return $this->respond(200);
    }
}