{extends file="./partials/new-theme/layout.tpl"}
{block 'content'}
<div id="teacherView">
  <h4 class="mb-3">
  	<span class="text-muted fw-light">
  		<a href="{base_url('/dashboard')}">Dasbor </a>/
  		<a href="{base_url('/teacher')}">Guru </a>/
  	</span> {{ teacher.fname }} {{ teacher.lname }}
  </h4>

  <div class="panel panel-default">
    <div class="panel-body">  	
      <fieldset>
        <div id="messages"></div>
      	<div class="row">
          <!-- Basic Layout -->
          <div class="col-xxl">
            <div class="card mb-4">
              <div class="card-header d-flex align-items-center justify-content-between">
                <h5 class="mb-0">Data Umum</h5>
                <small @click="editTeacher()" role="button" class="text-primary float-end"><i class='bx bx-edit'></i> Ubah Data</small>
              </div>
              <div class="card-body">
                <section>
                  <div class="row mb-3">
                    <label class="col-sm-2 col-form-label" for="basic-default-name">Nama Depan</label>
                    <div class="col-sm-10">
                      {{ teacher.fname }}
                    </div>
                  </div>
                  <div class="row mb-3">
                    <label class="col-sm-2 col-form-label" for="basic-default-name">Nama Belakang</label>
                     <div class="col-sm-10">
                      {{ teacher.lname }}
                    </div>
                  </div>
                  <div class="row mb-3">
                    <label class="col-sm-2 col-form-label" for="basic-default-company">Email</label>
                    <div class="col-sm-10">
                      {{ teacher.email }}
                    </div>
                  </div>
                  <div class="row mb-3">
                    <label class="col-sm-2 col-form-label" for="basic-default-email">Tanggal Lahir</label>
                    <div class="col-sm-10">
                      {{ teacher.dob }}
                    </div>
                  </div>
                  <div class="row mb-3">
                    <label class="col-sm-2 col-form-label" for="basic-default-phone">Alamat</label>
                    <div class="col-sm-10">
                      {{ teacher.address }}
                    </div>
                  </div>
                  <div class="row mb-3">
                    <label class="col-sm-2 col-form-label" for="basic-default-message">Kota</label>
                     <div class="col-sm-10">
                      {{ teacher.city }}
                    </div>
                  </div>
                  <div class="row mb-3">
                    <label class="col-sm-2 col-form-label" for="basic-default-message">Kewarganegaraan</label>
                     <div class="col-sm-10">
                      {{ teacher.country }}
                    </div>
                  </div>
                  <div class="row mb-3">
                    <label class="col-sm-2 col-form-label" for="basic-default-message">Kontak</label>
                     <div class="col-sm-10">
                      {{ teacher.contact }}
                    </div>
                  </div>
                  <div class="row mb-3">
                    <label class="col-sm-2 col-form-label" for="basic-default-message">NUPTK</label>
                     <div class="col-sm-10">
                      {{ teacher.nuptk }}
                    </div>
                  </div>
                </section>
              </div>
            </div>
          </div>
        </div>
      </fieldset>	
    </div>
  </div>
</div>

<script type="text/javascript" src="{base_url('assets/js/teacher-view.js')}"></script>
{/block}