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
% package org.allbinary.game.input.event
% import org.allbinary.game.input.PlayerGameInput
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('DownKeyEventHandlerBase').
-allbinary_package('org.allbinary.game.input.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventHandler']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'TOTAL_LISTENERS'}, " Total PlayerGameInput Listeners: "),
    erlang:put({?MODULE, 'LISTENER_LABEL'}, " PlayerGameInput Listener: "),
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
    'BasicEventHandler':'$init'(This),
    init_fields(This),
        ok.

addListener(This, PlayerGameInput) ->
        case (not (fun(Target_N65891) -> (erlang:get({Target_N65891, '$class'})):contains(Target_N65891, PlayerGameInput) end)(erlang:get({This, list}))) of
            true ->
            (fun(Target_N65930) -> (erlang:get({Target_N65930, '$class'})):add(Target_N65930, PlayerGameInput) end)(erlang:get({This, list}));
            false -> ok
        end.

removeAllListeners(This) ->
        (fun(Target_N66019) -> (erlang:get({Target_N66019, '$class'})):clear(Target_N66019) end)(erlang:get({This, list})),
        'BasicEventHandler':removeAllListeners(This).

removeListenerSingleThreaded(This, EventListenerInterface) ->
        (fun(Target_N66097) -> (erlang:get({Target_N66097, '$class'})):remove(Target_N66097, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListenerSingleThreaded(This, EventListenerInterface).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66220) -> (erlang:get({Target_N66220, '$class'})):remove(Target_N66220, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

% throws Exception
fireEventI(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N66329', index}, (fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):size(Target_N66610) end)(erlang:get({This, list}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66329', index}, erlang:get({local, ?MODULE, 'N66329', index}) - 1), erlang:get({local, ?MODULE, 'N66329', index}) end >= 0) of true ->
            try
                PlayerGameInput = array:get(erlang:get({local, ?MODULE, 'N66329', index}), erlang:get({erlang:get({This, list}), objectArray})),
                (erlang:get({PlayerGameInput, '$class'})):onDownKey(PlayerGameInput, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66473) -> (erlang:get({Target_N66473, '$class'})):put(Target_N66473, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N66329', index}, 0),
        erlang:put({local, ?MODULE, 'N66329', eventListenerInterface}, undefined),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66329', index}) < (fun(Target_N66950) -> (erlang:get({Target_N66950, '$class'})):size(Target_N66950) end)(erlang:get({This, eventListenerInterfaceList}))) of true ->
            try
                erlang:put({local, ?MODULE, 'N66329', eventListenerInterface}, (fun(Target_N66730) -> (erlang:get({Target_N66730, '$class'})):get(Target_N66730, erlang:get({local, ?MODULE, 'N66329', index})) end)(erlang:get({This, eventListenerInterfaceList}))),
                (erlang:get({This, '$class'})):processI(This, EventObject, erlang:get({local, ?MODULE, 'N66329', eventListenerInterface}))
            catch _:E_N66809 when E_N66809 =/= '$break', E_N66809 =/= '$continue', (not is_tuple(E_N66809) orelse element(1, E_N66809) =/= '$return') ->
                (fun(Target_N66820) -> (erlang:get({Target_N66820, '$class'})):put(Target_N66820, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E_N66809) end)(erlang:get({This, logUtil}))
            end,
            erlang:put({local, ?MODULE, 'N66329', index}, erlang:get({local, ?MODULE, 'N66329', index}) + 1),
            Loop();
        false -> ok end end)().

% throws Exception
fireEventForGameKeyEvent(This, EventObject) ->
        Size = (fun(Target_N67052) -> (erlang:get({Target_N67052, '$class'})):size(Target_N67052) end)(erlang:get({This, list})),
        erlang:put({local, ?MODULE, 'N67026', index}, Size),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67026', index}, erlang:get({local, ?MODULE, 'N67026', index}) - 1), erlang:get({local, ?MODULE, 'N67026', index}) end >= 0) of true ->
            try
                PlayerGameInput = array:get(erlang:get({local, ?MODULE, 'N67026', index}), erlang:get({erlang:get({This, list}), objectArray})),
                (erlang:get({PlayerGameInput, '$class'})):onDownKeyEvent(PlayerGameInput, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67223) -> (erlang:get({Target_N67223, '$class'})):put(Target_N67223, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N67026', index}, 0),
        erlang:put({local, ?MODULE, 'N67026', eventListenerInterface}, undefined),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67026', index}) < (fun(Target_N67685) -> (erlang:get({Target_N67685, '$class'})):size(Target_N67685) end)(erlang:get({This, eventListenerInterfaceList}))) of true ->
            try
                erlang:put({local, ?MODULE, 'N67026', eventListenerInterface}, (fun(Target_N67465) -> (erlang:get({Target_N67465, '$class'})):get(Target_N67465, erlang:get({local, ?MODULE, 'N67026', index})) end)(erlang:get({This, eventListenerInterfaceList}))),
                (erlang:get({This, '$class'})):processEvent(This, EventObject, erlang:get({local, ?MODULE, 'N67026', eventListenerInterface}))
            catch _:E_N67544 when E_N67544 =/= '$break', E_N67544 =/= '$continue', (not is_tuple(E_N67544) orelse element(1, E_N67544) =/= '$return') ->
                (fun(Target_N67555) -> (erlang:get({Target_N67555, '$class'})):put(Target_N67555, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E_N67544) end)(erlang:get({This, logUtil}))
            end,
            erlang:put({local, ?MODULE, 'N67026', index}, erlang:get({local, ?MODULE, 'N67026', index}) + 1),
            Loop();
        false -> ok end end)().

% throws Exception
processI(This, EventObject, EventListenerInterface) ->
        DownKeyEventListenerInterface = EventListenerInterface,
        (erlang:get({DownKeyEventListenerInterface, '$class'})):onDownKey(DownKeyEventListenerInterface, EventObject).

% throws Exception
processEvent(This, EventObject, EventListenerInterface) ->
        DownKeyEventListenerInterface = EventListenerInterface,
        (erlang:get({DownKeyEventListenerInterface, '$class'})):onDownKeyEvent(DownKeyEventListenerInterface, EventObject).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'BasicEventHandler':toString(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('DownKeyEventHandlerBase', 'TOTAL_LISTENERS'))),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N68336) -> (erlang:get({Target_N68336, '$class'})):size(Target_N68336) end)(erlang:get({This, list}))),
        erlang:put({local, ?MODULE, 'N68189', eventListenerInterface}, undefined),
        lists:foreach(fun(Index) ->
            try
                erlang:put({local, ?MODULE, 'N68189', eventListenerInterface}, (fun(Target_N68419) -> (erlang:get({Target_N68419, '$class'})):get(Target_N68419, Index) end)(erlang:get({This, list}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('DownKeyEventHandlerBase', 'LISTENER_LABEL'))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68523) -> (erlang:get({Target_N68523, '$class'})):toString(Target_N68523) end)(erlang:get({local, ?MODULE, 'N68189', eventListenerInterface})))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N68557) -> (erlang:get({Target_N68557, '$class'})):put(Target_N68557, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'TOSTRING'}), E) end)(erlang:get({This, logUtil}))
            end
        end, lists:seq(0, (fun(Target_N68665) -> (erlang:get({Target_N68665, '$class'})):size(Target_N68665) end)(erlang:get({This, list})) - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

