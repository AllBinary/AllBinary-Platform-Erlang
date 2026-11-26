% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary

-module('TsUtil').
-allbinary_package('org.allbinary').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TsUtil':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('TsUtil', instance)).

hashCode(This, AnyType) ->
        (erlang:get({AnyType, '$class'})):hashCode(AnyType).

% throws InterruptedException
waitFor(This, Any, TimeoutMillis) when is_integer(TimeoutMillis) ->
        AnyType = Any,
        (erlang:get({AnyType, '$class'})):wait(AnyType, TimeoutMillis).

getRecord(This, AnyType, RecordId) when is_integer(RecordId) ->
        array:new(0, {default, 0}).

compareTo(This, A, B) when (is_list(A) orelse A =:= undefined), (is_list(B) orelse B =:= undefined) ->
        (erlang:get({A, '$class'})):compareTo(A, B).

equalIgnoreCase(This, A, B) when (is_list(A) orelse A =:= undefined), (is_list(B) orelse B =:= undefined) ->
        string:equal(A, B, true).

equalsNotstring(This, AnyType, Object2) ->
        (erlang:get({AnyType, '$class'})):equals(AnyType, Object2).

toNumberFromChar(This, Value) when is_integer(Value) ->
        Value.

toNumber(This, Value) when is_integer(Value) ->
        Value.

getByteArray(This, String) when (is_list(String) orelse String =:= undefined) ->
        (erlang:get({String, '$class'})):getBytes(String).

isItemListener(This, Owner) ->
        false.

printAvailableMethods(This, AnyType) ->
        ok.

gc(This) ->
        erlang:garbage_collect().

