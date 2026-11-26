% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% package org.allbinary.game.input
% import org.allbinary.game.input.form.AssignWaypointsUtil
% import org.allbinary.game.layer.AdvancedRTSGameLayer
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.building.BuildingLayer
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.game.layer.unit.UnitLayer
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.logic.util.visitor.Visitor

-module('SelectAdvancedRTSLayerVisitor').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Visitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Visitor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, selectedRTSLayersPlayerGameInput, undefined),
    ok.


new(SelectedRTSLayersPlayerGameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SelectedRTSLayersPlayerGameInput),
    This.

'$init'(This, SelectedRTSLayersPlayerGameInput) ->
    'Visitor':'$init'(This),
    init_fields(This),
        erlang:put({This, selectedRTSLayersPlayerGameInput}, SelectedRTSLayersPlayerGameInput).

visit(This, AnyType) ->
        SelectedLayer = AnyType,
        case ((SelectedLayer =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) andalso ((erlang:get({SelectedLayer, '$class'})):getType(SelectedLayer) =:= 'BuildingLayer':getStaticType())) of
            true ->
            RtsGameLayer = SelectedLayer,
            AssignWaypointsUtil = 'AssignWaypointsUtil':getInstance(),
            List = (fun(Target_N66253) -> (erlang:get({Target_N66253, '$class'})):getSelectedBasicArrayList(Target_N66253) end)(erlang:get({This, selectedRTSLayersPlayerGameInput})),
            erlang:put({local, ?MODULE, 'N65990', currentRTSLayer}, undefined),
            erlang:put({local, ?MODULE, 'N65990', unitLayer}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N65990', currentRTSLayer}, (erlang:get({List, '$class'})):get(List, Index)),
                case ((fun(Target_N66413) -> (erlang:get({Target_N66413, '$class'})):getType(Target_N66413) end)(erlang:get({local, ?MODULE, 'N65990', currentRTSLayer})) =:= 'UnitLayer':getStaticType()) of
                    true ->
                    erlang:put({local, ?MODULE, 'N65990', unitLayer}, erlang:get({local, ?MODULE, 'N65990', currentRTSLayer})),
                    (fun(Target_N66491) -> (erlang:get({Target_N66491, '$class'})):setParentLayer(Target_N66491, RtsGameLayer) end)(erlang:get({local, ?MODULE, 'N65990', unitLayer})),
                    (erlang:get({AssignWaypointsUtil, '$class'})):set(AssignWaypointsUtil, erlang:get({local, ?MODULE, 'N65990', unitLayer}), RtsGameLayer);
                    false -> ok
                end
            end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1));
            false -> ok
        end,
        erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'}).

