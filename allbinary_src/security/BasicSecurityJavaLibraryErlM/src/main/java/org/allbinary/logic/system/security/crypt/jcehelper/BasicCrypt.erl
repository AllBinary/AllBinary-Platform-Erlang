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
% package org.allbinary.logic.system.security.crypt.jcehelper
% import org.allbinary.TsUtil
% import org.allbinary.init.crypt.jcehelper.CryptInterface
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.java.byteutil.ByteUtil
% import org.allbinary.string.CommonStrings

-module('BasicCrypt').
-allbinary_package('org.allbinary.logic.system.security.crypt.jcehelper').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CryptInterface
-allbinary_implements(['CryptInterface']).

init_fields(This) ->
    erlang:put({This, byteUtil}, 'ByteUtil':getInstance()),
    allbinary_java:init_field(This, key, undefined),
    ok.


new(KeyAsString) when (is_list(KeyAsString) orelse KeyAsString =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, KeyAsString),
    This.

'$init'(This, KeyAsString) when (is_list(KeyAsString) orelse KeyAsString =:= undefined) ->
    init_fields(This),
        erlang:put({local, ?MODULE, 'N65873', key}, erlang:get({'NullUtil':getInstance(), 'NULL_BYTE_ARRAY'})),
        try
            erlang:put({local, ?MODULE, 'N65873', key}, (fun(Target_N65956) -> (erlang:get({Target_N65956, '$class'})):getByteArray(Target_N65956, KeyAsString) end)('TsUtil':getInstance()))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putOE(erlang:get({CommonStrings, 'EXCEPTION'}), This, "AbCrypt(alg,key)", E)
        end,
        erlang:put({This, key}, erlang:get({local, ?MODULE, 'N65873', key})).

encrypt(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        try
        try
            throw({'$return', (erlang:get({This, '$class'})):mutilate(This, Array)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE("Encrypt Failed", This, "encrypt", E),
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_BYTE_ARRAY'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

decrypt(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        try
        try
            throw({'$return', (erlang:get({This, '$class'})):mutilate(This, Array)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE("decrypt Failed", This, "decrypt", E),
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_BYTE_ARRAY'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

mutilate(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66629', array}, Array),
        erlang:put({local, ?MODULE, 'N66629', value}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66629', value}, array:get(Index, erlang:get({This, key}))),
            erlang:put({local, ?MODULE, 'N66629', array}, (fun(Target_N66723) -> (erlang:get({Target_N66723, '$class'})):'xor'(Target_N66723, erlang:get({local, ?MODULE, 'N66629', array}), erlang:get({local, ?MODULE, 'N66629', value})) end)(erlang:get({This, byteUtil})))
        end, lists:seq(0, array:size(erlang:get({This, key})) - 1)),
        erlang:get({local, ?MODULE, 'N66629', array}).

