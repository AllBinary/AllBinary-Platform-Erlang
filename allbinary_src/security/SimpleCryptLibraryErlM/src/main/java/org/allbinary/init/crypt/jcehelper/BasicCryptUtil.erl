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
% package org.allbinary.init.crypt.jcehelper
% import java.io.ByteArrayInputStream
% import java.io.ByteArrayOutputStream
% import java.io.InputStream
% import org.allbinary.TsUtil
% import org.allbinary.logic.communication.log.LogUtil

-module('BasicCryptUtil').
-allbinary_package('org.allbinary.init.crypt.jcehelper').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicCryptUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    erlang:put({This, 'XML_START'}, "<?xml"),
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
        erlang:get(allbinary_java:static_key('BasicCryptUtil', instance)).

% throws Exception
getDecryptedInputStream(This, InputStream, CryptInterface) ->
        Buffer = 'ByteArrayOutputStream':new(),
        erlang:put({local, ?MODULE, 'N65949', ch}, 0),
        try (fun Loop() -> case true of true ->
            erlang:put({local, ?MODULE, 'N65949', ch}, (erlang:get({InputStream, '$class'})):read(InputStream)),
            case (erlang:get({local, ?MODULE, 'N65949', ch}) =:= (-1)) of
                true ->
                throw('$break');
                false -> ok
            end,
            (erlang:get({Buffer, '$class'})):write(Buffer, erlang:get({local, ?MODULE, 'N65949', ch})),
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        Decrypted = (erlang:get({CryptInterface, '$class'})):decrypt(CryptInterface, (erlang:get({Buffer, '$class'})):toByteArray(Buffer)),
        erlang:put({local, ?MODULE, 'N65949', decryptedString}, allbinary_java:to_string(Decrypted)),
        Index = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N65949', decryptedString}), erlang:get({This, 'XML_START'})),
        case (Index > 0) of
            true ->
            erlang:put({local, ?MODULE, 'N65949', decryptedString}, string:slice(erlang:get({local, ?MODULE, 'N65949', decryptedString}), Index));
            false -> ok
        end,
        'ByteArrayInputStream':new((fun(Target_N66412) -> (erlang:get({Target_N66412, '$class'})):getByteArray(Target_N66412, erlang:get({local, ?MODULE, 'N65949', decryptedString})) end)(erlang:get({This, tsUtil}))).

