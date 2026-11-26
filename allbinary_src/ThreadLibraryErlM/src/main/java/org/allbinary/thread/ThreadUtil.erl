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
% package org.allbinary.thread
% import org.allbinary.logic.communication.log.LogUtil

-module('ThreadUtil').
-allbinary_package('org.allbinary.thread').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ThreadUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'JOIN'}, "join"),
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
        erlang:get(allbinary_java:static_key('ThreadUtil', instance)).

isRunning(This, Thread) ->
        try
        case ((Thread =/= undefined) andalso (erlang:get({Thread, '$class'})):isAlive(Thread)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
join(This, Thread) ->
        case (fun(Target_N65933) -> (erlang:get({Target_N65933, '$class'})):isRunning(Target_N65933, Thread) end)('ThreadUtil':getInstance()) of
            true ->
            (fun(Target_N65976) -> (erlang:get({Target_N65976, '$class'})):putF(Target_N65976, "Waiting for Thread To Join/End", This, erlang:get({This, 'JOIN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({Thread, '$class'})):join(Thread);
            false -> ok
        end.

