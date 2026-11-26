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
% package org.allbinary.game.tracking
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.util.event.AllBinaryEventCircularPool

-module('TrackingEventCircularStaticPool').
-allbinary_package('org.allbinary.game.tracking').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TrackingEventCircularStaticPool':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'EVENT_POOL'}, 'AllBinaryEventCircularPool':new(20)),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('TrackingEventCircularStaticPool', instance)).

init(This) ->
        (fun(Target_N65803) -> (erlang:get({Target_N65803, '$class'})):initAllBinaryEventCircularPool(Target_N65803, 'TrackingEventFactory':new()) end)(erlang:get({This, 'EVENT_POOL'})).

% throws Exception
getNextInstance(This, LayerInterface) ->
        TrackingEvent = (fun(Target_N65877) -> (erlang:get({Target_N65877, '$class'})):getNextInstance(Target_N65877) end)(erlang:get({This, 'EVENT_POOL'})),
        (erlang:get({TrackingEvent, '$class'})):setLayerInterfaceForCircularStaticPool(TrackingEvent, LayerInterface),
        TrackingEvent.

