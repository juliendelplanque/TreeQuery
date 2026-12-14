"
I am a path predicate going down the tree. Each predicate of my path after the first must match a child of the node matched by the previous one. I am built with the #/ message.
"
Class {
	#name : 'TQChildPathPredicate',
	#superclass : 'TQPathPredicate',
	#category : 'TreeQuery-Predicates',
	#package : 'TreeQuery',
	#tag : 'Predicates'
}

{ #category : 'composing' }
TQChildPathPredicate >> / aTQPredicate [
	^ self concatenateWith: aTQPredicate
]

{ #category : 'testing' }
TQChildPathPredicate >> matches: aTQNodeWrapper [
	| withoutFirst |
	(self path first matches: aTQNodeWrapper)
		ifFalse: [ ^ false ].
	self path size = 1
		ifTrue: [ ^ true ].
	withoutFirst := self withoutFirstPredicate.
	
	^ aTQNodeWrapper wrappedChildren
		anySatisfy: [ :wrappedChild | withoutFirst matches: wrappedChild ].
]

{ #category : 'printing' }
TQChildPathPredicate >> pathSeparatorForPrinting [
	^ $/
]
