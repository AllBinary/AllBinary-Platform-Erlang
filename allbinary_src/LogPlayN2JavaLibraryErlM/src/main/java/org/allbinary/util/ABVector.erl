% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot 
%   
% Generated Code Do Not Modify
% package org.allbinary.util
% import java.util.Vector
% import jsinterop.annotations.JsType

-module('ABVector').
-allbinary_package('org.allbinary.util').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Vector']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Vector', Function, Arguments).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Vector':'$init'(This),
    init_fields(This).


ensureCapacity(This, MinCapacity) when is_integer(MinCapacity) ->
        'Vector':ensureCapacity(This, MinCapacity);
ensureCapacity(This, Argument1) ->
    'Vector':ensureCapacity(This, Argument1).

capacity(This) ->
        'Vector':capacity(This).

size(This) ->
        'Vector':size(This).

isEmpty(This) ->
        'Vector':isEmpty(This).

contains(This, Obj) ->
        'Vector':contains(This, Obj).

indexOf(This, Obj) ->
        'Vector':indexOf(This, Obj).

lastIndexOf(This, Obj) ->
        'Vector':lastIndexOf(This, Obj).

elementAt(This, Index) when is_integer(Index) ->
        'Vector':elementAt(This, Index);
elementAt(This, Argument1) ->
    'Vector':elementAt(This, Argument1).

firstElement(This) ->
        'Vector':firstElement(This).

lastElement(This) ->
        'Vector':lastElement(This).

setElementAt(This, Obj, Index) when is_integer(Index) ->
        'Vector':setElementAt(This, Obj, Index);
setElementAt(This, Argument1, Argument2) ->
    'Vector':setElementAt(This, Argument1, Argument2).

removeElementAt(This, Index) when is_integer(Index) ->
        'Vector':removeElementAt(This, Index);
removeElementAt(This, Argument1) ->
    'Vector':removeElementAt(This, Argument1).

addElement(This, Obj) ->
        'Vector':addElement(This, Obj).

insertElementAt(This, Obj, Index) when is_integer(Index) ->
        'Vector':insertElementAt(This, Obj, Index);
insertElementAt(This, Argument1, Argument2) ->
    'Vector':insertElementAt(This, Argument1, Argument2).

removeElement(This, Obj) ->
        'Vector':removeElement(This, Obj).

removeAllElements(This) ->
        'Vector':removeAllElements(This).

clone(This) ->
        'Vector':clone(This).

toArray(This) ->
        'Vector':toArray(This).

set(This, Index, Element) when is_integer(Index) ->
        'Vector':set(This, Index, Element);
set(This, Argument1, Argument2) ->
    'Vector':set(This, Argument1, Argument2).

add(This, Element) ->
        'Vector':add(This, Element).

remove(This, Index) when is_integer(Index) ->
        'Vector':remove(This, Index);
remove(This, Obj) ->
        'Vector':remove(This, Obj).

add(This, Index, Element) when is_integer(Index) ->
        'Vector':add(This, Index, Element);
add(This, Argument1, Argument2) ->
    'Vector':add(This, Argument1, Argument2).


clear(This) ->
        'Vector':clear(This).

equals(This, Obj) ->
        'Vector':equals(This, Obj).

hashCode(This) ->
        'Vector':hashCode(This).

toString(This) ->
        'Vector':toString(This).

removeRange(This, FromIndex, ToIndex) when is_integer(FromIndex), is_integer(ToIndex) ->
        'Vector':removeRange(This, FromIndex, ToIndex);
removeRange(This, Argument1, Argument2) ->
    'Vector':removeRange(This, Argument1, Argument2).

