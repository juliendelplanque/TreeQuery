"
I am a path predicate going up the tree. Each predicate of my path after the first must match the parent of the node matched by the previous one. I am built with the #\ message.
"
Class {
	#name : 'TQParentPathPredicate',
	#superclass : 'TQPathPredicate',
	#category : 'TreeQuery-Predicates',
	#package : 'TreeQuery',
	#tag : 'Predicates'
}

{ #category : 'composing' }
TQParentPathPredicate >> \ aTQPredicate [
	^ self parentPredicate: aTQPredicate
]

{ #category : 'testing' }
TQParentPathPredicate >> matches: aTQNodeWrapper [
	| withoutFirst |
	(self path first matches: aTQNodeWrapper)
		ifFalse: [ ^ false ].
	self path size = 1
		ifTrue: [ ^ true ].
	aTQNodeWrapper hasParent
		ifFalse: [ ^ false ].
	withoutFirst := self withoutFirstPredicate.
	^ withoutFirst matches: aTQNodeWrapper parent
]

{ #category : 'composing' }
TQParentPathPredicate >> parentPredicate: aTQPredicate [
	^ self concatenateWith: aTQPredicate
]

{ #category : 'printing' }
TQParentPathPredicate >> pathSeparatorForPrinting [
	^ $\
]
