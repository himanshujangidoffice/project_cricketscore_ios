//
//  PhotosListModel.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 22/12/24.
//

import Foundation

// MARK: - PhotoListModel
struct PhotoListModel: Codable {
    let photoGalleryInfoList: [PhotoGalleryInfoList?]?
    let appIndex: PhotoListAppIndex?
}

// MARK: - AppIndex
struct PhotoListAppIndex: Codable {
    let seoTitle: DynamicObject?
    let webURL: DynamicObject?
}

// MARK: - PhotoGalleryInfoList
struct PhotoGalleryInfoList: Codable {
    let photoGalleryInfo: PhotoGalleryInfo?
    let ad: PhotoListAd?
}

// MARK: - Ad
struct PhotoListAd: Codable {
    let name, layout: DynamicObject?
    let position: DynamicObject?
}

// MARK: - PhotoGalleryInfo
struct PhotoGalleryInfo: Codable {
    let galleryID: DynamicObject?
    let headline: DynamicObject?
    let imageID: DynamicObject?
    let publishedTime: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case galleryID = "galleryId"
        case headline
        case imageID = "imageId"
        case publishedTime
    }
}
