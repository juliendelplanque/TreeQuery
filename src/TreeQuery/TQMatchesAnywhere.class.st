"
I am a search strategy answering true when the predicate matches at least one node of the tree. TreeQuery uses me for #matchAnywhere.
"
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
