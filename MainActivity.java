package com.example.androidlogin;

import android.content.Intent;
import android.os.AsyncTask;
import android.os.Bundle;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;

import androidx.activity.EdgeToEdge;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.graphics.Insets;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;

public class MainActivity extends AppCompatActivity {

    EditText documento, clave;
    Button botonIniciar;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        EdgeToEdge.enable(this);
        setContentView(R.layout.activity_main);

        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.main), (v, insets) -> {
            Insets systemBars = insets.getInsets(WindowInsetsCompat.Type.systemBars());
            v.setPadding(systemBars.left, systemBars.top, systemBars.right, systemBars.bottom);
            return insets;
        });

        documento = findViewById(R.id.editTextDocumento);
        clave = findViewById(R.id.editTextClave);
        botonIniciar = findViewById(R.id.buttonInicio);

        botonIniciar.setOnClickListener(v -> {
            String documentoRecogido = documento.getText().toString();
            String claveRecogida = clave.getText().toString();

            // Validaciones básicas
            if (documentoRecogido.isEmpty()) {
                Toast.makeText(MainActivity.this, "Ingrese su documento", Toast.LENGTH_SHORT).show();
                return;
            }

            if (claveRecogida.isEmpty()) {
                Toast.makeText(MainActivity.this, "Ingrese su contraseña", Toast.LENGTH_SHORT).show();
                return;
            }

            new ConexionServidor().execute(documentoRecogido, claveRecogida);
        });
    }

    private class ConexionServidor extends AsyncTask<String, Void, String> {
        @Override
        protected String doInBackground(String... params) {
            String result = "";
            try {
                // URL ubicación del archivo PHP
                String urlServer = "http://10.0.2.2/login_android/login.php";

                String datos = URLEncoder.encode("documento", "UTF-8") + "=" + URLEncoder.encode(params[0], "UTF-8");
                datos += "&" + URLEncoder.encode("clave", "UTF-8") + "=" + URLEncoder.encode(params[1], "UTF-8");

                URL url = new URL(urlServer);
                HttpURLConnection conn = (HttpURLConnection) url.openConnection();
                conn.setRequestMethod("POST");
                conn.setDoInput(true);
                conn.setDoOutput(true);

                OutputStreamWriter writer = new OutputStreamWriter(conn.getOutputStream());
                writer.write(datos);
                writer.flush();

                BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream()));
                result = reader.readLine();

                writer.close();
                reader.close();

            } catch (Exception e) {
                result = "error: " + e.getMessage();
            }
            return result;
        }

        @Override
        protected void onPostExecute(String result) {
            if ("success".equals(result)) {
                Toast.makeText(MainActivity.this, "¡Bienvenido al sistema de Gestión de inventario!", Toast.LENGTH_SHORT).show();
                // Ir al menú principal
                Intent intent = new Intent(MainActivity.this, MenuActivity.class);
                startActivity(intent);
                finish(); // Cierra el login para que no se pueda volver con el botón atrás

            } else if (result.startsWith("error:")) {
                Toast.makeText(MainActivity.this, "Error de conexión", Toast.LENGTH_SHORT).show();

            } else {
                Toast.makeText(MainActivity.this, "Documento o contraseña incorrectos", Toast.LENGTH_SHORT).show();
            }
        }
    }
}