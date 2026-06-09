<?php if ( ! defined('BASEPATH')) exit('No direct script access allowed');

class MY_PHPMailer {

    private $CI;

    /*public function __construct() {
        $this->CI =& get_instance(); // get CI instance
        require_once(APPPATH . 'libraries/Phpmailer/class.phpmailer.php');
    }
*/
    public function __construct() {
    $this->CI =& get_instance();
    require_once(APPPATH . 'libraries/PHPMailer/src/Exception.php');
    require_once(APPPATH . 'libraries/PHPMailer/src/PHPMailer.php');
    require_once(APPPATH . 'libraries/PHPMailer/src/SMTP.php');
}

    public function sendmail2($to, $subject, $message, $reply = null, $nameReply = null) {

       $mail = new PHPMailer\PHPMailer\PHPMailer();
        $mail->IsSMTP();
        $mail->SMTPDebug  = 0;
        $mail->CharSet    = 'UTF-8';
        $mail->SMTPAuth   = true;
        $mail->SMTPSecure = "tls";
        $mail->Host       = "smtp.office365.com";
        $mail->Port       = 587;
        $mail->Username   = "webadmin@jamaicajudiciary.gov.jm";
        $mail->Password   = 's~nK(*k7w3W0';

        if ($reply != null && $nameReply != null) {
            $mail->AddReplyTo($reply, $nameReply);
        }

        $mail->SetFrom('webadmin@jamaicajudiciary.gov.jm', 'System Administrator');
        $mail->Subject = $subject;
        $mail->IsHTML(true);
        $mail->Body    = $message;
        $mail->AddAddress($to);

        if (isset($_FILES['file']) && $_FILES['file']['error'] == UPLOAD_ERR_OK) {
            $mail->AddAttachment($_FILES['file']['tmp_name'], $_FILES['file']['name']);
        }

        if (!$mail->Send()) {
            log_message('error', 'PHPMailer Error: ' . $mail->ErrorInfo);
            return false;
        }

        return true;
    }
}