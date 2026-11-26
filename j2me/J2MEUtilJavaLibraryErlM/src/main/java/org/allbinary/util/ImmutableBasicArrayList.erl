%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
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
% import jsinterop.annotations.JsType
% import org.allbinary.logic.communication.log.ForcedLogUtil

-module('ImmutableBasicArrayList').
-allbinary_package('org.allbinary.util').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicArrayListS']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicArrayListS', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    ok.


new(Name, Size) when (is_list(Name) orelse Name =:= undefined), is_integer(Size) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Size),
    This.

'$init'(This, Name, Size) when (is_list(Name) orelse Name =:= undefined), is_integer(Size) ->
        'BasicArrayListS':'$init'(This, Size),
        init_fields(This),
        erlang:put({This, name}, Name).

add(This, E) ->
        'ForcedLogUtil':log(erlang:get({This, name}), This),
        true.

addAt(This, Index, Element) when is_integer(Index) ->
        'ForcedLogUtil':log(erlang:get({This, name}), This);
addAt(This, Argument1, Argument2) ->
    'BasicArrayListS':addAt(This, Argument1, Argument2).

toString(This) ->
        erlang:get({This, name}).

