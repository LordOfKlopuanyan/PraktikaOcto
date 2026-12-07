extends Node

@onready var form: TextEdit = %FORM
@onready var submit: Button = %SUBMIT

@onready var http_request: HTTPRequest = $"."


func send_to_worker(message_text: String):
	var url = "https://dsnereisfeedback.thesecretik.workers.dev/"
	var headers = ["Content-Type: application/json"]
	var query = JSON.stringify({"message": message_text})

	http_request.request(url, headers, HTTPClient.METHOD_POST, query)

func _on_http_request_request_completed(result, response_code, headers, body):
	print("Response Code: ", response_code) # 204 or 200 means success


func _on_submit_pressed() -> void:
	send_to_worker(form.text)
