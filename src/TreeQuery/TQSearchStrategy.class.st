"
I am the abstract strategy of a TreeQuery search. I hold the predicate and implement #search: to walk a tree iterator. My subclasses define what the search answers: a boolean, the matching nodes, or a count of them.
"
Class {
	#name : 'TQSearchStrategy',
	#superclass : 'Object',
	#instVars : [
		'predicate'
	],
	#category : 'TreeQuery-Query',
	#package : 'TreeQuery',
	#tag : 'Query'
}

{ #category : 'accessing' }
TQSearchStrategy >> predicate [
	^ predicate
]

{ #category : 'accessing' }
TQSearchStrategy >> predicate: anObject [
	predicate := anObject
]

{ #category : 'searching' }
TQSearchStrategy >> search: aTQIterator [
	^ self subclassResponsibility
]
