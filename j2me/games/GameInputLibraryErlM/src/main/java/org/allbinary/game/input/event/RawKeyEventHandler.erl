% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('RawKeyEventHandler').
-allbinary_package('org.allbinary.game.input.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'RawKeyEventHandler':new()),
    erlang:put({?MODULE, 'TOTAL_LISTENERS'}, "Total Listeners: "),
    erlang:put({?MODULE, 'LISTENER_LABEL'}, " Listener: "),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, eventListenerInterfaceList, undefined),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('RawKeyEventHandler', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, eventListenerInterfaceList}, 'BasicArrayListD':new()).

removeAllListeners(This) ->
        erlang:put({This, eventListenerInterfaceList}, 'BasicArrayListD':new()).

addListeners(This, Vector) ->
        erlang:put({local, ?MODULE, 'N66066', eventListenerInterface}, undefined),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66066', eventListenerInterface}, (erlang:get({Vector, '$class'})):get(Vector, Index)),
            (erlang:get({This, '$class'})):addListener(This, erlang:get({local, ?MODULE, 'N66066', eventListenerInterface}))
        end, lists:seq(0, Size - 1)).

addListenerSingleThreaded(This, EventListenerInterface) ->
        case (not (fun(Target_N66362) -> (erlang:get({Target_N66362, '$class'})):contains(Target_N66362, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList}))) of
            true ->
            (fun(Target_N66401) -> (erlang:get({Target_N66401, '$class'})):add(Target_N66401, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList}));
            false -> ok
        end.

addListener(This, EventListenerInterface) ->
        case (not (fun(Target_N66498) -> (erlang:get({Target_N66498, '$class'})):contains(Target_N66498, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList}))) of
            true ->
            (fun(Target_N66537) -> (erlang:get({Target_N66537, '$class'})):add(Target_N66537, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList}));
            false -> ok
        end.

removeListenerSingleThreaded(This, EventListenerInterface) ->
        (fun(Target_N66630) -> (erlang:get({Target_N66630, '$class'})):remove(Target_N66630, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList})).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66720) -> (erlang:get({Target_N66720, '$class'})):remove(Target_N66720, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList})).

% throws Exception
fireEvent(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        erlang:put({local, ?MODULE, 'N66795', eventListenerInterface}, undefined),
        erlang:put({local, ?MODULE, 'N66795', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66795', index}) < (fun(Target_N67174) -> (erlang:get({Target_N67174, '$class'})):size(Target_N67174) end)(erlang:get({This, eventListenerInterfaceList}))) of true ->
            try
                erlang:put({local, ?MODULE, 'N66795', eventListenerInterface}, (fun(Target_N66891) -> (erlang:get({Target_N66891, '$class'})):get(Target_N66891, erlang:get({local, ?MODULE, 'N66795', index})) end)(erlang:get({This, eventListenerInterfaceList}))),
                (erlang:get({This, '$class'})):process(This, KeyCode, DeviceId, Repeated, erlang:get({local, ?MODULE, 'N66795', eventListenerInterface}))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N67047) -> (erlang:get({Target_N67047, '$class'})):put(Target_N67047, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            erlang:put({local, ?MODULE, 'N66795', index}, erlang:get({local, ?MODULE, 'N66795', index}) + 1),
            Loop();
        false -> ok end end)().

% throws Exception
process(This, KeyCode, DeviceId, Repeated, EventListenerInterface) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        (erlang:get({EventListenerInterface, '$class'})):onEventRaw(EventListenerInterface, KeyCode, DeviceId, Repeated).

getEventListenerInterfaceListP(This) ->
        erlang:get({This, eventListenerInterfaceList}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('RawKeyEventHandler', 'TOTAL_LISTENERS'))),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N67698) -> (erlang:get({Target_N67698, '$class'})):size(Target_N67698) end)(erlang:get({This, eventListenerInterfaceList}))),
        erlang:put({local, ?MODULE, 'N67585', eventListenerInterface}, undefined),
        erlang:put({local, ?MODULE, 'N67585', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67585', index}) < (fun(Target_N68111) -> (erlang:get({Target_N68111, '$class'})):size(Target_N68111) end)(erlang:get({This, eventListenerInterfaceList}))) of true ->
            try
                erlang:put({local, ?MODULE, 'N67585', eventListenerInterface}, (fun(Target_N67808) -> (erlang:get({Target_N67808, '$class'})):get(Target_N67808, erlang:get({local, ?MODULE, 'N67585', index})) end)(erlang:get({This, eventListenerInterfaceList}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('RawKeyEventHandler', 'LISTENER_LABEL'))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67908) -> (erlang:get({Target_N67908, '$class'})):toString(Target_N67908) end)(erlang:get({local, ?MODULE, 'N67585', eventListenerInterface})))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N67992) -> (erlang:get({Target_N67992, '$class'})):put(Target_N67992, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'TOSTRING'}), E) end)(erlang:get({This, logUtil}))
            end,
            erlang:put({local, ?MODULE, 'N67585', index}, erlang:get({local, ?MODULE, 'N67585', index}) + 1),
            Loop();
        false -> ok end end)(),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

