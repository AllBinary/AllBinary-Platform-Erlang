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
% package org.allbinary.logic.system.security.crypt.jcehelper
% import javax.crypto.Cipher
% import javax.crypto.SecretKey
% import org.allbinary.logic.java.byteutil.ByteUtil

-module('SecretComposite').
-allbinary_package('org.allbinary.logic.system.security.crypt.jcehelper').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseSecretComposite']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseSecretComposite', Function, Arguments).

init_fields(This) ->
    erlang:put({This, byteUtil}, 'ByteUtil':getInstance()),
    allbinary_java:init_field(This, cipher, undefined),
    allbinary_java:init_field(This, secretKey, undefined),
    allbinary_java:init_field(This, key, undefined),
    ok.


new(SecretKey, Cipher, Key) when (is_tuple(Key) orelse Key =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SecretKey, Cipher, Key),
    This.

'$init'(This, SecretKey, Cipher, Key) when (is_tuple(Key) orelse Key =:= undefined) ->
    'BaseSecretComposite':'$init'(This),
    init_fields(This),
        erlang:put({This, secretKey}, SecretKey),
        erlang:put({This, cipher}, Cipher),
        erlang:put({This, key}, Key).

% throws Exception
encrypt(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66019', array}, Array),
        erlang:put({local, ?MODULE, 'N66019', array}, (erlang:get({This, '$class'})):mutilate(This, erlang:get({local, ?MODULE, 'N66019', array}))),
        (fun(Target_N66069) -> (erlang:get({Target_N66069, '$class'})):init(Target_N66069, erlang:get(allbinary_java:static_key('Cipher', 'ENCRYPT_MODE')), erlang:get({This, secretKey})) end)(erlang:get({This, cipher})),
        (fun(Target_N66122) -> (erlang:get({Target_N66122, '$class'})):doFinal(Target_N66122, erlang:get({local, ?MODULE, 'N66019', array})) end)(erlang:get({This, cipher}));
encrypt(This, Argument1) ->
    'BaseSecretComposite':encrypt(This, Argument1).

% throws Exception
decrypt(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        (fun(Target_N66230) -> (erlang:get({Target_N66230, '$class'})):init(Target_N66230, erlang:get(allbinary_java:static_key('Cipher', 'DECRYPT_MODE')), erlang:get({This, secretKey})) end)(erlang:get({This, cipher})),
        (erlang:get({This, '$class'})):mutilate(This, (fun(Target_N66295) -> (erlang:get({Target_N66295, '$class'})):doFinal(Target_N66295, Array) end)(erlang:get({This, cipher})));
decrypt(This, Argument1) ->
    'BaseSecretComposite':decrypt(This, Argument1).

mutilate(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66394', array}, Array),
        lists:foreach(fun(Index) ->
            Value = array:get(Index, erlang:get({This, key})),
            case ((Value < 8) andalso (Value > 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N66394', array}, (fun(Target_N66518) -> (erlang:get({Target_N66518, '$class'})):xorByte(Target_N66518, erlang:get({local, ?MODULE, 'N66394', array}), Value) end)(erlang:get({This, byteUtil})));
                false -> ok
            end
        end, lists:seq(0, array:size(erlang:get({This, key})) - 1)),
        erlang:get({local, ?MODULE, 'N66394', array});
mutilate(This, Argument1) ->
    'BaseSecretComposite':mutilate(This, Argument1).

