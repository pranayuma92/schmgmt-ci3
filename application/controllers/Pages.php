<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Pages extends MY_Controller {
  public function __construct() {
    parent::__construct();
    $this->load->model('model_student');
    $this->load->model('model_teacher');
    $this->load->model('model_classes');
    $this->load->model('model_marksheet');
    $this->load->model('model_accounting');
  }

  public function view($page = 'login') {
    if (!file_exists(APPPATH.'views/'.$page.'.tpl')) {
      // Whoops, we don't have a page for that!
      show_404();
    }

    $data['title'] = ucfirst($page) . ' | Schoolsys';
    $template = $page . '.tpl';

    switch ($page) {
      case 'dashboard':
        $data['countTotalStudent'] = $this->model_student->countTotalStudent();
        $data['countTotalTeacher'] = $this->model_teacher->countTotalTeacher();
        $data['countTotalClasses'] = $this->model_classes->countTotalClass();
        $data['countTotalMarksheet'] = $this->model_marksheet->countTotalMarksheet();

        $data['totalIncome'] = $this->model_accounting->totalIncome();
        $data['totalExpenses'] = $this->model_accounting->totalExpenses();
        $data['totalBudget'] = $this->model_accounting->totalBudget();
        break;
      case 'teacher':
        $state = $this->input->get('state', TRUE);
        $id = $this->input->get('id', TRUE);

        if ($state === 'create') {
            $template = 'teacher_create.tpl';
        } else if($state === 'view' && isset($id)) {
            $template = 'teacher_view.tpl';
        } else if($state === 'edit' && isset($id)) {
            $template = 'teacher_create.tpl';
        }
        break;
      case 'student':
        $state = $this->input->get('state', TRUE);
        $id = $this->input->get('id', TRUE);

        if ($state === 'create') {
            $template = 'templates/students/student_create.tpl';
        } else if($state === 'view' && isset($id)) {
            $template = 'teacher_view.tpl';
        } else if($state === 'edit' && isset($id)) {
            $template = 'templates/students/student_create.tpl';
        }
        break;
      default:
        // default page
        break;
    }

    $this->render_page($page, $data, $template);
  }

  protected function render_page($page, $data, $template) {
    $isLoggedIn = ($page === 'login') ? true : false;
    $this->checkLoginStatus($isLoggedIn);

    $session_data = $this->session->userdata('data');
    $this->smarty->assign($data);
    $this->smarty->assign('userdata', $session_data);
    $this->smarty->display($template);
  }

  protected function checkLoginStatus($isLoggedIn) {
    if ($isLoggedIn) {
      $this->isLoggedIn();
    } else {
      $this->isNotLoggedIn();
    }
  }
}
