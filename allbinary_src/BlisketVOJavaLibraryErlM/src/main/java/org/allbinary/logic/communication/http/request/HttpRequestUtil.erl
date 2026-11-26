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
% package org.allbinary.logic.communication.http.request
% import org.allbinary.logic.io.path.AbPathData

-module('HttpRequestUtil').
-allbinary_package('org.allbinary.logic.communication.http.request').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'HttpRequestUtil':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('HttpRequestUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getLastSeparatorIndex(This, RequestPath) when (is_list(RequestPath) orelse RequestPath =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65750', beginIndex}, allbinary_java:last_index_of(RequestPath, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'}))),
        case (erlang:get({local, ?MODULE, 'N65750', beginIndex}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N65750', beginIndex}, allbinary_java:last_index_of(RequestPath, "\\"));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N65750', beginIndex}).

% throws Exception
generateFileName(This, RequestPath) when (is_list(RequestPath) orelse RequestPath =:= undefined) ->
        try
        BeginIndex = (erlang:get({This, '$class'})):getLastSeparatorIndex(This, RequestPath),
        case (BeginIndex < 0) of
            true ->
            throw({'$return', RequestPath});
            false ->
            throw({'$return', string:slice(RequestPath, (BeginIndex + 1))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

