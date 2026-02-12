//
//  HomeFeaturedDataList_Custom.swift
//  CricbuzzPlus
//
//  Created by Admin on 20/07/24.
//

import Foundation

enum HomeFeaturedCellType {
    case Title
    case Matches
    case TopStories
}

struct HomeFeaturedDataListCustom {
    var cellType: HomeFeaturedCellType?
    var titleValue: String?
    var featuredMatchesList: [MatchElement] = []
    var featuredHomepage: FeaturedHomepage?
}


