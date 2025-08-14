package com.example.androidlogin;

import android.content.Intent;
import android.os.Bundle;
import android.widget.Button;
import android.widget.Toast;

import androidx.activity.EdgeToEdge;
import androidx.appcompat.app.AppCompatActivity;
import androidx.cardview.widget.CardView;
import androidx.core.graphics.Insets;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;

public class MenuActivity extends AppCompatActivity {

    CardView cardUsuarios, cardClientes, cardProveedores, cardProductos;
    CardView cardOrdenes, cardVentas, cardReportes, cardRegistro;
    Button btnSalir;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        EdgeToEdge.enable(this);
        setContentView(R.layout.activity_menu);

        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.main), (v, insets) -> {
            Insets systemBars = insets.getInsets(WindowInsetsCompat.Type.systemBars());
            v.setPadding(systemBars.left, systemBars.top, systemBars.right, systemBars.bottom);
            return insets;
        });

        initViews();
        initClickListeners();
    }

    private void initViews() {
        cardUsuarios = findViewById(R.id.cardUsuarios);
        cardClientes = findViewById(R.id.cardClientes);
        cardProveedores = findViewById(R.id.cardProveedores);
        cardProductos = findViewById(R.id.cardProductos);
        cardOrdenes = findViewById(R.id.cardOrdenes);
        cardVentas = findViewById(R.id.cardVentas);
        cardReportes = findViewById(R.id.cardReportes);
        cardRegistro = findViewById(R.id.cardRegistro);
        btnSalir = findViewById(R.id.btnSalir);
    }

    private void initClickListeners() {
        cardUsuarios.setOnClickListener(v -> {
            Toast.makeText(this, "Módulo Usuarios", Toast.LENGTH_SHORT).show();

        });

        cardClientes.setOnClickListener(v -> {
            Toast.makeText(this, "Módulo Clientes", Toast.LENGTH_SHORT).show();

        });

        cardProveedores.setOnClickListener(v -> {
            Toast.makeText(this, "Módulo Proveedores", Toast.LENGTH_SHORT).show();

        });

        cardProductos.setOnClickListener(v -> {
            Toast.makeText(this, "Módulo Productos", Toast.LENGTH_SHORT).show();

        });

        cardOrdenes.setOnClickListener(v -> {
            Toast.makeText(this, "Módulo Órdenes", Toast.LENGTH_SHORT).show();

        });

        cardVentas.setOnClickListener(v -> {
            Toast.makeText(this, "Módulo Ventas", Toast.LENGTH_SHORT).show();

        });

        cardReportes.setOnClickListener(v -> {
            Toast.makeText(this, "Módulo Informes", Toast.LENGTH_SHORT).show();

        });

        cardRegistro.setOnClickListener(v -> {
            Intent intent = new Intent(MenuActivity.this, RegistroActivity.class);
            startActivity(intent);

        });

        btnSalir.setOnClickListener(v -> {
            // Volver al login
            Intent intent = new Intent(MenuActivity.this, MainActivity.class);
            intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
            startActivity(intent);
            finish();
        });
    }

    @Override
    public void onBackPressed() {
        // Deshabilitar el botón de retroceso para evitar volver al login accidentalmente

         super.onBackPressed();
    }
}
