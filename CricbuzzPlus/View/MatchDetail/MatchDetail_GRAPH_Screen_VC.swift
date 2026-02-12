//
//  MatchDetail_GRAPH_Screen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import UIKit
import Charts

enum GraphType {
    case warmGraph
    case manhattanGraph
    case oddsGraph
}

class MatchDetail_GRAPH_Screen_VC: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {
    var matchType: MatchDetailType = .Live
    
    @IBOutlet weak var viewWarmGraph: UIView!
    @IBOutlet weak var lblWarmGraph: UILabel!
    @IBOutlet weak var viewGraphWarm_Card: UIView!
    @IBOutlet weak var viewGraphWarm_MainCard: UIView!
    
    @IBOutlet weak var viewManthattamGraph: UIView!
    @IBOutlet weak var lblManhattanGraph: UILabel!
    @IBOutlet weak var viewGraphManhattan_Card: UIView!
    @IBOutlet weak var viewGraphManhattan_MainCard: UIView!
    
    @IBOutlet weak var viewOddsGraph: UIView!
    @IBOutlet weak var lblOddsGraph: UILabel!
    @IBOutlet weak var viewGraphOdds_Card: UIView!
    @IBOutlet weak var viewGraphOdds_MainCard: UIView!
    
    @IBOutlet weak var lblOvr: UILabel!
    @IBOutlet weak var collectionWarmGraph: UICollectionView!
    
    var matchId = ""
    var cricbuzzMatchId = ""
    var parentVC: MatchDetailScreen_VC?
    
    var oddScreenModel : MatchOddScreen_Model?
    var oddScreenData_inning1: [OddScreenData] = []
    var oddScreenData_inning2: [OddScreenData] = []
    
    //MARK: Warm Graph
    let lineChartView = LineChartView()
    var xLabels:[String] = ["0","3","6","9","12","15","18"]
    var values1: [Double] = []
    var values2: [Double] = []
    
    //MARK: Odds Graph
    let lineChartView_odds = LineChartView()
    var values1_Odds: [Double] = []
    var valuesFinal_odds: [OddsGraphData] = []
    
    
    var graphType: GraphType = .warmGraph
    
