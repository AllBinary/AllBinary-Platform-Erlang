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
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('DownGameKeyEventHandlerBase').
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
        case (not (fun(Target_N65926) -> (erlang:get({Target_N65926, '$class'})):contains(Target_N65926, PlayerGameInput) end)(erlang:get({This, list}))) of
            true ->
            (fun(Target_N65965) -> (erlang:get({Target_N65965, '$class'})):add(Target_N65965, PlayerGameInput) end)(erlang:get({This, list}));
            false -> ok
        end.

removeAllListeners(This) ->
        (fun(Target_N66047) -> (erlang:get({Target_N66047, '$class'})):clear(Target_N66047) end)(erlang:get({This, list})),
        'BasicEventHandler':removeAllListeners(This).

removeListenerSingleThreaded(This, EventListenerInterface) ->
        (fun(Target_N66125) -> (erlang:get({Target_N66125, '$class'})):remove(Target_N66125, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListenerSingleThreaded(This, EventListenerInterface).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66241) -> (erlang:get({Target_N66241, '$class'})):remove(Target_N66241, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

% throws Exception
fireEvent(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N66350', index}, (fun(Target_N66643) -> (erlang:get({Target_N66643, '$class'})):size(Target_N66643) end)(erlang:get({This, list}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66350', index}, erlang:get({local, ?MODULE, 'N66350', index}) - 1), erlang:get({local, ?MODULE, 'N66350', index}) end >= 0) of true ->
            try
                PlayerGameInput = array:get(erlang:get({local, ?MODULE, 'N66350', index}), erlang:get({erlang:get({This, list}), objectArray})),
                (erlang:get({PlayerGameInput, '$class'})):onDownGameKeyEvent(PlayerGameInput, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66506) -> (erlang:get({Target_N66506, '$class'})):put(Target_N66506, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        'BasicEventHandler':fireEvent(This, EventObject).

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        DownGameKeyEventListenerInterface = EventListenerInterface,
        (erlang:get({DownGameKeyEventListenerInterface, '$class'})):onDownGameKeyEvent(DownGameKeyEventListenerInterface, EventObject).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'BasicEventHandler':toString(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('DownGameKeyEventHandlerBase', 'TOTAL_LISTENERS'))),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N67172) -> (erlang:get({Target_N67172, '$class'})):size(Target_N67172) end)(erlang:get({This, list}))),
        erlang:put({local, ?MODULE, 'N67025', eventListenerInterface}, undefined),
        Size = (fun(Target_N67239) -> (erlang:get({Target_N67239, '$class'})):size(Target_N67239) end)(erlang:get({This, list})),
        erlang:put({local, ?MODULE, 'N67025', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67025', index}) < Size) of true ->
            try
                erlang:put({local, ?MODULE, 'N67025', eventListenerInterface}, (fun(Target_N67331) -> (erlang:get({Target_N67331, '$class'})):get(Target_N67331, erlang:get({local, ?MODULE, 'N67025', index})) end)(erlang:get({This, list}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('DownGameKeyEventHandlerBase', 'LISTENER_LABEL'))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67431) -> (erlang:get({Target_N67431, '$class'})):toString(Target_N67431) end)(erlang:get({local, ?MODULE, 'N67025', eventListenerInterface})))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67465) -> (erlang:get({Target_N67465, '$class'})):put(Target_N67465, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'TOSTRING'}), E) end)(erlang:get({This, logUtil}))
            end,
            erlang:put({local, ?MODULE, 'N67025', index}, erlang:get({local, ?MODULE, 'N67025', index}) + 1),
            Loop();
        false -> ok end end)(),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

