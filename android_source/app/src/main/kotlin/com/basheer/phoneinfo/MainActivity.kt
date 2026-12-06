package com.basheer.phoneinfo

import android.content.ActivityNotFoundException
import android.content.ComponentName
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channelName = "em_network/native"
    private val whatsappUrl = "https://wa.me/967775771551"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "openRadioInfo" -> openRadioInfo(result)
                    "openWhatsApp" -> openWhatsApp(result)
                    else -> result.notImplemented()
                }
            }
    }

    private fun openRadioInfo(result: MethodChannel.Result) {
        val targets = listOf(
            ComponentName("com.android.phone", "com.android.phone.settings.RadioInfo"),
            ComponentName("com.android.settings", "com.android.settings.RadioInfo")
        )
        for (target in targets) {
            try {
                startActivity(Intent().setComponent(target))
                result.success(true)
                return
            } catch (_: ActivityNotFoundException) {
                // Try the alternate system component used by some Android builds.
            } catch (_: SecurityException) {
                // The system component exists but is not exported to third-party apps.
            } catch (_: RuntimeException) {
                // Continue to the alternate known component.
            }
        }
        result.error(
            "RADIO_INFO_UNAVAILABLE",
            "واجهة معلومات الراديو غير متاحة أو أن النظام يمنع التطبيقات الخارجية من فتحها على هذا الجهاز.",
            null
        )
    }

    private fun openWhatsApp(result: MethodChannel.Result) {
        try {
            val intent = Intent(Intent.ACTION_VIEW, Uri.parse(whatsappUrl))
            startActivity(intent)
            result.success(true)
        } catch (_: ActivityNotFoundException) {
            result.error("NO_BROWSER", "لم يتم العثور على تطبيق يمكنه فتح رابط WhatsApp.", null)
        } catch (e: Exception) {
            result.error("OPEN_LINK_FAILED", e.localizedMessage ?: "تعذر فتح رابط التواصل.", null)
        }
    }
}
