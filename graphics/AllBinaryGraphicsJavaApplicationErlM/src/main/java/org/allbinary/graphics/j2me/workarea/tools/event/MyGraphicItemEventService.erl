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
% package org.allbinary.graphics.j2me.workarea.tools.event
% import java.util.EventListener
% import javax.swing.event.EventListenerList

-module('MyGraphicItemEventService').
-allbinary_package('org.allbinary.graphics.j2me.workarea.tools.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, listenerList}, 'EventListenerList':new()),
    erlang:put({?MODULE, 'DELETE'}, "delete"),
    erlang:put({?MODULE, 'DESELECT'}, "deselect"),
    erlang:put({?MODULE, 'SELECT'}, "select"),
    erlang:put({?MODULE, 'DUPLICATE'}, "duplicate"),
    erlang:put({?MODULE, 'ROTATE'}, "rotate"),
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
        (fun(Target_N65912) -> (erlang:get({Target_N65912, '$class'})):add(Target_N65912, erlang:get({Listener, '$class'}), Listener) end)(erlang:get(allbinary_java:static_key('MyGraphicItemEventService', listenerList))).

removeListener(Listener) ->
        (fun(Target_N66077) -> (erlang:get({Target_N66077, '$class'})):remove(Target_N66077, erlang:get({Listener, '$class'}), Listener) end)(erlang:get(allbinary_java:static_key('MyGraphicItemEventService', listenerList))).

% throws Exception
fire(Evt) ->
        Listeners = (fun(Target_N66250) -> (erlang:get({Target_N66250, '$class'})):getListenerList(Target_N66250) end)(erlang:get(allbinary_java:static_key('MyGraphicItemEventService', listenerList))),
        lists:foreach(fun(I) ->
            case (array:get(I, Listeners) =:= erlang:get({array:get((I + 1), Listeners), '$class'})) of
                true ->
                case ((fun(Target_N66372) -> (erlang:get({Target_N66372, '$class'})):compareTo(Target_N66372, erlang:get(allbinary_java:static_key('MyGraphicItemEventService', 'SELECT'))) end)((erlang:get({Evt, '$class'})):getCommand(Evt)) =:= 0) of
                    true ->
                    (fun(Target_N66952) -> (erlang:get({Target_N66952, '$class'})):highlight(Target_N66952, Evt) end)((array:get((I + 1), Listeners)));
                    false ->
                    case ((fun(Target_N66427) -> (erlang:get({Target_N66427, '$class'})):compareTo(Target_N66427, erlang:get(allbinary_java:static_key('MyGraphicItemEventService', 'DESELECT'))) end)((erlang:get({Evt, '$class'})):getCommand(Evt)) =:= 0) of
                    true ->
                    (fun(Target_N66876) -> (erlang:get({Target_N66876, '$class'})):deselect(Target_N66876, Evt) end)((array:get((I + 1), Listeners)));
                    false ->
                    case ((fun(Target_N66482) -> (erlang:get({Target_N66482, '$class'})):compareTo(Target_N66482, erlang:get(allbinary_java:static_key('MyGraphicItemEventService', 'DELETE'))) end)((erlang:get({Evt, '$class'})):getCommand(Evt)) =:= 0) of
                    true ->
                    (fun(Target_N66800) -> (erlang:get({Target_N66800, '$class'})):delete(Target_N66800, Evt) end)((array:get((I + 1), Listeners)));
                    false ->
                    case ((fun(Target_N66537) -> (erlang:get({Target_N66537, '$class'})):compareTo(Target_N66537, erlang:get(allbinary_java:static_key('MyGraphicItemEventService', 'DUPLICATE'))) end)((erlang:get({Evt, '$class'})):getCommand(Evt)) =:= 0) of
                    true ->
                    (fun(Target_N66724) -> (erlang:get({Target_N66724, '$class'})):duplicate(Target_N66724, Evt) end)((array:get((I + 1), Listeners)));
                    false ->
                    case ((fun(Target_N66592) -> (erlang:get({Target_N66592, '$class'})):compareTo(Target_N66592, erlang:get(allbinary_java:static_key('MyGraphicItemEventService', 'ROTATE'))) end)((erlang:get({Evt, '$class'})):getCommand(Evt)) =:= 0) of
                    true ->
                    (fun(Target_N66648) -> (erlang:get({Target_N66648, '$class'})):rotate(Target_N66648, Evt) end)((array:get((I + 1), Listeners)));
                    false -> ok
                end
                end
                end
                end
                end;
                false -> ok
            end
        end, lists:seq(0, array:size(Listeners) - 1, 2)).

