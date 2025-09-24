package com.example.i_declare

import android.app.Service
import android.app.WallpaperManager
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.graphics.BitmapFactory
import android.os.Build
import android.os.IBinder
import java.io.File
import java.util.*

class WallpaperChangeService : Service() {

    private lateinit var wallpaperChangeReceiver: BroadcastReceiver
    private var directoryPath: String? = null // Directory path for wallpaper images

    override fun onCreate() {
        super.onCreate()
        setUpWallpaperChangeReceiver()
    }

    private fun setUpWallpaperChangeReceiver() {
        wallpaperChangeReceiver = object : BroadcastReceiver() {
            override fun onReceive(context: Context, intent: Intent) {
                if (Intent.ACTION_USER_PRESENT == intent.action || Intent.ACTION_SCREEN_OFF == intent.action) {
                    shuffleWallpaper(directoryPath)
                }
            }
        }

        val filter = IntentFilter().apply {
            addAction(Intent.ACTION_USER_PRESENT)  // When the screen is unlocked
            addAction(Intent.ACTION_SCREEN_OFF)    // When the screen goes off
        }
        registerReceiver(wallpaperChangeReceiver, filter)
    }

    private fun shuffleWallpaper(directoryPath: String?) {
        // Use the passed directory path or default to /storage/emulated/0/iDeclare
            val directory =
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                File("/storage/emulated/0/iDeclare/$directoryPath")
            } else {
                File("/storage/emulated/0/Pictures") // For Android 10 and below
            }

        val files = directory.listFiles()
        if (!directory.exists() || files == null || files.isEmpty()) {
            return
        }

        val wallpaperFile = files[Random().nextInt(files.size)]
        val wallpaperManager = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.ECLAIR) {
            WallpaperManager.getInstance(this)
        } else {
            TODO("VERSION.SDK_INT < ECLAIR")
        }
        try {
            val bitmap = BitmapFactory.decodeFile(wallpaperFile.absolutePath)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                wallpaperManager.setBitmap(bitmap, null, true, WallpaperManager.FLAG_LOCK) // Only set lock screen wallpaper
            } else {
                wallpaperManager.setBitmap(bitmap) // Set wallpaper for older versions
            }
        } catch (e: Exception) {
            e.printStackTrace()
        }
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        directoryPath = intent?.getStringExtra("directoryPath") // Receive the directory path
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.ECLAIR) {
            START_STICKY
        } else {
            TODO("VERSION.SDK_INT < ECLAIR")
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        unregisterReceiver(wallpaperChangeReceiver)
    }

    override fun onBind(intent: Intent?): IBinder? {
        return null // We don’t need to bind this service to anything
    }
}
