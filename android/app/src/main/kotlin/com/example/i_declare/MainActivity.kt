package com.example.i_declare

import android.content.Intent
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channel = "com.example.wallpapershuffler/wallpaper"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channel).setMethodCallHandler { call, result ->
            if (call.method == "shuffleWallpaper") {
                val directoryPath = call.argument<String>("directoryPath") // Get the directory path from Flutter
                shuffleWallpaper(directoryPath) // Pass the path to the wallpaper shuffling function
            } else {
                result.notImplemented()
            }
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {  // Corrected: Pass savedInstanceState to super
        super.onCreate(savedInstanceState)
        // Start the service when the app starts
        val intent = Intent(this, WallpaperChangeService::class.java)
        startService(intent)
    }

    private fun shuffleWallpaper(directoryPath: String?) {
        // Optional manual shuffle from within the app
        val intent = Intent(this, WallpaperChangeService::class.java)
        intent.putExtra("directoryPath", directoryPath) // Pass the directory path to the service
        startService(intent)
    }

    override fun onDestroy() {
        super.onDestroy()
        // Stop the service if you want to stop it when the app is closed
        val intent = Intent(this, WallpaperChangeService::class.java)
        stopService(intent)
    }
}
