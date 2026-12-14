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
