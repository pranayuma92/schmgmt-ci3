<?php 

class Model_Student extends CI_Model 
{
	public function __construct()
	{
		parent::__construct();
	}

	/*
	*------------------------------------
	* inserts the student's information
	* into the database 
	*------------------------------------
	*/
	public function create($img_url)
	{
		if($img_url == '') {
			$img_url = 'assets/images/default/default_avatar.png';
		} 

		$insert_data = array(
			'register_date' => $this->input->post('registerDate'),
			'class_id' 		=> $this->input->post('className'),
			'section_id'	=> $this->input->post('sectionName'),
			'fname'			=> $this->input->post('fname'),
			'lname' 		=> $this->input->post('lname'),
			'image'			=> $img_url,
			'dob'			=> $this->input->post('dob'),
			'contact'		=> $this->input->post('contact'),
			'email'			=> $this->input->post('email'),
			'address'		=> $this->input->post('address'),
			'city'			=> $this->input->post('city'),
			'country'   	=> $this->input->post('country'),
			'nisn'   	=> $this->input->post('nisn'),
			'username'   	=> $this->input->post('nisn'),
			'password'   	=> md5('12345'),
			'gender'   	=> $this->input->post('gender')
		);

		$status = $this->db->insert('student', $insert_data);		
		return ($status == true ? true : false);
	}

	/*
	*-----------------------------------
	* fetches the student inform
	*-----------------------------------
	*/
	public function fetchStudentData($studentId = null)
	{
		if($studentId) {
			$sql = "SELECT * FROM student WHERE student_id = ?";
			$query = $this->db->query($sql, array($studentId));
			return $query->row_array();
		}		
	}

	/*
	*--------------------------------------------------
	*fetches the student information via class id 
	*--------------------------------------------------
	*/
	public function fetchStudentDataByClass($classId = null)
	{
		if($classId) {
			$this->db->select('*');
	    $this->db->from('student'); 
	    $this->db->join('class', 'student.class_id = class.class_id');
	    $this->db->join('section', 'student.section_id = section.section_id');
	    $this->db->where('class.class_id',$classId);
	    $this->db->order_by('fname', 'ASC');
	    $query = $this->db->get(); 
	    return $query->result_array();
		} // /if
	}

	/** 
	 * TODO
	 * SELECT `student`.`fname`, `student`.`lname`, `class`.`class_name`, `section`.`section_name` FROM `student` INNER JOIN `class` INNER JOIN `section` ON `student`.`class_id` = `class`.`class_id` AND `student`.`section_id`= `section`.`section_id` WHERE `class`.`class_id` = 1 AND `section`.`section_id` = 3 
	 */

	/*
	*--------------------------------------------------
	* fetches the student infro via class and section id
	*--------------------------------------------------
	*/
	public function fetchStudentByClassAndSection($classId = null, $sectionId = null)
	{
		if($classId && $sectionId) {
			$sql = "SELECT * FROM student WHERE class_id = ? AND section_id = ? ORDER BY fname ASC";
			$query = $this->db->query($sql, array($classId, $sectionId));
			return $query->result_array();
		} // /if
	}

	public function fetchStudentsByClassAndSection($classId = null, $sectionId = null)
	{
		if($classId && $sectionId) {
	    $this->db->select('*');
	    $this->db->from('student'); 
	    $this->db->join('class', 'student.class_id = class.class_id');
	    $this->db->join('section', 'student.section_id = section.section_id');
	    $this->db->where('class.class_id',$classId);    
	    $this->db->where('section.section_id',$sectionId); 
	    $this->db->order_by('fname', 'ASC');
	    $query = $this->db->get(); 
	    return $query->result_array();
		} // /if
	}

	/*
	*-----------------------------------
	* update the student's inform
	*-----------------------------------
	*/	
	public function updateInfo($studentId = null)
	{
		if($studentId) {
			$update_data = array(
				'register_date' => $this->input->post('registerDate'),
				'class_id' 		=> $this->input->post('className'),
				'section_id'	=> $this->input->post('sectionName'),
				'fname'			=> $this->input->post('fname'),
				'lname' 		=> $this->input->post('lname'),
				'dob'			=> $this->input->post('dob'),
				'contact'		=> $this->input->post('contact'),
				'email'			=> $this->input->post('email'),
				'address'		=> $this->input->post('address'),
				'city'			=> $this->input->post('city'),
				'country'   	=> $this->input->post('country'),
				'nisn'   	=> $this->input->post('nisn'),
				'username'   	=> $this->input->post('nisn'),
				'gender'   	=> $this->input->post('gender'),
				'image' => $this->input->post('image')
			);

			$this->db->where('student_id', $studentId);
			$query = $this->db->update('student', $update_data);
			
			return ($query === true ? true : false);
		}			
	}

	/*
	*-----------------------------------
	* update the student's photo
	*-----------------------------------
	*/
	public function updatePhoto($studentId = null, $imageUrl = null)
	{
		if($studentId && $imageUrl) {
			$update_data = array(
				'image' 	=> $imageUrl
			);

			$this->db->where('student_id', $studentId);
			$query = $this->db->update('student', $update_data);
			
			return ($query === true ? true : false);
		}			
	}

	/*
	*-----------------------------------
	* remove the student's info
	*-----------------------------------
	*/
	public function remove($studentId = null) 
	{
		if($studentId) {
			$this->db->where('student_id', $studentId);
			$result = $this->db->delete('student');
			return ($result === true ? true: false); 
		} // /if
	}

	/*
	*-----------------------------------
	* insert bulk student
	*-----------------------------------
	*/
	public function createBulk()
	{				
		for($x = 1; $x <= count($this->input->post('bulkstfname')); $x++) {						
			$insert_data = array(				
				'class_id' 		=> $this->input->post('bulkstclassName')[$x],
				'section_id'	=> $this->input->post('bulkstsectionName')[$x],
				'image'			=> 'assets/images/default/default_avatar.png',
				'fname'			=> $this->input->post('bulkstfname')[$x],
				'lname' 		=> $this->input->post('bulkstlname')[$x]			
			);

			$status = $this->db->insert('student', $insert_data);						
		} // /for

		return ($status == true ? true : false);	
	}

	/*
	*-------------------------------------------
	* count total student
	*-------------------------------------------
	*/
	public function countTotalStudent()
	{
		$sql = "SELECT * FROM student";
		$query = $this->db->query($sql);
		return $query->num_rows();
	}

	public function checkStudentBySection($sectionId) {
		$sql = 'SELECT * FROM student WHERE section_id = ?';
		$query = $this->db->query($sql, [$sectionId]);
		return $query->num_rows() > 0 ? true : false;
	}

	public function checkStudentByClass($classId) {
		$sql = 'SELECT * FROM student WHERE class_id = ?';
		$query = $this->db->query($sql, [$classId]);
		return $query->num_rows() > 0 ? true : false;
	}
}
