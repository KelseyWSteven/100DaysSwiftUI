//
//  ProspectsView-ViewModel.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/7/26.
//

import Foundation
import UserNotifications
import CodeScanner
//import SwiftData


extension ProspectsView {
    enum LoadingState {
        case loading, success, failed
    }
    
    @Observable
    class ViewModel {
        enum FilterType: String {
            case everyone = "Everyone"
            case contacted = "Contacted"
            case uncontacted = "Uncontacted"
        }
        
        private let repository: ProspectRepositoryProtocol
        
        let filter: FilterType
        var prospects: [Prospect] = []
        var loadingState: LoadingState = .loading
        var errorMessage: String?
        var isShowingScanner = false
        var selectedProspects = Set<Prospect>()
        
        let contactedIcon = "person.crop.circle.fill.badge.checkmark"
        let uncontactedIcon = "person.crop.circle.badge.xmark"
        let simulatedData = "Paul Hudson\npaul@hackingwithswift.com"
        
        var title: String {
            return filter.rawValue
        }
        
        var showRowIcon: Bool {
            switch filter {
            case .everyone:
                return true
            default:
                return false
            }
        }
        
        init(repository: ProspectRepositoryProtocol, filter: FilterType) {
            self.repository = repository
            self.filter = filter
        }
        
        func loadProspects() {
            do {
                let allProspects = try repository.fetchAll()
                
                if filter != .everyone {
                    let showContactedOnly = filter == .contacted
                    prospects = allProspects.filter {
                        $0.isContacted == showContactedOnly
                    }
                    
                } else {
                    prospects = allProspects
                }
                
                loadingState = .success
                errorMessage = nil
            } catch {
                loadingState = .failed
                errorMessage = "Failed to load prospects"
            }
        }
        
        func add(prospect: Prospect) {
            do {
                try repository.add(prospect)
                loadProspects()
            } catch {
                errorMessage = "Failed to add prospect"
            }
        }
        
        func delete(prospect: Prospect) {
            do {
                try repository.delete(prospect)
                loadProspects()
            } catch {
                errorMessage = "Failed to delete prospect: \(prospect.name)"
            }
        }
        
        func deleteSelected() {
            for prospect in selectedProspects {
                delete(prospect: prospect)
            }
        }
        
        func update(_ prospect: Prospect) {
            if let index = prospects.firstIndex(of: prospect) {
                do {
                    try repository.update(prospects[index],
                                          name: prospect.name,
                                          email: prospect.emailAddress)
                    loadProspects()
                } catch {
                    errorMessage = "Failed to update contact"
                }
            }
        }
        
        func addNotification(for prospect: Prospect) {
            let center = UNUserNotificationCenter.current()
            
            let addRequest = {
                let content = UNMutableNotificationContent()
                content.title = "Contact: \(prospect.name)"
                content.subtitle = prospect.emailAddress
                content.sound = UNNotificationSound.default
                
                var dateComponents = DateComponents()
                dateComponents.hour = 9
                let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents,
                                                            repeats: false)
                // Swap to seconds interval for testing
                //            let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
                
                let request = UNNotificationRequest(identifier: UUID().uuidString,
                                                    content: content,
                                                    trigger: trigger)
                center.add(request)
            }
            
            center.getNotificationSettings { settings in
                if settings.authorizationStatus == .authorized {
                    addRequest()
                } else {
                    center.requestAuthorization(options: [.alert, .badge, .sound]) { success, error in
                        if success{
                            addRequest()
                        } else if let error {
                            print(error.localizedDescription)
                        }
                        
                    }
                }
            }
        }
            
        func handleScan(result: Result<ScanResult, ScanError>) {
            isShowingScanner = false
            
            switch result {
            case .success(let result):
                let details = result.string.components(separatedBy: "\n")
                guard details.count == 2 else { return }
                
                let person = Prospect(name: details[0],
                                      emailAddress: details[1],
                                      isContacted: false)
                add(prospect: person)
                
            case .failure(let error):
                print("Scanning failed: \(error.localizedDescription)")
            }
        }
    }
}
