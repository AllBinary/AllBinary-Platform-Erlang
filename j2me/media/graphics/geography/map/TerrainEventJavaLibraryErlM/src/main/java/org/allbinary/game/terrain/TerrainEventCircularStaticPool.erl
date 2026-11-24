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
% package org.allbinary.game.terrain
% import org.allbinary.logic.util.event.AllBinaryEventCircularPool

-module('TerrainEventCircularStaticPool').
-allbinary_package('org.allbinary.game.terrain').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'TerrainEventCircularStaticPool':new()),
    ok.

init_fields(This) ->
    put({This, 'EVENT_POOL'}, 'AllBinaryEventCircularPool':new(20)),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        get(allbinary_java:static_key('TerrainEventCircularStaticPool', instance)).

init(This) ->
        (get({get({This, 'EVENT_POOL'}), '$class'})):initAllBinaryEventCircularPool(get({This, 'EVENT_POOL'}), 'TerrainEventFactory':new()).

% throws Exception
getNext(This, BasicTerrainInfo) ->
        TrackingEvent = (get({get({This, 'EVENT_POOL'}), '$class'})):getNextInstance(get({This, 'EVENT_POOL'})),
        (get({TrackingEvent, '$class'})):setBasicTerrainInfoForCircularStaticPool(TrackingEvent, BasicTerrainInfo),
        TrackingEvent.

