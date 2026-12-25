import Foundation
import Display
import AccountContext
import AsyncDisplayKit

public final class HushGramController: ViewController {
    private let context: AccountContext
    
    public init(context: AccountContext) {
        self.context = context
        super.init(navigationBarPresentationData: nil)
    }
    
    required public init(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override public func loadDisplayNode() {
        let node = ASDisplayNode()
        node.backgroundColor = .systemBackground
        
        let label = ASTextNode()
        label.attributedText = NSAttributedString(string: "HushGram", attributes: [
            .font: UIFont.systemFont(ofSize: 24, weight: .bold),
            .foregroundColor: UIColor.label
        ])
        node.addSubnode(label)
        
        self.displayNode = node
    }
}
