<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
		<meta name="description" content="Responsive Admin &amp; Dashboard Template based on Bootstrap 5">
		<meta name="author" content="AdminKit">
		<meta name="keywords" content="adminkit, bootstrap, bootstrap 5, admin, dashboard, template, responsive, css, sass, html, theme, front-end, ui kit, web">

		<meta name="base_url" content="{base_url()}">

		<link rel="preconnect" href="https://fonts.gstatic.com">
		<link rel="shortcut icon" href="img/icons/icon-48x48.png" />

		<link rel="canonical" href="https://demo-basic.adminkit.io/pages-sign-in.html" />

		<title>Sign In | AdminKit Demo</title>

		<link rel="stylesheet" href="{base_url('/assets/new-theme/css/core.css')}" class="template-customizer-core-css" />
		<link href="{base_url('/assets/new-theme/css/app.css')}" rel="stylesheet">
		<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
		<link rel="stylesheet" href="{base_url('/assets/new-theme/fonts/boxicons.css')}" />
		<!-- Vue datatable style-->
		<link rel="stylesheet" href="{base_url('/assets/libs/vue-easy-datatable/vue-easy-data-table.css')}">

		<!-- Vue -->
    <script src="{base_url('/assets/libs/vue/vue.global.js')}"></script>
    <script src="{base_url('/assets/libs/vue/vue3-sfc-loader.js')}"></script>
    <script src="{base_url('/assets/libs/axios/axios.min.js')}"></script>
    <!-- Vue datatable-->
    <script src="{base_url('/assets/libs/vue-easy-datatable/vue-easy-data-table.js')}"></script>
    <script src="{base_url('/assets/libs/vee-validate/vee-validate-4.js')}"></script>
    <script src="{base_url('/assets/libs/vee-validate/vee-validate-rules.min.js')}"></script>

    <script src="{base_url('/assets/new-theme/js/app.js')}"></script>
    <script src="{base_url('/assets/js/vue-app.js')}"></script>
	</head>

	<body>
		<main class="d-flex w-100">
			<div class="container d-flex flex-column">
				<div class="row vh-100">
					<div class="col-sm-10 col-md-8 col-lg-6 col-xl-5 mx-auto d-table h-100">
						<div class="d-table-cell align-middle">
							{block 'content'}{/block}
						</div>
					</div>
				</div>
			</div>
	</main>
	</body>
</html>