"
I am a search strategy answering how many nodes of the tree match the predicate. TreeQuery uses me for #countMatches.
"
Class {
	#name : 'TQCountMatches',
	#superclass : 'TQSearchStrategy',
	#category : 'TreeQuery-Query',
	#package : 'TreeQuery',
	#tag : 'Query'
}

{ #category : 'searching' }
TQCountMatches >> search: aTQIterator [
	^ ((aTQIterator
			outputTo: [ :node | self predicate matches: node ] selectIt)
			outputTo: (0 injectItInto: [ :sum :current | sum + 1 ])) next
]
