"
I am a search strategy answering true when the predicate matches every node of the tree. TreeQuery uses me for #matchEverywhere.
"
Class {
	#name : 'TQMatchesEverywhere',
	#superclass : 'TQSearchStrategy',
	#category : 'TreeQuery-Query',
	#package : 'TreeQuery',
	#tag : 'Query'
}

{ #category : 'searching' }
TQMatchesEverywhere >> search: aTQIterator [
	^ aTQIterator withCollectionAPI allSatisfy: [ :node |
		self predicate matches: node ]
]
