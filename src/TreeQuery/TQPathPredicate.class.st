"
I am an abstract predicate matching a path of nested nodes. My path is a collection of atomic predicates: the first one matches the node, and the next ones match the nodes reached from it. Subclasses decide the direction of the path, and I print it with my path separator.
"
Class {
	#name : 'TQPathPredicate',
	#superclass : 'TQPredicate',
	#instVars : [
		'path'
	],
	#category : 'TreeQuery-Predicates',
	#package : 'TreeQuery',
	#tag : 'Predicates'
}

{ #category : 'instance creation' }
TQPathPredicate class >> path: aCollectionOfTQPredicat [
	^ self new
		path: aCollectionOfTQPredicat;
		yourself
]

{ #category : 'composing' }
TQPathPredicate >> concatenateWith: aTQAtomicPredicate [
	^ self
		path: self path , { aTQAtomicPredicate };
		yourself
]

{ #category : 'accessing' }
TQPathPredicate >> path [
	^ path
]

{ #category : 'accessing' }
TQPathPredicate >> path: anObject [
	path := anObject
]

{ #category : 'printing' }
TQPathPredicate >> pathSeparatorForPrinting [
	^ self subclassResponsibility
]

{ #category : 'printing' }
TQPathPredicate >> printOn: aStream [
	super printOn: aStream.
	aStream nextPut: $(.
	self path
		do: [ :predicate | predicate printOn: aStream ]
		separatedBy: [ aStream nextPut: self pathSeparatorForPrinting ].
	aStream nextPut: $)
]

{ #category : 'converting' }
TQPathPredicate >> withoutFirstPredicate [
	^ self class path: self path allButFirst
]
