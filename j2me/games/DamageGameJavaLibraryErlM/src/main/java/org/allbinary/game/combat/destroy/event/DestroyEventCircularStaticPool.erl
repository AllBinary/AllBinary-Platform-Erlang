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
% package org.allbinary.game.combat.destroy.event
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.util.event.AllBinaryEventCircularPool

-module('DestroyEventCircularStaticPool').
-allbinary_package('org.allbinary.game.combat.destroy.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DestroyEventCircularStaticPool':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'EVENT_POOL'}, 'AllBinaryEventCircularPool':new(20)),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('DestroyEventCircularStaticPool', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init(This, CombatGameCanvas) ->
        (fun(Target_N65870) -> (erlang:get({Target_N65870, '$class'})):initAllBinaryEventCircularPool(Target_N65870, 'DestroyEventFactory':new(CombatGameCanvas)) end)(erlang:get({This, 'EVENT_POOL'})).

% throws Exception
getInstanceForLayer(This, LayerInterface) ->
        DestroyedEvent = (fun(Target_N65975) -> (erlang:get({Target_N65975, '$class'})):getNextInstance(Target_N65975) end)(erlang:get({This, 'EVENT_POOL'})),
        (erlang:get({DestroyedEvent, '$class'})):setLayerInterfaceForCircularStaticPool(DestroyedEvent, LayerInterface),
        DestroyedEvent.

