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
% import java.security.spec.KeySpec
% import javax.crypto.spec.DESKeySpec
% import javax.crypto.spec.DESedeKeySpec
% import org.allbinary.TsUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonStrings

-module('KeySpecFactory').
-allbinary_package('org.allbinary.logic.system.security.crypt.jcehelper').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'KeySpecFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'DES'}, "DES"),
    erlang:put({This, 'DESEDE'}, "DESede"),
    erlang:put({This, 'BLOWFISH'}, "Blowfish"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('KeySpecFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance(This, Algorithm, KeyData) when (is_list(Algorithm) orelse Algorithm =:= undefined), (is_tuple(KeyData) orelse KeyData =:= undefined) ->
        try
        try
            TsUtil = 'TsUtil':getInstance(),
            case ((erlang:get({TsUtil, '$class'})):compareTo(TsUtil, Algorithm, erlang:get({This, 'DES'})) =:= 0) of
                true ->
                throw({'$return', 'DESKeySpec':new(KeyData)});
                false ->
                case ((erlang:get({TsUtil, '$class'})):compareTo(TsUtil, Algorithm, erlang:get({This, 'DESEDE'})) =:= 0) of
                true ->
                throw({'$return', 'DESedeKeySpec':new(KeyData)});
                false ->
                erlang:error({'RuntimeException'})
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putOE(erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E),
            erlang:error({'RuntimeException'})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

