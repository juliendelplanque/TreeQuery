"
I am a search strategy answering the nodes of the tree matching the predicate, unwrapped from their tree wrapper. TreeQuery uses me for #collectMatches.
"
Class {
	#name : 'TQCollectMatches',
	#superclass : 'TQSearchStrategy',
	#category : 'TreeQuery-Query',
	#package : 'TreeQuery',
	#tag : 'Query'
}

{ #category : 'searching' }
TQCollectMatches >> search: aTQIterator [
	^ ((aTQIterator
			outputTo: [ :node | self predicate matches: node ] selectIt)
			outputTo: TQUnwrapperDecorator) withCollectionAPI
]
