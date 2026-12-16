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
% package org.allbinary.logic.util.event
% import jsinterop.annotations.JsType
% import org.allbinary.logic.NullUtil
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor
% import jsinterop.annotations.JsProperty

-module('AllBinaryEventObject').
-allbinary_package('org.allbinary.logic.util.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_EVENT'}, 'AllBinaryEventObject':new(erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'}))),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'source_pAllBinaryEventObject', undefined),
    ok.


new(AnyType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType),
    This.

'$init'(This, AnyType) ->
    init_fields(This),
        erlang:put({This, 'source_pAllBinaryEventObject'}, AnyType).

getSource(This) ->
        erlang:get({This, 'source_pAllBinaryEventObject'}).

setSource(This, Source) ->
        erlang:put({This, 'source_pAllBinaryEventObject'}, Source).

