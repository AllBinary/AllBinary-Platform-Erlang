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
    put({?MODULE, instance}, 'RawKeyEventHandler':new()),
    put({?MODULE, 'TOTAL_LISTENERS'}, "Total Listeners: "),
    put({?MODULE, 'LISTENER_LABEL'}, " Listener: "),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, eventListenerInterfaceList, undefined),
    ok.


getInstance() ->
        get(allbinary_java:static_key('RawKeyEventHandler', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        put({This, eventListenerInterfaceList}, 'BasicArrayListD':new()).

removeAllListeners(This) ->
        put({This, eventListenerInterfaceList}, 'BasicArrayListD':new()).

addListeners(This, Vector) ->
        put({local, eventListenerInterface}, undefined),
        Size = (get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            put({local, eventListenerInterface}, (get({Vector, '$class'})):get(Vector, Index)),
            (get({This, '$class'})):addListener(This, get({local, eventListenerInterface}))
        end, lists:seq(0, Size - 1)).

addListenerSingleThreaded(This, EventListenerInterface) ->
        case (not (get({get({This, eventListenerInterfaceList}), '$class'})):contains(get({This, eventListenerInterfaceList}), EventListenerInterface)) of
            true ->
            (get({get({This, eventListenerInterfaceList}), '$class'})):add(get({This, eventListenerInterfaceList}), EventListenerInterface);
            false -> ok
        end.

addListener(This, EventListenerInterface) ->
        case (not (get({get({This, eventListenerInterfaceList}), '$class'})):contains(get({This, eventListenerInterfaceList}), EventListenerInterface)) of
            true ->
            (get({get({This, eventListenerInterfaceList}), '$class'})):add(get({This, eventListenerInterfaceList}), EventListenerInterface);
            false -> ok
        end.

removeListenerSingleThreaded(This, EventListenerInterface) ->
        (get({get({This, eventListenerInterfaceList}), '$class'})):remove(get({This, eventListenerInterfaceList}), EventListenerInterface).

removeListener(This, EventListenerInterface) ->
        (get({get({This, eventListenerInterfaceList}), '$class'})):remove(get({This, eventListenerInterfaceList}), EventListenerInterface).

% throws Exception
fireEvent(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        put({local, eventListenerInterface}, undefined),
        put({local, index}, 0),
        (fun Loop() -> case (get({local, index}) < (get({get({This, eventListenerInterfaceList}), '$class'})):size(get({This, eventListenerInterfaceList}))) of true ->
            try
                put({local, eventListenerInterface}, (get({get({This, eventListenerInterfaceList}), '$class'})):get(get({This, eventListenerInterfaceList}), get({local, index}))),
                (get({This, '$class'})):process(This, KeyCode, DeviceId, Repeated, get({local, eventListenerInterface}))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                CommonStrings = 'CommonStrings':getInstance(),
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E)
            end,
            put({local, index}, get({local, index}) + 1),
            Loop();
        false -> ok end end)().

% throws Exception
process(This, KeyCode, DeviceId, Repeated, EventListenerInterface) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        (get({EventListenerInterface, '$class'})):onEventRaw(EventListenerInterface, KeyCode, DeviceId, Repeated).

getEventListenerInterfaceListP(This) ->
        get({This, eventListenerInterfaceList}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('RawKeyEventHandler', 'TOTAL_LISTENERS'))),
        (get({StringBuffer, '$class'})):appendint(StringBuffer, (get({get({This, eventListenerInterfaceList}), '$class'})):size(get({This, eventListenerInterfaceList}))),
        put({local, eventListenerInterface}, undefined),
        put({local, index}, 0),
        (fun Loop() -> case (get({local, index}) < (get({get({This, eventListenerInterfaceList}), '$class'})):size(get({This, eventListenerInterfaceList}))) of true ->
            try
                put({local, eventListenerInterface}, (get({get({This, eventListenerInterfaceList}), '$class'})):get(get({This, eventListenerInterfaceList}), get({local, index}))),
                (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('RawKeyEventHandler', 'LISTENER_LABEL'))),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({local, eventListenerInterface}), '$class'})):toString(get({local, eventListenerInterface})))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                CommonStrings = 'CommonStrings':getInstance(),
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, get({CommonStrings, 'TOSTRING'}), E)
            end,
            put({local, index}, get({local, index}) + 1),
            Loop();
        false -> ok end end)(),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

