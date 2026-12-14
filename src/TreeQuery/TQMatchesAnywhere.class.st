Class {
	#name : 'TQMatchesAnywhere',
	#superclass : 'TQSearchStrategy',
	#category : 'TreeQuery-Query',
	#package : 'TreeQuery',
	#tag : 'Query'
}

{ #category : 'searching' }
TQMatchesAnywhere >> search: aTQIterator [
	^ aTQIterator withCollectionAPI anySatisfy: [ :node |
		self predicate matches: node ]
]
