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
% package org.allbinary.game.ag.ai.scroller
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.game.identification.BasicGroupFactory
% import org.allbinary.game.input.GameInput
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layer.weapon.WeaponLayer
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.math.MathUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList

-module('FlockingAI').
-allbinary_package('org.allbinary.game.ag.ai.scroller').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, allowedDistance, 0),
    ok.


new(Hashtable, OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hashtable, OwnerLayerInterface, GameInput),
    This.

'$init'(This, Hashtable, OwnerLayerInterface, GameInput) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This),
        AllowedDistance = (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get(allbinary_java:static_key('BasePatrolAI', 'MAX_DISTANCE'))),
        erlang:put({This, allowedDistance}, (erlang:get({AllowedDistance, '$class'})):intValue(AllowedDistance)).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        erlang:put({local, ?MODULE, 'N66218', maxDistance}, 0),
        erlang:put({local, ?MODULE, 'N66218', farAllbinaryLayer}, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))),
        GroupLayerManagerListener = 'GroupLayerManagerListener':getInstance(),
        List = (erlang:get({GroupLayerManagerListener, '$class'})):getList(GroupLayerManagerListener, erlang:get({'BasicGroupFactory':getInstance(), 'ENEMY'})),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N66218', allBinaryLayer}, undefined),
        erlang:put({local, ?MODULE, 'N66218', ownerLayerInterface}, undefined),
        try lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66218', allBinaryLayer}, (erlang:get({List, '$class'})):get(List, Index)),
            case ((fun(Target_N66594) -> (erlang:get({Target_N66594, '$class'})):getType(Target_N66594) end)(erlang:get({local, ?MODULE, 'N66218', allBinaryLayer})) =/= 'WeaponLayer':getStaticType()) of
                true ->
                Distance = (erlang:get({This, '$class'})):getXYDistance(This, erlang:get({local, ?MODULE, 'N66218', allBinaryLayer})),
                case (Distance > erlang:get({local, ?MODULE, 'N66218', maxDistance})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66218', maxDistance}, Distance),
                    erlang:put({local, ?MODULE, 'N66218', farAllbinaryLayer}, erlang:get({local, ?MODULE, 'N66218', allBinaryLayer})),
                    case (Distance > erlang:get({This, allowedDistance})) of
                        true ->
                        throw('$break');
                        false -> ok
                    end;
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
        case (erlang:get({local, ?MODULE, 'N66218', maxDistance}) > erlang:get({This, allowedDistance})) of
            true ->
            case (erlang:get({local, ?MODULE, 'N66218', farAllbinaryLayer}) =/= erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66218', ownerLayerInterface}, (erlang:get({This, '$class'})):getOwnerLayerInterface(This)),
                case ((fun(Target_N66970) -> (erlang:get({Target_N66970, '$class'})):getXP(Target_N66970) end)(erlang:get({local, ?MODULE, 'N66218', farAllbinaryLayer})) < (fun(Target_N66986) -> (erlang:get({Target_N66986, '$class'})):getXP(Target_N66986) end)(erlang:get({local, ?MODULE, 'N66218', ownerLayerInterface}))) of
                    true ->
                    (erlang:get({This, '$class'})):processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')));
                    false ->
                    case ((fun(Target_N67010) -> (erlang:get({Target_N67010, '$class'})):getXP(Target_N67010) end)(erlang:get({local, ?MODULE, 'N66218', farAllbinaryLayer})) > (fun(Target_N67026) -> (erlang:get({Target_N67026, '$class'})):getXP(Target_N67026) end)(erlang:get({local, ?MODULE, 'N66218', ownerLayerInterface}))) of
                    true ->
                    (erlang:get({This, '$class'})):processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')));
                    false ->
                    case ((fun(Target_N67050) -> (erlang:get({Target_N67050, '$class'})):getYP(Target_N67050) end)(erlang:get({local, ?MODULE, 'N66218', farAllbinaryLayer})) > (fun(Target_N67066) -> (erlang:get({Target_N67066, '$class'})):getYP(Target_N67066) end)(erlang:get({local, ?MODULE, 'N66218', ownerLayerInterface}))) of
                    true ->
                    (erlang:get({This, '$class'})):processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')));
                    false ->
                    case ((fun(Target_N67090) -> (erlang:get({Target_N67090, '$class'})):getYP(Target_N67090) end)(erlang:get({local, ?MODULE, 'N66218', farAllbinaryLayer})) < (fun(Target_N67106) -> (erlang:get({Target_N67106, '$class'})):getYP(Target_N67106) end)(erlang:get({local, ?MODULE, 'N66218', ownerLayerInterface}))) of
                    true ->
                    (erlang:get({This, '$class'})):processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')));
                    false -> ok
                end
                end
                end
                end;
                false -> ok
            end;
            false -> ok
        end.

getXYDistance(This, AllBinaryLayer) ->
        OwnerLayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        XTotalDistance = ((((erlang:get({AllBinaryLayer, '$class'})):getXP(AllBinaryLayer) + (erlang:get({AllBinaryLayer, '$class'})):getHalfWidth(AllBinaryLayer))) - (((erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface) + (erlang:get({OwnerLayerInterface, '$class'})):getHalfWidth(OwnerLayerInterface)))),
        YTotalDistance = ((((erlang:get({AllBinaryLayer, '$class'})):getYP(AllBinaryLayer) + (erlang:get({AllBinaryLayer, '$class'})):getHalfHeight(AllBinaryLayer))) - (((erlang:get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface) + (erlang:get({OwnerLayerInterface, '$class'})):getHalfHeight(OwnerLayerInterface)))),
        MathUtil = 'MathUtil':getInstance(),
        TotalDistance = ((erlang:get({MathUtil, '$class'})):abs(MathUtil, XTotalDistance) + (erlang:get({MathUtil, '$class'})):abs(MathUtil, YTotalDistance)),
        TotalDistance.

