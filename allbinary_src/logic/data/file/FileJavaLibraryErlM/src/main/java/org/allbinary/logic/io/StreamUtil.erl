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
% package org.allbinary.logic.io
% import java.io.ByteArrayOutputStream
% import java.io.Closeable
% import java.io.InputStream
% import java.io.OutputStream
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('StreamUtil').
-allbinary_package('org.allbinary.logic.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'StreamUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('StreamUtil', instance)).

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
get(This, InputStream, OutputStream, Buffer) when (is_tuple(Buffer) orelse Buffer =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65899', buffer}, Buffer),
        erlang:put({local, ?MODULE, 'N65899', len}, 0),
        try (fun Loop() -> case true of true ->
            erlang:put({local, ?MODULE, 'N65899', len}, (erlang:get({InputStream, '$class'})):read(InputStream, erlang:get({local, ?MODULE, 'N65899', buffer}), 0, array:size(erlang:get({local, ?MODULE, 'N65899', buffer})))),
            case (erlang:get({local, ?MODULE, 'N65899', len}) =/= (-1)) of
                true ->
                ok;
                false ->
                throw('$break')
            end,
            (erlang:get({OutputStream, '$class'})):write(OutputStream, erlang:get({local, ?MODULE, 'N65899', buffer}), 0, erlang:get({local, ?MODULE, 'N65899', len})),
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        OutputStream.

% throws Exception
getByteArray(This, InputStream, OutputStream2, ByteArray) when (is_tuple(ByteArray) orelse ByteArray =:= undefined) ->
        try
        OutputStream = OutputStream2,
        try
            (erlang:get({This, '$class'})):get(This, InputStream, OutputStream, ByteArray),
            throw({'$return', (erlang:get({OutputStream, '$class'})):toByteArray(OutputStream)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        after
            (erlang:get({This, '$class'})):close(This, OutputStream)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

close(This, Closeable) ->
        try
        try
            case (Closeable =/= undefined) of
                true ->
                (erlang:get({Closeable, '$class'})):close(Closeable);
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66674) -> (erlang:get({Target_N66674, '$class'})):put(Target_N66674, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CLOSE'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

