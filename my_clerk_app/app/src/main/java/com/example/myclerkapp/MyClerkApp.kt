package com.example.myclerkapp

import android.app.Application
import com.clerk.api.Clerk

class MyClerkApp: Application() {
    override fun onCreate() {
      super.onCreate()
      Clerk.initialize(
          this,
          publishableKey = "pk_test_Y29tcGxldGUtc25ha2UtMjUuY2xlcmsuYWNjb3VudHMuZGV2JA"
      )
    }
}
