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
% package org.allbinary.game.displayable
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GameLevelDisplayChangeEventListenersFactory').
-allbinary_package('org.allbinary.game.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameLevelDisplayChangeEventListenersFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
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
        erlang:get(allbinary_java:static_key('GameLevelDisplayChangeEventListenersFactory', instance)).

add(This, DisplayChangeEventListener) ->
        (fun(Target_N65908) -> (erlang:get({Target_N65908, '$class'})):add(Target_N65908, DisplayChangeEventListener) end)(erlang:get({This, list})),
        (fun(Target_N65946) -> (erlang:get({Target_N65946, '$class'})):addListenerInterface(Target_N65946, DisplayChangeEventListener) end)('DisplayChangeEventHandler':getInstance()).

clear(This) ->
        DisplayChangeEventHandler = 'DisplayChangeEventHandler':getInstance(),
        erlang:put({local, ?MODULE, 'N66023', displayChangeEventListener}, undefined),
        erlang:put({local, ?MODULE, 'N66023', index}, (fun(Target_N66234) -> (erlang:get({Target_N66234, '$class'})):size(Target_N66234) end)(erlang:get({This, list}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66023', index}, erlang:get({local, ?MODULE, 'N66023', index}) - 1), erlang:get({local, ?MODULE, 'N66023', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66023', displayChangeEventListener}, array:get(erlang:get({local, ?MODULE, 'N66023', index}), erlang:get({erlang:get({This, list}), objectArray}))),
            (erlang:get({DisplayChangeEventHandler, '$class'})):removeListener(DisplayChangeEventHandler, erlang:get({local, ?MODULE, 'N66023', displayChangeEventListener})),
            Loop();
        false -> ok end end)(),
        (fun(Target_N66269) -> (erlang:get({Target_N66269, '$class'})):clear(Target_N66269) end)(erlang:get({This, list})).

