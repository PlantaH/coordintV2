 <script>
 
	var xhr = new XMLHttpRequest();
	var url = "https://homoservices.apinaranja.com/security-ms/api/security/auth0/b2b/m2ms";
	
	xhr.open("POST", url, true);
	xhr.setRequestHeader("Access-Control-Allow-Origin","*");
	xhr.setRequestHeader("Content-Type", "application/json");
	xhr.setRequestHeader("Connection", "keep-alive");  
	xhr.setRequestHeader("Accept", "/*/");  
	
	xhr.onreadystatechange = function () {		
		 
		if (xhr.readyState === 4 && xhr.status === 200) {
			var json = JSON.parse(xhr.responseText);
			console.log(json)
			//console.log(json.acces_token);
		}
	};
	
	var data = JSON.stringify('{"client_id": "Wy6fNkXzwcIHhvN3sggdcpY6wuHL7DJ4","client_secret": "czNUMrgD2fE4wmIq_TubDN7-HZxVOZz8ndIZ-krNi9-yiK0vkiLmp3N-tgjXUQAp","audience": "https://naranja.com/b2binternalndelivery/api","grant_type": "client_credentials","cache": true}');
	xhr.send(data);

 </script>
 send
 
 <textarea>
 var xhr = new XMLHttpRequest();
	var url = "https://homoservices.apinaranja.com/security-ms/api/security/auth0/b2b/m2ms";
	
	xhr.open("POST", url, true);
	xhr.setRequestHeader("Access-Control-Allow-Origin","*");
	xhr.setRequestHeader("Content-Type", "application/json");
	xhr.setRequestHeader("Connection", "keep-alive");  
	xhr.setRequestHeader("Accept", "/*/");  
	
	xhr.onreadystatechange = function () {		
		 
		if (xhr.readyState === 4 && xhr.status === 200) {
			var json = JSON.parse(xhr.responseText);
			console.log(json)
			//console.log(json.acces_token);
		}
	};
	
	var data = JSON.stringify('{"client_id": "Wy6fNkXzwcIHhvN3sggdcpY6wuHL7DJ4","client_secret": "czNUMrgD2fE4wmIq_TubDN7-HZxVOZz8ndIZ-krNi9-yiK0vkiLmp3N-tgjXUQAp","audience": "https://naranja.com/b2binternalndelivery/api","grant_type": "client_credentials","cache": true}');
	xhr.send(data);
 </textarea>