    override func viewDidLoad() {
        super.viewDidLoad()
        viewWarmGraph.layer.cornerRadius = 6
        viewManthattamGraph.layer.cornerRadius = 6
        viewOddsGraph.layer.cornerRadius = 6
        
        collectionWarmGraph.delegate = self
        collectionWarmGraph.dataSource = self
        collectionWarmGraph.register(UINib(nibName: "WarmGraphCEll_CVC", bundle: nil), forCellWithReuseIdentifier: "WarmGraphCEll_CVC")
        
        DispatchQueue.main.asyncAfter(deadline: .now()+1, execute: {
            self.setupChart_Warm()
            self.setupChart_odds()
        })
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 5, execute: {
            self.matchOddListAPI()
        })
        
        
        viewWarmGraph.layer.cornerRadius = 6
        viewManthattamGraph.layer.cornerRadius = 6
        viewOddsGraph.layer.cornerRadius = 6
        updateColor()
    }
    
    @IBAction func actionWarmGraph(_ sender: UIButton) {
        graphType = .warmGraph
        updateColor()
    }
    
    @IBAction func actionManthattamGraph(_ sender: UIButton) {
        graphType = .manhattanGraph
        updateColor()
    }
    
    @IBAction func actionOddsGraph(_ sender: UIButton) {
        graphType = .oddsGraph
        updateColor()
    }
    
    func updateColor() {
        switch graphType {
        case .warmGraph:
            viewWarmGraph.backgroundColor = UIColor(named: "primaryColor_4EAB86")
            viewManthattamGraph.backgroundColor = UIColor(named: "8E8E8E")
            viewOddsGraph.backgroundColor = UIColor(named: "8E8E8E")
            
            viewGraphWarm_Card.isHidden = false
            viewGraphWarm_MainCard.isHidden = false
            
            viewGraphManhattan_Card.isHidden = true
            viewGraphManhattan_MainCard.isHidden = true
            
            viewGraphOdds_Card.isHidden = true
            viewGraphOdds_MainCard.isHidden = true
            
        case .manhattanGraph:
            viewWarmGraph.backgroundColor = UIColor(named: "8E8E8E")
            viewManthattamGraph.backgroundColor = UIColor(named: "primaryColor_4EAB86")
            viewOddsGraph.backgroundColor = UIColor(named: "8E8E8E")
            
            viewGraphWarm_Card.isHidden = true
            viewGraphWarm_MainCard.isHidden = true
            
            viewGraphManhattan_Card.isHidden = false
            viewGraphManhattan_MainCard.isHidden = false
            
            viewGraphOdds_Card.isHidden = true
            viewGraphOdds_MainCard.isHidden = true
        case .oddsGraph:
            viewWarmGraph.backgroundColor = UIColor(named: "8E8E8E")
            viewManthattamGraph.backgroundColor = UIColor(named: "8E8E8E")
            viewOddsGraph.backgroundColor = UIColor(named: "primaryColor_4EAB86")
            
            viewGraphWarm_Card.isHidden = true
            viewGraphWarm_MainCard.isHidden = true
            
            viewGraphManhattan_Card.isHidden = true
            viewGraphManhattan_MainCard.isHidden = true
            
            viewGraphOdds_Card.isHidden = false
            viewGraphOdds_MainCard.isHidden = false
        }
    }
    
    func setupChart_Warm() {
        lineChartView.frame = CGRect(x: 0, y: 0, width: self.viewGraphWarm_Card.frame.width, height: viewGraphWarm_Card.frame.height)
        viewGraphWarm_Card.addSubview(lineChartView)
    }
    
    func setData_WarmGraph() {
        
        // First line
        var entries1: [ChartDataEntry] = []
        for i in 0..<values1.count {
            entries1.append(ChartDataEntry(x: Double(i), y: values1[i]))
        }
        
        // Second line
        var entries2: [ChartDataEntry] = []
        for i in 0..<values2.count {
            entries2.append(ChartDataEntry(x: Double(i), y: values2[i]))
        }
        
        let dataSet1 = LineChartDataSet(entries: entries1, label: "Inning 1")
        dataSet1.colors = [UIColor(named: "1A6990")!]
        dataSet1.circleColors = [UIColor(named: "1A6990")!]
        dataSet1.lineWidth = 1
        dataSet1.circleRadius = 0
        dataSet1.drawValuesEnabled = false
        
        let dataSet2 = LineChartDataSet(entries: entries2, label: "Inning 2")
        dataSet2.colors = [UIColor(named: "E67E3F")!]
        dataSet2.circleColors = [UIColor(named: "E67E3F")!]
        dataSet2.lineWidth = 1
        dataSet2.circleRadius = 0
        dataSet2.drawValuesEnabled = false
        
        let lineData = LineChartData(dataSets: [dataSet1, dataSet2])
        lineChartView.data = lineData
        
        // Chart view settings
        lineChartView.rightAxis.enabled = false
        lineChartView.leftAxis.enabled = true
        lineChartView.animate(xAxisDuration: 1.0)
        lineChartView.chartDescription.enabled = false
        
        // X-Axis
        let xAxis = lineChartView.xAxis
        xAxis.labelPosition = .bottom
        xAxis.drawGridLinesEnabled = false
        xAxis.labelTextColor = .darkGray
        xAxis.valueFormatter = IndexAxisValueFormatter(values: xLabels)
        xAxis.granularity = 1
        
        // Legend visible now (since we have two lines)
        lineChartView.legend.enabled = false
    }
    
    func setupChart_odds() {
        lineChartView_odds.frame = CGRect(x: 0, y: 0, width: self.viewGraphOdds_Card.frame.width, height: viewGraphOdds_Card.frame.height)
        viewGraphOdds_Card.addSubview(lineChartView_odds)
    }
    
    func setData_OddsGraph() {
        var lineDataArr: [LineChartDataSet] = []
        var xOffset: Double = 0
        var allYValues: [Double] = []  // To compute max Y value

        for item in self.valuesFinal_odds {
            var entries1: [ChartDataEntry] = []

            for i in 0..<item.value.count {
                let x = xOffset + Double(i)
                let y = Double(item.value[i])
                entries1.append(ChartDataEntry(x: x, y: y))
                allYValues.append(y)
            }

            let color_value = (item.type == "MS") ? UIColor(named: "1A6990")! : UIColor(named: "E67E3F")!
            let dataSet1 = LineChartDataSet(entries: entries1, label: "Inning 1")
            dataSet1.colors = [color_value]
            dataSet1.circleColors = [color_value]
            dataSet1.lineWidth = 1.5
            dataSet1.circleRadius = 0
            dataSet1.drawValuesEnabled = false

            lineDataArr.append(dataSet1)

            xOffset += Double(item.value.count)
            xOffset -= 1
        }

        let lineData = LineChartData(dataSets: lineDataArr)
        lineChartView_odds.data = lineData

        // Calculate rounded Y-axis max
        if let maxY = allYValues.max() {
            let rawMax = maxY * 2  // double the maximum value
            let roundedMax = ceil(rawMax / 10) * 10  // round up to nearest 10
            lineChartView_odds.leftAxis.axisMaximum = roundedMax
        }

        // Chart view settings
        lineChartView_odds.xAxis.enabled = false
        lineChartView_odds.rightAxis.enabled = false
        lineChartView_odds.leftAxis.enabled = true

        lineChartView_odds.xAxis.drawGridLinesEnabled = false
        lineChartView_odds.leftAxis.drawGridLinesEnabled = true

        lineChartView_odds.setVisibleXRangeMinimum(Double(values1_Odds.count))
        lineChartView_odds.fitScreen()

        lineChartView_odds.animate(xAxisDuration: 1.0)
        lineChartView_odds.chartDescription.enabled = false
        lineChartView_odds.legend.enabled = false
    }
}

