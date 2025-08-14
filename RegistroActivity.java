package com.example.androidlogin;

import android.content.Intent;
import android.os.AsyncTask;
import android.os.Bundle;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Spinner;
import android.widget.ArrayAdapter;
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
public class RegistroActivity extends AppCompatActivity {
    EditText nombre, apellido, documento, clave,  correo;
    Spinner spinnerRol;
    Button botonRegistrar, botonVolver;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        EdgeToEdge.enable(this);
        setContentView(R.layout.activity_registro);

        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.main), (v, insets) -> {
            Insets systemBars = insets.getInsets(WindowInsetsCompat.Type.systemBars());
            v.setPadding(systemBars.left, systemBars.top, systemBars.right, systemBars.bottom);
            return insets;
        });

        // Inicializar elementos
        nombre = findViewById(R.id.editTextNombre);
        apellido = findViewById(R.id.editTextApellido);
        documento = findViewById(R.id.editTxtDocumento);
        clave = findViewById(R.id.editTxtClave);
        correo = findViewById(R.id.editTextCorreo);
        spinnerRol = findViewById(R.id.spinnerRol);
        botonRegistrar = findViewById(R.id.buttonRegistrar);
        botonVolver = findViewById(R.id.buttonVolver);

        // Configurar Spinner de roles
        String[] roles = {"Admin", "Operario"};
        ArrayAdapter<String> adapter = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item, roles);
        adapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        spinnerRol.setAdapter(adapter);

        // Configurar botón registrar
        botonRegistrar.setOnClickListener(v -> {
            if (validarCampos()) {
                String nombreTexto = nombre.getText().toString().trim();
                String apellidoTexto = apellido.getText().toString().trim();
                String documentoTexto = documento.getText().toString().trim();
                String claveTexto = clave.getText().toString().trim();
                String correoTexto = correo.getText().toString().trim();
                String rolTexto = spinnerRol.getSelectedItem().toString();

                new RegistroServidor().execute(nombreTexto, apellidoTexto, documentoTexto, claveTexto, correoTexto, rolTexto);
            }
        });

        // Configurar botón volver
        botonVolver.setOnClickListener(v -> {
            finish(); // Cierra esta actividad y vuelve al login
        });
    }

    private boolean validarCampos() {
        String nombreTexto = nombre.getText().toString().trim();
        String apellidoTexto = apellido.getText().toString().trim();
        String documentoTexto = documento.getText().toString().trim();
        String claveTexto = clave.getText().toString().trim();
        String correoTexto = correo.getText().toString().trim();

        // Validar campos vacíos
        if (nombreTexto.isEmpty()) {
            Toast.makeText(this, "Ingrese su nombre", Toast.LENGTH_SHORT).show();
            nombre.requestFocus();
            return false;
        }

        if (apellidoTexto.isEmpty()) {
            Toast.makeText(this, "Ingrese su apellido", Toast.LENGTH_SHORT).show();
            apellido.requestFocus();
            return false;
        }

        if (documentoTexto.isEmpty()) {
            Toast.makeText(this, "Ingrese su documento", Toast.LENGTH_SHORT).show();
            documento.requestFocus();
            return false;
        }

        if (claveTexto.isEmpty()) {
            Toast.makeText(this, "Ingrese su contraseña", Toast.LENGTH_SHORT).show();
            clave.requestFocus();
            return false;
        }


        if (correoTexto.isEmpty()) {
            Toast.makeText(this, "Ingrese su correo electrónico", Toast.LENGTH_SHORT).show();
            correo.requestFocus();
            return false;
        }


        // Validar formato básico de email
        if (!correoTexto.contains("@") || !correoTexto.contains(".")) {
            Toast.makeText(this, "Ingrese un correo electrónico válido", Toast.LENGTH_SHORT).show();
            correo.requestFocus();
            return false;
        }

        return true;
    }

    private class RegistroServidor extends AsyncTask<String, Void, String> {
        @Override
        protected String doInBackground(String... params) {
            String result = "";
            try {
                // URL ubicación del archivo PHP de registro
                String urlServer = "http://10.0.2.2/login_android/registro.php";

                String datos = URLEncoder.encode("nombre", "UTF-8") + "=" + URLEncoder.encode(params[0], "UTF-8");
                datos += "&" + URLEncoder.encode("apellido", "UTF-8") + "=" + URLEncoder.encode(params[1], "UTF-8");
                datos += "&" + URLEncoder.encode("documento", "UTF-8") + "=" + URLEncoder.encode(params[2], "UTF-8");
                datos += "&" + URLEncoder.encode("clave", "UTF-8") + "=" + URLEncoder.encode(params[3], "UTF-8");
                datos += "&" + URLEncoder.encode("correo", "UTF-8") + "=" + URLEncoder.encode(params[4], "UTF-8");
                datos += "&" + URLEncoder.encode("rol", "UTF-8") + "=" + URLEncoder.encode(params[5], "UTF-8");

                URL url = new URL(urlServer);
                HttpURLConnection conn = (HttpURLConnection) url.openConnection();
                conn.setRequestMethod("POST");
                conn.setDoInput(true);
                conn.setDoOutput(true);

                OutputStreamWriter writer = new OutputStreamWriter(conn.getOutputStream());
                writer.write(datos);
                writer.flush();

                BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream()));
                String line;
                StringBuilder response = new StringBuilder();
                while ((line = reader.readLine()) != null) {
                    response.append(line);
                }
                result = response.toString();

                writer.close();
                reader.close();

            } catch (Exception e) {
                result = "error: " + e.getMessage();
            }
            return result;
        }

        @Override
        protected void onPostExecute(String result) {
            if (result.contains("Registro exitoso")) {
                Toast.makeText(RegistroActivity.this, "¡Registro exitoso! Ahora puede iniciar sesión", Toast.LENGTH_LONG).show();
                // Limpiar campos
                limpiarCampos();
                //volver al login automáticamente
                finish();
            } else if (result.startsWith("error:")) {
                Toast.makeText(RegistroActivity.this, "Error de conexión", Toast.LENGTH_SHORT).show();
            } else {
                Toast.makeText(RegistroActivity.this, "Error en el registro: " + result, Toast.LENGTH_LONG).show();
            }
        }
    }

    private void limpiarCampos() {
        nombre.setText("");
        apellido.setText("");
        documento.setText("");
        clave.setText("");
        correo.setText("");
        spinnerRol.setSelection(0);
    }
}

