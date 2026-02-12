//
//  PhotoDetailModel.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 22/12/24.
//

import Foundation

struct PhotoDetailModel: Codable {
    let photoGalleryDetails: [PhotoGalleryDetail]?
    let tags: [PhotoDetailTag]?
    let appIndex: PhotoDetailAppIndex?
    let headline, intro, publishedTime, state: DynamicObject?
    let photoID: DynamicObject?
    enum CodingKeys: String, CodingKey {
        case photoGalleryDetails, tags, appIndex, headline, intro, publishedTime, state
        case photoID = "photoId"
    }
}

struct PhotoDetailAppIndex: Codable {
    let seoTitle: DynamicObject?
    let webURL: DynamicObject?
}

struct PhotoGalleryDetail: Codable {
    let imageID: DynamicObject?
    let caption: DynamicObject?
    enum CodingKeys: String, CodingKey {
        case imageID = "imageId"
        case caption
    }
}

struct PhotoDetailTag: Codable {
    let itemName, itemType, itemID: DynamicObject?
    enum CodingKeys: String, CodingKey {
        case itemName, itemType
        case itemID = "itemId"
    }
}
