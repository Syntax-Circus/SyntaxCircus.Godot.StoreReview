package com.syntaxcircus.godot.storereview

import android.util.Log
import com.google.android.play.core.review.ReviewManagerFactory
import org.godotengine.godot.Godot
import org.godotengine.godot.plugin.GodotPlugin
import org.godotengine.godot.plugin.UsedByGodot

/**
 * Google Play In-App Review for Godot 4. Nothing happens at load. Play decides whether a dialog appears and never says
 * whether it did, so there is no result signal.
 */
class StoreReviewPlugin(godot: Godot) : GodotPlugin(godot) {
    override fun getPluginName(): String = "SyntaxCircusStoreReview"

    /** True when the request was handed to the UI thread. */
    @UsedByGodot
    fun request_review(): Boolean {
        val host = activity ?: return false
        host.runOnUiThread {
            try {
                val manager = ReviewManagerFactory.create(host)
                manager.requestReviewFlow().addOnCompleteListener { task ->
                    if (task.isSuccessful) {
                        manager.launchReviewFlow(host, task.result)
                    } else {
                        Log.w(TAG, "review flow unavailable", task.exception)
                    }
                }
            } catch (error: Exception) {
                Log.w(TAG, "review request failed", error)
            }
        }
        return true
    }

    private companion object {
        const val TAG = "SyntaxCircusStoreReview"
    }
}
