"
I am a composite predicate that also requires the node to have no other children than the ones matched by my predicates for children.
"
Class {
	#name : 'TQStrictCompositePredicate',
	#superclass : 'TQCompositePredicate',
	#category : 'TreeQuery-Predicates',
	#package : 'TreeQuery',
	#tag : 'Predicates'
}

{ #category : 'testing' }
TQStrictCompositePredicate >> matches: aTQNodeWrapper [
	| matchedChildren |
	(self predicate matches: aTQNodeWrapper)
		ifFalse: [ ^ false ].
	matchedChildren := (self matchingChildrenFor: aTQNodeWrapper ifNotMatchedPredicate: [ ^ false ]).
	
	^ matchedChildren size = aTQNodeWrapper wrappedChildren size
]
