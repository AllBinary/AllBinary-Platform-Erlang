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
% import java.security.Provider
% import java.security.Security
% import java.security.spec.KeySpec
% import javax.crypto.Cipher
% import javax.crypto.SecretKey
% import javax.crypto.SecretKeyFactory
% import org.allbinary.init.crypt.jcehelper.CryptInterface
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonStrings
% import com.sun.crypto.provider.SunJCE

-module('AbBasicCrypt').
-allbinary_package('org.allbinary.logic.system.security.crypt.jcehelper').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CryptInterface
-allbinary_implements(['CryptInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, cipher, undefined),
    allbinary_java:init_field(This, secretKey, undefined),
    allbinary_java:init_field(This, algorithm, undefined),
    allbinary_java:init_field(This, key, undefined),
    ok.


new(Algorithm, Key) when (is_list(Algorithm) orelse Algorithm =:= undefined), (is_list(Key) orelse Key =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Algorithm, Key),
    This.

'$init'(This, Algorithm, Key) when (is_list(Algorithm) orelse Algorithm =:= undefined), (is_list(Key) orelse Key =:= undefined) ->
    init_fields(This),
        try
            erlang:put({This, algorithm}, Algorithm),
            erlang:put({This, key}, (erlang:get({Key, '$class'})):getBytes(Key)),
            (erlang:get({This, '$class'})):init(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putOE(erlang:get({CommonStrings, 'EXCEPTION'}), This, "AbCrypt(alg,key)", E)
        end.

init(This) ->
        try
            SunJce = 'SunJCE':new(),
            'Security':addProvider(SunJce),
            KeySpec = (fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):getInstance(Target_N66369, erlang:get({This, algorithm}), erlang:get({This, key})) end)('KeySpecFactory':getInstance()),
            KeyFactory = 'SecretKeyFactory':getInstance(erlang:get({This, algorithm})),
            erlang:put({This, secretKey}, (erlang:get({KeyFactory, '$class'})):generateSecret(KeyFactory, KeySpec)),
            erlang:put({This, cipher}, 'Cipher':getInstance(erlang:get({This, algorithm})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putOE("init Failed", This, erlang:get({CommonStrings, 'INIT'}), E)
        end.

encrypt(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        try
        try
            (fun(Target_N66766) -> (erlang:get({Target_N66766, '$class'})):init(Target_N66766, erlang:get(allbinary_java:static_key('Cipher', 'ENCRYPT_MODE')), erlang:get({This, secretKey})) end)(erlang:get({This, cipher})),
            IvArray = (fun(Target_N66824) -> (erlang:get({Target_N66824, '$class'})):getEncoded(Target_N66824) end)(erlang:get({This, secretKey})),
            Encrypted = (fun(Target_N66871) -> (erlang:get({Target_N66871, '$class'})):doFinal(Target_N66871, Array) end)(erlang:get({This, cipher})),
            erlang:put({local, ?MODULE, 'N66747', result}, array:new((array:size(IvArray) + array:size(Encrypted)), {default, 0})),
            'PreLogUtil':put(allbinary_java:string_concat(["ivArray Length: ", array:size(IvArray)]), This, "encrypt"),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66747', result}, array:set(Index, array:get(Index, IvArray), erlang:get({local, ?MODULE, 'N66747', result})))
            end, lists:seq(0, array:size(IvArray) - 1)),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66747', result}, array:set((Index + array:size(IvArray)), array:get(Index, Encrypted), erlang:get({local, ?MODULE, 'N66747', result})))
            end, lists:seq(0, array:size(Encrypted) - 1)),
            throw({'$return', erlang:get({local, ?MODULE, 'N66747', result})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE("Encrypt Failed", This, "encrypt", E),
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

decrypt(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        try
        try
            (fun(Target_N67510) -> (erlang:get({Target_N67510, '$class'})):init(Target_N67510, erlang:get(allbinary_java:static_key('Cipher', 'DECRYPT_MODE')), erlang:get({This, secretKey})) end)(erlang:get({This, cipher})),
            erlang:put({local, ?MODULE, 'N67491', ivArray}, array:new(8, {default, 0})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N67491', ivArray}, array:set(Index, array:get(Index, Array), erlang:get({local, ?MODULE, 'N67491', ivArray})))
            end, lists:seq(0, 8 - 1)),
            'PreLogUtil':put(allbinary_java:string_concat(["ivArray Length: ", array:size(erlang:get({local, ?MODULE, 'N67491', ivArray}))]), This, "encrypt"),
            erlang:put({local, ?MODULE, 'N67491', result}, array:new((array:size(Array) - array:size(erlang:get({local, ?MODULE, 'N67491', ivArray}))), {default, 0})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N67491', result}, array:set((Index - array:size(erlang:get({local, ?MODULE, 'N67491', ivArray}))), array:get(Index, Array), erlang:get({local, ?MODULE, 'N67491', result})))
            end, lists:seq(array:size(erlang:get({local, ?MODULE, 'N67491', ivArray})), array:size(Array) - 1)),
            Decrypted = (fun(Target_N68041) -> (erlang:get({Target_N68041, '$class'})):doFinal(Target_N68041, erlang:get({local, ?MODULE, 'N67491', result})) end)(erlang:get({This, cipher})),
            throw({'$return', erlang:get({local, ?MODULE, 'N67491', result})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE("decrypt Failed", This, "decrypt", E),
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

