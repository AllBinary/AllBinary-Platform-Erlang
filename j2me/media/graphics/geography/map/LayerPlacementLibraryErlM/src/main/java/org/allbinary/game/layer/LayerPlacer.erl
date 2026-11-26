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
% package org.allbinary.game.layer
% import java.util.Enumeration
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.LayerInterfaceFactory
% import org.allbinary.layer.LayerInterfaceVisitor
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.EnumerationUtil

-module('LayerPlacer').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, enumerationUtil}, 'EnumerationUtil':getInstance()),
    allbinary_java:init_field(This, layerInterfaceVisitor, undefined),
    allbinary_java:init_field(This, dimension, undefined),
    ok.


new(LayerInterfaceVisitor, Dimension) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerInterfaceVisitor, Dimension),
    This.

'$init'(This, LayerInterfaceVisitor, Dimension) ->
    init_fields(This),
        erlang:put({This, layerInterfaceVisitor}, LayerInterfaceVisitor),
        erlang:put({This, dimension}, Dimension).

% throws Exception
processList(This, List) ->
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N66050', layerPlacementInterface}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66050', layerPlacementInterface}, array:get(Index, erlang:get({List, objectArray}))),
            (erlang:get({This, '$class'})):process(This, erlang:get({local, ?MODULE, 'N66050', layerPlacementInterface}))
        end, lists:seq(0, Size - 1)).

% throws Exception
process(This, LayerPlacementInterface) ->
        RelativePoint = (erlang:get({This, '$class'})):getPoint(This, LayerPlacementInterface),
        LayerInterfaceFactory = 'LayerInterfaceFactory':getInstance(),
        Hashtable = (erlang:get({LayerPlacementInterface, '$class'})):getInstance(LayerPlacementInterface),
        Enumeration = (erlang:get({Hashtable, '$class'})):keys(Hashtable),
        erlang:put({local, ?MODULE, 'N66343', point}, undefined),
        erlang:put({local, ?MODULE, 'N66343', layerHashtable}, undefined),
        erlang:put({local, ?MODULE, 'N66343', x}, 0),
        erlang:put({local, ?MODULE, 'N66343', y}, 0),
        erlang:put({local, ?MODULE, 'N66343', z}, 0),
        erlang:put({local, ?MODULE, 'N66343', layerInterface}, undefined),
        (fun Loop() -> case (fun(Target_N67157) -> (erlang:get({Target_N67157, '$class'})):hasMoreElements(Target_N67157, Enumeration) end)(erlang:get({This, enumerationUtil})) of true ->
            erlang:put({local, ?MODULE, 'N66343', point}, (fun(Target_N66775) -> (erlang:get({Target_N66775, '$class'})):nextElement(Target_N66775, Enumeration) end)(erlang:get({This, enumerationUtil}))),
            erlang:put({local, ?MODULE, 'N66343', layerHashtable}, (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get({local, ?MODULE, 'N66343', point}))),
            erlang:put({local, ?MODULE, 'N66343', x}, ((fun(Target_N66910) -> (erlang:get({Target_N66910, '$class'})):getX(Target_N66910) end)(erlang:get({local, ?MODULE, 'N66343', point})) + (erlang:get({RelativePoint, '$class'})):getX(RelativePoint))),
            erlang:put({local, ?MODULE, 'N66343', y}, ((fun(Target_N66964) -> (erlang:get({Target_N66964, '$class'})):getY(Target_N66964) end)(erlang:get({local, ?MODULE, 'N66343', point})) + (erlang:get({RelativePoint, '$class'})):getY(RelativePoint))),
            erlang:put({local, ?MODULE, 'N66343', z}, ((fun(Target_N67018) -> (erlang:get({Target_N67018, '$class'})):getZ(Target_N67018) end)(erlang:get({local, ?MODULE, 'N66343', point})) + (erlang:get({RelativePoint, '$class'})):getZ(RelativePoint))),
            erlang:put({local, ?MODULE, 'N66343', layerInterface}, (erlang:get({LayerInterfaceFactory, '$class'})):getNexInstance(LayerInterfaceFactory, erlang:get({local, ?MODULE, 'N66343', layerHashtable}), erlang:get({local, ?MODULE, 'N66343', x}), erlang:get({local, ?MODULE, 'N66343', y}), erlang:get({local, ?MODULE, 'N66343', z}))),
            (fun(Target_N67124) -> (erlang:get({Target_N67124, '$class'})):visit(Target_N67124, erlang:get({local, ?MODULE, 'N66343', layerInterface})) end)(erlang:get({This, layerInterfaceVisitor})),
            Loop();
        false -> ok end end)().

% throws Exception
getPoint(This, LayerPlacementInterface) ->
        try
        PointFactory = 'PointFactory':getInstance(),
        LayerPlacementType = (erlang:get({LayerPlacementInterface, '$class'})):getLayerType(LayerPlacementInterface),
        case (LayerPlacementType =:= erlang:get({'LayerPlacementTypeFactory':getInstance(), 'MAP'})) of
            true ->
            erlang:put({local, ?MODULE, 'N67243', width}, (erlang:get({LayerPlacementInterface, '$class'})):getWidth(LayerPlacementInterface)),
            erlang:put({local, ?MODULE, 'N67243', height}, (erlang:get({LayerPlacementInterface, '$class'})):getHeight(LayerPlacementInterface)),
            erlang:put({local, ?MODULE, 'N67243', x}, (allbinary_java:divide((((fun(Target_N67851) -> (erlang:get({Target_N67851, '$class'})):getX(Target_N67851) end)(erlang:get({This, dimension})) - erlang:get({local, ?MODULE, 'N67243', width}))), 2))),
            erlang:put({local, ?MODULE, 'N67243', y}, (allbinary_java:divide((((fun(Target_N67930) -> (erlang:get({Target_N67930, '$class'})):getY(Target_N67930) end)(erlang:get({This, dimension})) - erlang:get({local, ?MODULE, 'N67243', height}))), 2))),
            throw({'$return', (erlang:get({PointFactory, '$class'})):createXY(PointFactory, erlang:get({local, ?MODULE, 'N67243', x}), erlang:get({local, ?MODULE, 'N67243', y}))});
            false ->
            case (LayerPlacementType =:= erlang:get({'LayerPlacementTypeFactory':getInstance(), 'UP'})) of
            true ->
            erlang:put({local, ?MODULE, 'N67243', width}, (erlang:get({LayerPlacementInterface, '$class'})):getWidth(LayerPlacementInterface)),
            erlang:put({local, ?MODULE, 'N67243', height}, (erlang:get({LayerPlacementInterface, '$class'})):getHeight(LayerPlacementInterface)),
            erlang:put({local, ?MODULE, 'N67243', x}, (allbinary_java:divide((((fun(Target_N67590) -> (erlang:get({Target_N67590, '$class'})):getX(Target_N67590) end)(erlang:get({This, dimension})) - erlang:get({local, ?MODULE, 'N67243', width}))), 2))),
            erlang:put({local, ?MODULE, 'N67243', y}, (-erlang:get({local, ?MODULE, 'N67243', height}))),
            throw({'$return', (erlang:get({PointFactory, '$class'})):createXY(PointFactory, erlang:get({local, ?MODULE, 'N67243', x}), erlang:get({local, ?MODULE, 'N67243', y}))});
            false ->
            erlang:error({'Exception', "PlacementType Not Recognized"})
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

