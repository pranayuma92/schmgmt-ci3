{extends file="./partials/new-theme/layout.tpl"}
{block 'content'}
<div id="dashboardPage">
	<h1 class="h3 mb-3">Halo, {{ userGreeting }} {$userdata.fname} {$userdata.lname}</h1>
	<div class="row">
		<div class="col-xl-12 col-xxl-12 d-flex">
			<div class="w-100">
				<div class="row">
					<div class="col-sm-6">
						<div class="card">
							<div class="card-body">
								<div class="row">
									<div class="col mt-0">
										<h5 class="card-title">Jumlah Siswa</h5>
									</div>

									<div class="col-auto">
										<div class="stat text-primary">
											<i class="align-middle" data-feather="truck"></i>
										</div>
									</div>
								</div>
								<h1 class="mt-1 mb-3">{$countTotalStudent}</h1>
								<div class="mb-0">
									<span class="text-danger"> <i class="mdi mdi-arrow-bottom-right"></i> -3.65% </span>
									<span class="text-muted">Since last week</span>
								</div>
							</div>
						</div>
						<div class="card">
							<div class="card-body">
								<div class="row">
									<div class="col mt-0">
										<h5 class="card-title">Jumlah Guru</h5>
									</div>

									<div class="col-auto">
										<div class="stat text-primary">
											<i class="align-middle" data-feather="users"></i>
										</div>
									</div>
								</div>
								<h1 class="mt-1 mb-3">{$countTotalTeacher}</h1>
								<div class="mb-0">
									<span class="text-success"> <i class="mdi mdi-arrow-bottom-right"></i> 5.25% </span>
									<span class="text-muted">Since last week</span>
								</div>
							</div>
						</div>
					</div>
					<div class="col-sm-6">
						<div class="card">
							<div class="card-body">
								<div class="row">
									<div class="col mt-0">
										<h5 class="card-title">Jumlah Kelas</h5>
									</div>

									<div class="col-auto">
										<div class="stat text-primary">
											<i class="align-middle" data-feather="dollar-sign"></i>
										</div>
									</div>
								</div>
								<h1 class="mt-1 mb-3">{$countTotalClasses}</h1>
								<div class="mb-0">
									<span class="text-success"> <i class="mdi mdi-arrow-bottom-right"></i> 6.65% </span>
									<span class="text-muted">Since last week</span>
								</div>
							</div>
						</div>
						<div class="card">
							<div class="card-body">
								<div class="row">
									<div class="col mt-0">
										<h5 class="card-title">Orders</h5>
									</div>

									<div class="col-auto">
										<div class="stat text-primary">
											<i class="align-middle" data-feather="shopping-cart"></i>
										</div>
									</div>
								</div>
								<h1 class="mt-1 mb-3">64</h1>
								<div class="mb-0">
									<span class="text-danger"> <i class="mdi mdi-arrow-bottom-right"></i> -2.25% </span>
									<span class="text-muted">Since last week</span>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>
<script type="text/javascript" src="{base_url('assets/js/dashboard.js')}"></script>
{/block}