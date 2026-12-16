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
% package org.allbinary.media.graphics.geography.map
% import org.allbinary.game.layer.AllBinaryGameLayer
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GeographicMapEventHandler').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventHandler']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'GeographicMapEventHandler':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'list_pGeographicMapEventHandler'}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GeographicMapEventHandler', instance)).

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

addListener(This, GameLayer) ->
        case (not (fun(Target_N65977) -> (erlang:get({Target_N65977, '$class'})):contains(Target_N65977, GameLayer) end)(erlang:get({This, 'list_pGeographicMapEventHandler'}))) of
            true ->
            (fun(Target_N66016) -> (erlang:get({Target_N66016, '$class'})):add(Target_N66016, GameLayer) end)(erlang:get({This, 'list_pGeographicMapEventHandler'}));
            false -> ok
        end.

removeAllListeners(This) ->
        (fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):clear(Target_N66098) end)(erlang:get({This, 'list_pGeographicMapEventHandler'})),
        'BasicEventHandler':removeAllListeners(This).

removeListener(This, EventListenerInterface) ->
        (fun(Target_N66172) -> (erlang:get({Target_N66172, '$class'})):remove(Target_N66172, EventListenerInterface) end)(erlang:get({This, 'list_pGeographicMapEventHandler'})),
        'BasicEventHandler':removeListener(This, EventListenerInterface).

fireEvent(This) ->
        erlang:put({local, ?MODULE, 'N66277', index}, (fun(Target_N66538) -> (erlang:get({Target_N66538, '$class'})):size(Target_N66538) end)(erlang:get({This, 'list_pGeographicMapEventHandler'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66277', index}, erlang:get({local, ?MODULE, 'N66277', index}) - 1), erlang:get({local, ?MODULE, 'N66277', index}) end >= 0) of true ->
            try
                GameLayer = (fun(Target_N66315) -> (erlang:get({Target_N66315, '$class'})):get(Target_N66315, erlang:get({local, ?MODULE, 'N66277', index})) end)(erlang:get({This, 'list_pGeographicMapEventHandler'})),
                (erlang:get({GameLayer, '$class'})):move(GameLayer)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N66405) -> (erlang:get({Target_N66405, '$class'})):put(Target_N66405, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({'EventStrings':getInstance(), 'FIRE_EVENT'}), E) end)(erlang:get({This, logUtil}))
            end,
            Loop();
        false -> ok end end)().

