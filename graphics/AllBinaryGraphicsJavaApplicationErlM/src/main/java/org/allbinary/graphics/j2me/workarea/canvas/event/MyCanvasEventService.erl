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
% package org.allbinary.graphics.j2me.workarea.canvas.event
% import java.util.EventListener
% import javax.swing.event.EventListenerList

-module('MyCanvasEventService').
-allbinary_package('org.allbinary.graphics.j2me.workarea.canvas.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, listenerList}, 'EventListenerList':new()),
    erlang:put({?MODULE, 'DELETE'}, "delete"),
    erlang:put({?MODULE, 'DUPLICATE'}, "duplicate"),
    erlang:put({?MODULE, 'SELECT'}, "select"),
    erlang:put({?MODULE, 'ROTATE'}, "rotate"),
    erlang:put({?MODULE, 'EXPLODE'}, "explode"),
    erlang:put({?MODULE, 'AUTOEXPLODE'}, "autoExplode"),
    erlang:put({?MODULE, 'CENTER'}, "center"),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

addListener(Listener) ->
        (fun(Target_N65988) -> (erlang:get({Target_N65988, '$class'})):add(Target_N65988, erlang:get({Listener, '$class'}), Listener) end)(erlang:get(allbinary_java:static_key('MyCanvasEventService', listenerList))).

removeListener(Listener) ->
        (fun(Target_N66149) -> (erlang:get({Target_N66149, '$class'})):remove(Target_N66149, erlang:get({Listener, '$class'}), Listener) end)(erlang:get(allbinary_java:static_key('MyCanvasEventService', listenerList))).

% throws Exception
fire(Evt) ->
        Listeners = (fun(Target_N66318) -> (erlang:get({Target_N66318, '$class'})):getListenerList(Target_N66318) end)(erlang:get(allbinary_java:static_key('MyCanvasEventService', listenerList))),
        lists:foreach(fun(I) ->
            case (array:get(I, Listeners) =:= erlang:get({array:get((I + 1), Listeners), '$class'})) of
                true ->
                case ((fun(Target_N66440) -> (erlang:get({Target_N66440, '$class'})):compareTo(Target_N66440, erlang:get(allbinary_java:static_key('MyCanvasEventService', 'DELETE'))) end)((erlang:get({Evt, '$class'})):getCommand(Evt)) =:= 0) of
                    true ->
                    (fun(Target_N67282) -> (erlang:get({Target_N67282, '$class'})):delete(Target_N67282, Evt) end)((array:get((I + 1), Listeners)));
                    false ->
                    case ((fun(Target_N66495) -> (erlang:get({Target_N66495, '$class'})):compareTo(Target_N66495, erlang:get(allbinary_java:static_key('MyCanvasEventService', 'DUPLICATE'))) end)((erlang:get({Evt, '$class'})):getCommand(Evt)) =:= 0) of
                    true ->
                    (fun(Target_N67206) -> (erlang:get({Target_N67206, '$class'})):duplicate(Target_N67206, Evt) end)((array:get((I + 1), Listeners)));
                    false ->
                    case ((fun(Target_N66550) -> (erlang:get({Target_N66550, '$class'})):compareTo(Target_N66550, erlang:get(allbinary_java:static_key('MyCanvasEventService', 'SELECT'))) end)((erlang:get({Evt, '$class'})):getCommand(Evt)) =:= 0) of
                    true ->
                    (fun(Target_N67130) -> (erlang:get({Target_N67130, '$class'})):select(Target_N67130, Evt) end)((array:get((I + 1), Listeners)));
                    false ->
                    case ((fun(Target_N66605) -> (erlang:get({Target_N66605, '$class'})):compareTo(Target_N66605, erlang:get(allbinary_java:static_key('MyCanvasEventService', 'ROTATE'))) end)((erlang:get({Evt, '$class'})):getCommand(Evt)) =:= 0) of
                    true ->
                    (fun(Target_N67054) -> (erlang:get({Target_N67054, '$class'})):rotate(Target_N67054, Evt) end)((array:get((I + 1), Listeners)));
                    false ->
                    case ((fun(Target_N66660) -> (erlang:get({Target_N66660, '$class'})):compareTo(Target_N66660, erlang:get(allbinary_java:static_key('MyCanvasEventService', 'EXPLODE'))) end)((erlang:get({Evt, '$class'})):getCommand(Evt)) =:= 0) of
                    true ->
                    (fun(Target_N66978) -> (erlang:get({Target_N66978, '$class'})):explode(Target_N66978, Evt) end)((array:get((I + 1), Listeners)));
                    false ->
                    case ((fun(Target_N66715) -> (erlang:get({Target_N66715, '$class'})):compareTo(Target_N66715, erlang:get(allbinary_java:static_key('MyCanvasEventService', 'AUTOEXPLODE'))) end)((erlang:get({Evt, '$class'})):getCommand(Evt)) =:= 0) of
                    true ->
                    (fun(Target_N66902) -> (erlang:get({Target_N66902, '$class'})):autoExplode(Target_N66902, Evt) end)((array:get((I + 1), Listeners)));
                    false ->
                    case ((fun(Target_N66770) -> (erlang:get({Target_N66770, '$class'})):compareTo(Target_N66770, erlang:get(allbinary_java:static_key('MyCanvasEventService', 'CENTER'))) end)((erlang:get({Evt, '$class'})):getCommand(Evt)) =:= 0) of
                    true ->
                    (fun(Target_N66826) -> (erlang:get({Target_N66826, '$class'})):center(Target_N66826, Evt) end)((array:get((I + 1), Listeners)));
                    false -> ok
                end
                end
                end
                end
                end
                end
                end;
                false -> ok
            end
        end, lists:seq(0, array:size(Listeners) - 1, 2)).

