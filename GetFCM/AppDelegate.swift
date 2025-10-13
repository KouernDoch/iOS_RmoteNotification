
import UserNotifications
import UIKit
import FirebaseCore
import FirebaseAnalytics
import FirebaseMessaging


class AppDelegate : NSObject,UIApplicationDelegate,UNUserNotificationCenterDelegate,MessagingDelegate{
    
    
    // 1. Ask Permission for push notification and confige firebase
    func application(_ application: UIApplication, willFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert,.badge,.sound]){
            success, error in
            if success {
                DispatchQueue.main.async {
                    UIApplication.shared.registerForRemoteNotifications()
                }
            }
        }
        // Confige firebase
        FirebaseApp.configure()
        
        //
        Messaging.messaging().delegate = self
        
        return true
    }
    
    // 2. Handdle device token
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
            print("✅ FCM registration token: \(fcmToken ?? "None")")
            
        }
  
    // Show notification
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        completionHandler([.list,.badge,.sound])
    }
    
    // Pass APNs to message cloud
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Messaging.messaging().apnsToken = deviceToken
    }
    
    
    
}
