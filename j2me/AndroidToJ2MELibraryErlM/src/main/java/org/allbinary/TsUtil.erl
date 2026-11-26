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
% import javax.microedition.lcdui.Displayable
% import javax.microedition.lcdui.Form
% import javax.microedition.rms.InvalidRecordIDException
% import javax.microedition.rms.RecordStore
% import javax.microedition.rms.RecordStoreException
% import javax.microedition.rms.RecordStoreNotOpenException
% import org.allbinary.logic.NullUtil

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

longBitsToDouble(This, Bits) when is_integer(Bits) ->
        'Double':longBitsToDouble(Bits).

intBitsToFloat(This, Bits) when is_integer(Bits) ->
        'Float':intBitsToFloat(Bits).

hashCode(This, AnyType) ->
        (erlang:get({AnyType, '$class'})):hashCode(AnyType).

% throws InterruptedException
waitFor(This, Any, TimeoutMillis) when is_integer(TimeoutMillis) ->
        AnyType = Any,
        (erlang:get({AnyType, '$class'})):wait(AnyType, TimeoutMillis).

% throws RecordStoreNotOpenException, InvalidRecordIDException, RecordStoreException
getRecord(This, AnyType, RecordId) when is_integer(RecordId) ->
        RecordStore = AnyType,
        erlang:put({local, ?MODULE, 'N66247', data}, undefined),
        begin % synchronized
            erlang:put({local, ?MODULE, 'N66247', data}, array:new((erlang:get({RecordStore, '$class'})):getRecordSize(RecordStore, RecordId), {default, 0})),
            (erlang:get({RecordStore, '$class'})):getRecord(RecordStore, RecordId, erlang:get({local, ?MODULE, 'N66247', data}), 0)
        end,
        case (array:size(erlang:get({local, ?MODULE, 'N66247', data})) < 1) of true -> erlang:get({'NullUtil':getInstance(), 'NULL_BYTE_ARRAY'}); false -> erlang:get({local, ?MODULE, 'N66247', data}) end.

compareTo(This, A, B) when (is_list(A) orelse A =:= undefined), (is_list(B) orelse B =:= undefined) ->
        (erlang:get({A, '$class'})):compareTo(A, B).

equalIgnoreCase(This, A, B) when (is_list(A) orelse A =:= undefined), (is_list(B) orelse B =:= undefined) ->
        string:equal(A, B, true).

equalsNotstring(This, AnyType, Object2) ->
        (erlang:get({AnyType, '$class'})):equals(AnyType, Object2).

getClassClassLoader(This, AnyType) ->
        (fun(Target_N66950) -> (erlang:get({Target_N66950, '$class'})):getClassLoader(Target_N66950) end)(erlang:get({AnyType, '$class'})).

toNumberFromChar(This, Value) when is_integer(Value) ->
        Value.

toNumber(This, Value) when is_integer(Value) ->
        Value.

getByteArray(This, String) when (is_list(String) orelse String =:= undefined) ->
        (erlang:get({String, '$class'})):getBytes(String).

isItemListener(This, Owner) ->
        try
        case allbinary_java:instance_of(Owner, 'Form') of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

gc(This) ->
        erlang:garbage_collect().