extension MatchDetail_GRAPH_Screen_VC {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return xLabels.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "WarmGraphCEll_CVC", for: indexPath) as! WarmGraphCEll_CVC
        cell.lblValue.text = "\(xLabels[indexPath.row])"
        return cell
    }
    
}

extension MatchDetail_GRAPH_Screen_VC: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.width / 6
        let height: CGFloat = 20
        return CGSize(width: width, height: height)
    }
}


extension MatchDetail_GRAPH_Screen_VC {
    
    func matchOddListAPI() {
        let urlStr = UrlConstant().matchOddHistory
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        let params : [String:String] = [
            "match_id":matchId,
        ]
        print("Url Error : \(urlStr)")
        print(params)
        ApiService.callPostAPI(url: url, params: params) { (status: Int, message: String, data: Data?) in
            print(status)
            self.xLabels.removeAll()
            self.values1.removeAll()
            self.values2.removeAll()
            
            if status == 200 {
                self.oddScreenModel = try! JSONDecoder().decode(MatchOddScreen_Model.self, from: data!)

                //MARK: Inning data load
                for item in self.oddScreenModel?.data ?? [] {
                    let inning = Int(Double(item.inning?.value ?? "0") ?? 0)
                    if(inning == 1) {
                        self.oddScreenData_inning1.append(item)
                    }else if(inning == 2) {
                        self.oddScreenData_inning2.append(item)
                    }
                }
                
                
                //MARK: Warm Graph - (Start)
                for item in self.oddScreenModel?.data ?? [] {
                    let inning = Int(Double(item.inning?.value ?? "0") ?? 0)
                    let score = Double(item.score?.value ?? "0") ?? 0
                    if inning == 1 {
                        self.values1.append(score)
                    }
                    
                    if inning == 2 {
                        self.values2.append(score)
                    }
                    
                    let over = Int(ceil(Double(item.overs?.value ?? "0") ?? 0))
                    let contain = self.xLabels.contains { value in return "\(value)" == "\(over)" }
                    if(contain == false) {
                        self.xLabels.append("\(over)")
                    }
                }
                
                self.values1.sort()
                self.values2.sort()
                let final_x_Axis = self.xLabels.sorted(by: { first, second in
                    return (Double(first) ?? 0) < (Double(second) ?? 0)
                })
                self.xLabels = final_x_Axis
                
                let numberOfPoints = 6
                let totalCount = self.xLabels.count
                let gap = Double(totalCount - 1) / Double(numberOfPoints - 1)
                var spacedValues: [String] = []
                for i in 0..<numberOfPoints {
                    let index = Int(round(Double(i) * gap))
                    spacedValues.append(self.xLabels[index])
                }
                self.xLabels = spacedValues
                
                print("values1 - \(self.values1)")
                print("values2 - \(self.values2)")
                print("xLabels - \(self.xLabels)")
                //MARK: Warm Graph - (End)
                
                
                
                
                //MARK: Manhattan Graph - (Start)
                //printJSON(self.oddScreenData_inning1.reversed(), label: "OddScreenData_inning1 (Reversed)")
                var tempData: [Double] = []
                var tempChecker: String = ""
                
                let reversedData = self.oddScreenData_inning1.reversed()
                for (index, item) in reversedData.enumerated() {
                    let favTeam = item.fav_team?.value ?? ""
                    let doubleValue = Double(item.maxRate?.value ?? "0") ?? 0
                    let maxRate = Double("\(String(format: "%.2f", doubleValue))".components(separatedBy: ".").last ?? "0") ?? 0
                    self.values1_Odds.append(maxRate)
                    
                    tempData.append(maxRate)
                    
                    if((tempChecker != favTeam) && tempChecker != "") {
                        print("tempData - \(tempData)")
                        print("tempChecker - \(tempChecker)")
                        self.valuesFinal_odds.append(OddsGraphData(type: "\(tempChecker)", value: tempData))
                        tempData.removeAll()
                        tempData.append(maxRate)
                    }
                   
                    tempChecker = item.fav_team?.value ?? ""
                    
                    if index == (reversedData.count - 1) {
                        print("🔚 This is the last item")
                        print("tempData - \(tempData)")
                        print("tempChecker - \(tempChecker)")
                        self.valuesFinal_odds.append(OddsGraphData(type: "\(tempChecker)", value: tempData))
                    }
                    
                    
                }
                printJSON(self.valuesFinal_odds, label: "valuesFinal_odds")
                
                //MARK: Manhattan Graph - (End)
                
                DispatchQueue.main.async(execute: {
                    self.setData_OddsGraph()
                    self.setData_WarmGraph()
                    self.collectionWarmGraph.reloadData()
                })
            }
        }
    }
    
}


struct OddsGraphData: Codable {
    var type: String
    var value: [Double]
}


func printJSON<T: Encodable>(_ data: T, label: String) {
    let encoder = JSONEncoder()
    encoder.outputFormatting = .prettyPrinted

    do {
        let jsonData = try encoder.encode(data)
        if let jsonString = String(data: jsonData, encoding: .utf8) {
            print("\(label):\n\(jsonString)")
        }
    } catch {
        print("❌ JSON encode failed for \(label): \(error)")
    }
}
