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
% import java.security.Security
% import java.security.spec.KeySpec
% import javax.crypto.Cipher
% import javax.crypto.SecretKey
% import javax.crypto.SecretKeyFactory
% import org.allbinary.TsUtil
% import org.allbinary.init.crypt.jcehelper.CryptInterface
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonStrings
% import org.bouncycastle.jce.provider.BouncyCastleProvider

-module('AbCrypt').
-allbinary_package('org.allbinary.logic.system.security.crypt.jcehelper').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CryptInterface
-allbinary_implements(['CryptInterface']).

init_fields(This) ->
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    erlang:put({This, secretComposite}, erlang:get(allbinary_java:static_key('BaseSecretComposite', 'NULL_SECRET_COMPOSITE'))),
    allbinary_java:init_field(This, algorithm, undefined),
    ok.


new(Algorithm) when (is_list(Algorithm) orelse Algorithm =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Algorithm),
    This.

'$init'(This, Algorithm) when (is_list(Algorithm) orelse Algorithm =:= undefined) ->
    init_fields(This),
        erlang:put({This, algorithm}, Algorithm).

init(This, KeyAsString) when (is_list(KeyAsString) orelse KeyAsString =:= undefined) ->
        CommonStrings = 'CommonStrings':getInstance(),
        try
            try
                'Security':addProvider('BouncyCastleProvider':new())
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                'PreLogUtil':putOE(erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'INIT'}), E)
            end,
            Key = (fun(Target_N66322) -> (erlang:get({Target_N66322, '$class'})):getByteArray(Target_N66322, KeyAsString) end)(erlang:get({This, tsUtil})),
            KeySpec = (fun(Target_N66387) -> (erlang:get({Target_N66387, '$class'})):getInstance(Target_N66387, erlang:get({This, algorithm}), Key) end)('KeySpecFactory':getInstance()),
            KeyFactory = 'SecretKeyFactory':getInstance(erlang:get({This, algorithm})),
            SecretKey = (erlang:get({KeyFactory, '$class'})):generateSecret(KeyFactory, KeySpec),
            Cipher = 'Cipher':getInstance(erlang:get({This, algorithm})),
            erlang:put({This, secretComposite}, 'SecretComposite':new(SecretKey, Cipher, Key))
        catch _:E_N66701 when E_N66701 =/= '$break', E_N66701 =/= '$continue', (not is_tuple(E_N66701) orelse element(1, E_N66701) =/= '$return') ->
            'PreLogUtil':putOE("init Failed", This, erlang:get({CommonStrings, 'INIT'}), E_N66701)
        end.

encrypt(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        try
        try
            throw({'$return', (fun(Target_N66852) -> (erlang:get({Target_N66852, '$class'})):encrypt(Target_N66852, Array) end)(erlang:get({This, secretComposite}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE("Encrypt Failed", This, "encrypt", E),
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_BYTE_ARRAY'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

decrypt(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        try
        try
            throw({'$return', (fun(Target_N67076) -> (erlang:get({Target_N67076, '$class'})):decrypt(Target_N67076, Array) end)(erlang:get({This, secretComposite}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE("decrypt Failed", This, "decrypt", E),
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_BYTE_ARRAY'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

