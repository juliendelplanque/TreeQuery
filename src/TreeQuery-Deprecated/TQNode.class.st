"
I am a deprecated tree node holding some data and its children. New code should use plain collections with a children block instead.
"
Class {
	#name : 'TQNode',
	#superclass : 'Object',
	#instVars : [
		'data',
		'children'
	],
	#category : 'TreeQuery-Deprecated-Deprecated',
	#package : 'TreeQuery-Deprecated',
	#tag : 'Deprecated'
}

{ #category : 'deprecation' }
TQNode class >> isDeprecated [
	<generated>
	^ true
]

{ #category : 'accessing' }
TQNode >> children [
	^ children
]

{ #category : 'accessing' }
TQNode >> children: anObject [
	children := anObject
]

{ #category : 'accessing' }
TQNode >> data [
	^ data
]

{ #category : 'accessing' }
TQNode >> data: anObject [
	data := anObject
]

{ #category : 'initialization' }
TQNode >> initialize [
	super initialize.
	self children: #()
]
