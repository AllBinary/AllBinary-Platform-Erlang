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
% package org.allbinary.logic.system.security
% import java.io.ByteArrayOutputStream
% import java.io.InputStream
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt
% import org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory

-module('AbCryptUtil').
-allbinary_package('org.allbinary.logic.system.security').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AbCryptUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, streamUtil}, 'StreamUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AbCryptUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
decrypt(This, InputStream, Key) when (is_list(Key) orelse Key =:= undefined) ->
        try
        erlang:put({local, ?MODULE, 'N65920', outputStream}, undefined),
        try
            erlang:put({local, ?MODULE, 'N65920', outputStream}, (fun(Target_N66059) -> (erlang:get({Target_N66059, '$class'})):get(Target_N66059, InputStream, 'ByteArrayOutputStream':new(), array:new(16384, {default, 0})) end)(erlang:get({This, streamUtil}))),
            AbCrypt = 'AbCrypt':new(erlang:get({'KeySpecFactory':getInstance(), 'DESEDE'})),
            (erlang:get({AbCrypt, '$class'})):init(AbCrypt, Key),
            throw({'$return', (erlang:get({AbCrypt, '$class'})):decrypt(AbCrypt, (fun(Target_N66255) -> (erlang:get({Target_N66255, '$class'})):toByteArray(Target_N66255) end)(erlang:get({local, ?MODULE, 'N65920', outputStream})))})
        after
            (fun(Target_N65969) -> (erlang:get({Target_N65969, '$class'})):close(Target_N65969, erlang:get({local, ?MODULE, 'N65920', outputStream})) end)(erlang:get({This, streamUtil})),
            (fun(Target_N66003) -> (erlang:get({Target_N66003, '$class'})):close(Target_N66003, InputStream) end)(erlang:get({This, streamUtil}))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

