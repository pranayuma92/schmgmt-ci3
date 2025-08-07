<!DOCTYPE html>
<html
  lang="en"
  class="light-style layout-menu-fixed layout-compact"
  dir="ltr"
  data-theme="theme-default"
  data-assets-path="{base_url('/assets/themes/')}"
  data-template="vertical-menu-template-free">
  <head>
    <meta charset="utf-8" />
    <meta
      name="viewport"
      content="width=device-width, initial-scale=1.0, user-scalable=no, minimum-scale=1.0, maximum-scale=1.0" />

    <title>{$title}</title>

    <meta name="description" content="" />
    <meta name="base_url" content="{base_url()}">

    <!-- Favicon -->
    <link rel="icon" type="image/x-icon" href="{base_url('/assets/themes/img/favicon/favicon.ico')}" />

    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
   <!--  <link
      href="https://fonts.googleapis.com/css2?family=Public+Sans:ital,wght@0,300;0,400;0,500;0,600;0,700;1,300;1,400;1,500;1,600;1,700&display=swap"
      rel="stylesheet" /> -->

    <link rel="stylesheet" href="{base_url('/assets/themes/vendor/fonts/boxicons.css')}" />

    <!-- Core CSS -->
    <link rel="stylesheet" href="{base_url('/assets/themes/vendor/css/core.css')}" class="template-customizer-core-css" />
    <link rel="stylesheet" href="{base_url('/assets/themes/vendor/css/theme-default.css')}" class="template-customizer-theme-css" />
    <link rel="stylesheet" href="{base_url('/assets/themes/css/demo.css')}" />

    <!-- Vendors CSS -->
    <link rel="stylesheet" href="{base_url('/assets/themes/vendor/libs/perfect-scrollbar/perfect-scrollbar.css')}" />
    <link rel="stylesheet" href="{base_url('/assets/themes/vendor/libs/apex-charts/apex-charts.css')}" />
    <link rel="stylesheet" href="{base_url()}assets/vendors/datatables/jquery.dataTables.min.css">

    <link rel="stylesheet" href="{base_url('/assets/libs/vue-easy-datatable/vue-easy-data-table.css')}">

    <!-- Page CSS -->
    <script src="{base_url('/assets/themes/vendor/libs/jquery/jquery.js')}"></script>
    <!-- Helpers -->
    <script src="{base_url('/assets/themes/vendor/js/helpers.js')}"></script>
    <!--! Template customizer & Theme config files MUST be included after core stylesheets and helpers.js in the <head> section -->
    <!--? Config:  Mandatory theme config file contain global vars & default theme options, Set your preferred theme option in this file.  -->
    <script src="{base_url('/assets/themes/js/config.js')}"></script>

    <!-- Vue -->
    <script src="{base_url('/assets/libs/vue/vue.global.js')}"></script>
    <script src="{base_url('/assets/libs/vue/vue3-sfc-loader.js')}"></script>
    <script src="{base_url('/assets/libs/axios/axios.min.js')}"></script>
    <!-- Vue datatable-->
    <script src="{base_url('/assets/libs/vue-easy-datatable/vue-easy-data-table.js')}"></script>
    <script src="{base_url('/assets/libs/vee-validate/vee-validate-4.js')}"></script>
    <script src="{base_url('/assets/libs/vee-validate/vee-validate-rules.min.js')}"></script>

    <script src="{base_url('/assets/js/vue-app.js')}"></script>
  </head>

  <body>
    <!-- Layout wrapper -->
    <div class="layout-wrapper layout-content-navbar">
      <div class="layout-container">

        {include file='./side-menu.tpl'}
         <!-- Layout container -->
        <div class="layout-page">
          {include file='./navbar.tpl'}
          <div class="container-xxl flex-grow-1 container-p-y">
            {block 'content'}{/block}
          </div>
        </div>

        <!-- / Layout page -->
      </div>

      <!-- Overlay -->
      <div class="layout-overlay layout-menu-toggle"></div>
    </div>
    <!-- / Layout wrapper -->

    <!-- Core JS -->
    <!-- build:js assets/vendor/js/core.js -->

    <script src="{base_url('/assets/themes/vendor/libs/popper/popper.js')}"></script>
    <script src="{base_url('/assets/themes/vendor/js/bootstrap.js')}" async defer></script>
    <script src="{base_url('/assets/themes/vendor/libs/perfect-scrollbar/perfect-scrollbar.js')}"></script>
    <script src="{base_url('/assets/themes/vendor/js/menu.js')}"></script>

    <!-- Main JS -->
    <script src="{base_url('/assets/themes/js/main.js')}"></script>
  </body>
</html>