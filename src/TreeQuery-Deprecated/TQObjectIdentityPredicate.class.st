"
Matches if my #object is identical (i.e I use #==) to the wrapped object in the node provided to #matches:.
"
Class {
	#name : 'TQObjectIdentityPredicate',
	#superclass : 'TQObjectEqualityPredicate',
	#category : 'TreeQuery-Deprecated-Deprecated',
	#package : 'TreeQuery-Deprecated',
	#tag : 'Deprecated'
}

{ #category : 'testing' }
TQObjectIdentityPredicate >> matches: aTQNodeWrapper [
	^ aTQNodeWrapper wrappedNode == self object
]
