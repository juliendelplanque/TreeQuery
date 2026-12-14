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
