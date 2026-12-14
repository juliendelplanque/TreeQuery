"
I am a search strategy answering true when the predicate matches the root of the tree. TreeQuery uses me for #matchTree.
"
Class {
	#name : 'TQMatchesTree',
	#superclass : 'TQSearchStrategy',
	#category : 'TreeQuery-Query',
	#package : 'TreeQuery',
	#tag : 'Query'
}

{ #category : 'searching' }
TQMatchesTree >> search: aTQIterator [
	^ self predicate matches: aTQIterator next
]
