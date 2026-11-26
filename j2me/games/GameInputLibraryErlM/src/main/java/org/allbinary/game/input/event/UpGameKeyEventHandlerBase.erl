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

-module('UpGameKeyEventHandlerBase').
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
        (fun(Target_N66121) -> (erlang:get({Target_N66121, '$class'})):remove(Target_N66121, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListenerSingleThreaded(This, EventListenerInterface).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66244) -> (erlang:get({Target_N66244, '$class'})):remove(Target_N66244, EventListenerInterface) end)(erlang:get({This, list})),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

% throws Exception
fireEvent(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N66360', index}, (fun(Target_N66649) -> (erlang:get({Target_N66649, '$class'})):size(Target_N66649) end)(erlang:get({This, list}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66360', index}, erlang:get({local, ?MODULE, 'N66360', index}) - 1), erlang:get({local, ?MODULE, 'N66360', index}) end >= 0) of true ->
            try
                PlayerGameInput = array:get(erlang:get({local, ?MODULE, 'N66360', index}), erlang:get({erlang:get({This, list}), objectArray})),
                (erlang:get({PlayerGameInput, '$class'})):onUpGameKeyEvent(PlayerGameInput, EventObject)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66516) -> (erlang:get({Target_N66516, '$class'})):put(Target_N66516, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)(),
        'BasicEventHandler':fireEvent(This, EventObject).

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        UpGameKeyEventListenerInterface = EventListenerInterface,
        (erlang:get({UpGameKeyEventListenerInterface, '$class'})):onUpGameKeyEvent(UpGameKeyEventListenerInterface, EventObject).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        Size = (fun(Target_N67124) -> (erlang:get({Target_N67124, '$class'})):size(Target_N67124) end)(erlang:get({This, list})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'BasicEventHandler':toString(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UpGameKeyEventHandlerBase', 'TOTAL_LISTENERS'))),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Size),
        lists:foreach(fun(Index) ->
            try
                EventListenerInterface = (fun(Target_N67289) -> (erlang:get({Target_N67289, '$class'})):get(Target_N67289, Index) end)(erlang:get({This, list})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UpGameKeyEventHandlerBase', 'LISTENER_LABEL'))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({EventListenerInterface, '$class'})):toString(EventListenerInterface))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67441) -> (erlang:get({Target_N67441, '$class'})):put(Target_N67441, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'TOSTRING'}), E) end)(erlang:get({This, logUtil}))
            end
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

