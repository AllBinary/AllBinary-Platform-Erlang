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
% import jsinterop.annotations.JsType
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor
% import jsinterop.annotations.JsProperty

-module('BasicEventHandler').
-allbinary_package('org.allbinary.logic.util.event.handler').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BasicEventHandlerInterface
-allbinary_implements(['BasicEventHandlerInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, eventStrings}, 'EventStrings':getInstance()),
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

removeAllListeners(This) ->
        erlang:put({This, eventListenerInterfaceList}, 'BasicArrayListD':new()).

addListeners(This, Vector) ->
        erlang:put({local, ?MODULE, 'N66287', eventListenerInterface}, undefined),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66287', eventListenerInterface}, (erlang:get({Vector, '$class'})):get(Vector, Index)),
            (erlang:get({This, '$class'})):addListenerInterface(This, erlang:get({local, ?MODULE, 'N66287', eventListenerInterface}))
        end, lists:seq(0, Size - 1)).

removeListeners(This, Vector) ->
        erlang:put({local, ?MODULE, 'N66587', eventListenerInterface}, undefined),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66587', eventListenerInterface}, (erlang:get({Vector, '$class'})):get(Vector, Index)),
            (erlang:get({This, '$class'})):removeListener(This, erlang:get({local, ?MODULE, 'N66587', eventListenerInterface}))
        end, lists:seq(0, Size - 1)).

addListenerSingleThreaded(This, EventListenerInterface) ->
        case (not (fun(Target_N66894) -> (erlang:get({Target_N66894, '$class'})):contains(Target_N66894, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList}))) of
            true ->
            (fun(Target_N66933) -> (erlang:get({Target_N66933, '$class'})):add(Target_N66933, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList}));
            false -> ok
        end.

addListenerInterface(This, EventListenerInterface) ->
        case (not (fun(Target_N67041) -> (erlang:get({Target_N67041, '$class'})):contains(Target_N67041, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList}))) of
            true ->
            (fun(Target_N67080) -> (erlang:get({Target_N67080, '$class'})):add(Target_N67080, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList}));
            false -> ok
        end.

removeListenerSingleThreaded(This, EventListenerInterface) ->
        (fun(Target_N67196) -> (erlang:get({Target_N67196, '$class'})):remove(Target_N67196, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList})).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N67297) -> (erlang:get({Target_N67297, '$class'})):remove(Target_N67297, EventListenerInterface) end)(erlang:get({This, eventListenerInterfaceList})).

% throws Exception
fireEvent(This, EventObject) ->
        erlang:put({local, ?MODULE, 'N67395', eventListenerInterface}, undefined),
        erlang:put({local, ?MODULE, 'N67395', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67395', index}) < (fun(Target_N67710) -> (erlang:get({Target_N67710, '$class'})):size(Target_N67710) end)(erlang:get({This, eventListenerInterfaceList}))) of true ->
            try
                erlang:put({local, ?MODULE, 'N67395', eventListenerInterface}, (fun(Target_N67495) -> (erlang:get({Target_N67495, '$class'})):get(Target_N67495, erlang:get({local, ?MODULE, 'N67395', index})) end)(erlang:get({This, eventListenerInterfaceList}))),
                (erlang:get({This, '$class'})):process(This, EventObject, erlang:get({local, ?MODULE, 'N67395', eventListenerInterface}))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67585) -> (erlang:get({Target_N67585, '$class'})):put(Target_N67585, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, eventStrings}), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            erlang:put({local, ?MODULE, 'N67395', index}, erlang:get({local, ?MODULE, 'N67395', index}) + 1),
            Loop();
        false -> ok end end)().

% throws Exception
process(This, EventObject, EventListenerInterface) ->
        (erlang:get({EventListenerInterface, '$class'})):onEvent(EventListenerInterface, EventObject).

getEventListenerInterfaceListP(This) ->
        erlang:get({This, eventListenerInterfaceList}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, eventStrings}), 'TOTAL_LISTENERS'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N68110) -> (erlang:get({Target_N68110, '$class'})):size(Target_N68110) end)(erlang:get({This, eventListenerInterfaceList}))),
        erlang:put({local, ?MODULE, 'N67994', eventListenerInterface}, undefined),
        erlang:put({local, ?MODULE, 'N67994', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67994', index}) < (fun(Target_N68482) -> (erlang:get({Target_N68482, '$class'})):size(Target_N68482) end)(erlang:get({This, eventListenerInterfaceList}))) of true ->
            try
                erlang:put({local, ?MODULE, 'N67994', eventListenerInterface}, (fun(Target_N68220) -> (erlang:get({Target_N68220, '$class'})):get(Target_N68220, erlang:get({local, ?MODULE, 'N67994', index})) end)(erlang:get({This, eventListenerInterfaceList}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, eventStrings}), 'LISTENER_LABEL'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68323) -> (erlang:get({Target_N68323, '$class'})):toString(Target_N68323) end)(erlang:get({local, ?MODULE, 'N67994', eventListenerInterface})))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N68357) -> (erlang:get({Target_N68357, '$class'})):put(Target_N68357, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'TOSTRING'}), E) end)(erlang:get({This, logUtil}))
            end,
            erlang:put({local, ?MODULE, 'N67994', index}, erlang:get({local, ?MODULE, 'N67994', index}) + 1),
            Loop();
        false -> ok end end)(),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

