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
% package org.allbinary.logic.util.event.handler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('BasicEventHandler').
-allbinary_package('org.allbinary.logic.util.event.handler').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BasicEventHandlerInterface
-allbinary_implements(['BasicEventHandlerInterface']).

static_init() ->
    erlang:put({?MODULE, 'PERFORMANCE_MESSAGE'}, "Use Custom onEvent Methods for needed optimization"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, eventListenerInterfaceList, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, eventListenerInterfaceList}, 'BasicArrayListD':new()).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        LISTENER = " Listener: ",
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Total Listeners: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N66198) -> (erlang:get({Target_N66198, '$class'})):size(Target_N66198) end)(erlang:get({This, eventListenerInterfaceList}))),
        erlang:put({local, ?MODULE, 'N66059', eventListenerInterface}, undefined),
        erlang:put({local, ?MODULE, 'N66059', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66059', index}) < (fun(Target_N66623) -> (erlang:get({Target_N66623, '$class'})):size(Target_N66623) end)(erlang:get({This, eventListenerInterfaceList}))) of true ->
            try
                erlang:put({local, ?MODULE, 'N66059', eventListenerInterface}, array:get(erlang:get({local, ?MODULE, 'N66059', index}), erlang:get({erlang:get({This, eventListenerInterfaceList}), objectArray}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, LISTENER),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66401) -> (erlang:get({Target_N66401, '$class'})):toString(Target_N66401, erlang:get({local, ?MODULE, 'N66059', eventListenerInterface})) end)('StringUtil':getInstance()))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N66504) -> (erlang:get({Target_N66504, '$class'})):put(Target_N66504, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'TOSTRING'}), E) end)(erlang:get({This, logUtil}))
            end,
            erlang:put({local, ?MODULE, 'N66059', index}, erlang:get({local, ?MODULE, 'N66059', index}) + 1),
            Loop();
        false -> ok end end)(),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

removeAllListeners(This) ->
        erlang:put({This, eventListenerInterfaceList}, 'BasicArrayListD':new()).

addListenerSingleThreaded(This, EventListenerInterface) ->
        case (not (fun(Target_N66762) -> (erlang:get({Target_N66762, '$class'})):contains(Target_N66762, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList}))) of
            true ->
            (fun(Target_N66801) -> (erlang:get({Target_N66801, '$class'})):add(Target_N66801, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList}));
            false -> ok
        end.

addListenerInterface(This, EventListenerInterface) ->
        case (not (fun(Target_N66895) -> (erlang:get({Target_N66895, '$class'})):contains(Target_N66895, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList}))) of
            true ->
            (fun(Target_N66934) -> (erlang:get({Target_N66934, '$class'})):add(Target_N66934, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList}));
            false -> ok
        end.

removeListenerSingleThreaded(This, EventListenerInterface) ->
        (fun(Target_N67028) -> (erlang:get({Target_N67028, '$class'})):remove(Target_N67028, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList})).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N67111) -> (erlang:get({Target_N67111, '$class'})):remove(Target_N67111, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList})).

% throws Exception
fireEvent(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N67187', index}, 0),
        erlang:put({local, ?MODULE, 'N67187', eventListenerInterface}, undefined),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67187', index}) < (fun(Target_N67555) -> (erlang:get({Target_N67555, '$class'})):size(Target_N67555) end)(erlang:get({This, eventListenerInterfaceList}))) of true ->
            try
                erlang:put({local, ?MODULE, 'N67187', eventListenerInterface}, array:get(erlang:get({local, ?MODULE, 'N67187', index}), erlang:get({erlang:get({This, eventListenerInterfaceList}), objectArray}))),
                (erlang:get({This, '$class'})):process(This, EventObject, erlang:get({local, ?MODULE, 'N67187', eventListenerInterface}))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N67428) -> (erlang:get({Target_N67428, '$class'})):put(Target_N67428, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            erlang:put({local, ?MODULE, 'N67187', index}, erlang:get({local, ?MODULE, 'N67187', index}) + 1),
            Loop();
        false -> ok end end)().

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        (erlang:get({EventListenerInterface, '$class'})):onEvent(EventListenerInterface, EventObject).

getEventListenerInterfaceListP(This) ->
        erlang:get({This, eventListenerInterfaceList}).

