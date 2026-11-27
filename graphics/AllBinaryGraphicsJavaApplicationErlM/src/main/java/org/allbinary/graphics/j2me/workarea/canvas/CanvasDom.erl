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
% package org.allbinary.graphics.j2me.workarea.canvas
% import java.util.HashMap
% import org.allbinary.animation.vector.VectorCenterGenerator
% import org.allbinary.dom.DomHelper
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GraphicsStrings
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel
% import org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory
% import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface
% import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.BasicArrayList
% import org.w3c.dom.Node
% import org.w3c.dom.Document

-module('CanvasDom').
-allbinary_package('org.allbinary.graphics.j2me.workarea.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'FRAME'}, "frame"),
    erlang:put({?MODULE, 'ROTATE'}, "rotate"),
    erlang:put({?MODULE, 'SIZE'}, "size"),
    erlang:put({?MODULE, 'X'}, "X"),
    erlang:put({?MODULE, 'Y'}, "Y"),
    erlang:put({?MODULE, 'ZOOM'}, "zoom"),
    erlang:put({?MODULE, 'GRID'}, "grid"),
    erlang:put({?MODULE, 'ENABLED'}, "enabled"),
    erlang:put({?MODULE, 'POSSIBLE'}, "possible"),
    erlang:put({?MODULE, 'GRAPHICITEMS'}, "graphicItems"),
    erlang:put({?MODULE, 'REAL_SIZE'}, "realSize"),
    ok.

init_fields(This) ->
    erlang:put({This, graphicsStrings}, 'GraphicsStrings':getInstance()),
    allbinary_java:init_field(This, graphicItemHashMap, undefined),
    allbinary_java:init_field(This, angle, 0.0),
    allbinary_java:init_field(This, dimension, undefined),
    allbinary_java:init_field(This, grid, undefined),
    ok.


new(CanvasNode) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CanvasNode),
    This.

'$init'(This, CanvasNode) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(CanvasNode, 'CanvasJPanel')), '$ctor_N69021'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66642} -> apply(?MODULE, AllBinaryCtor_N66642, [This, CanvasNode]);
        false ->
    init_fields(This),
        erlang:put({This, grid}, 'Grid':new()),
        erlang:put({erlang:get({This, grid}), grid}, (fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):createXY(Target_N66708, 0, 0) end)('PointFactory':getInstance())),
        erlang:put({This, dimension}, 'IntegerDimension':new(0, 0)),
        Name = (erlang:get({CanvasNode, '$class'})):getNodeName(CanvasNode),
        case ((erlang:get({Name, '$class'})):compareTo(Name, erlang:get(allbinary_java:static_key('CanvasDom', 'FRAME'))) =:= 0) of
            true ->
            erlang:put({This, graphicItemHashMap}, (fun(Target_N66944) -> (erlang:get({Target_N66944, '$class'})):createHashMap(Target_N66944) end)('StdUtil':getInstance())),
            AngleNode = (fun(Target_N66981) -> (erlang:get({Target_N66981, '$class'})):searchNodeList(Target_N66981, erlang:get(allbinary_java:static_key(?MODULE, 'ROTATE')), (erlang:get({CanvasNode, '$class'})):getChildNodes(CanvasNode)) end)('DomHelper':getInstance()),
            AngleTextNode = (erlang:get({AngleNode, '$class'})):getFirstChild(AngleNode),
            Angle = (fun(Target_N67105) -> (erlang:get({Target_N67105, '$class'})):doubleValue(Target_N67105) end)((erlang:get({AngleTextNode, '$class'})):getNodeValue(AngleTextNode)),
            (erlang:get({This, '$class'})):setAngle(This, Angle),
            SizeNode = (fun(Target_N67193) -> (erlang:get({Target_N67193, '$class'})):searchNodeList(Target_N67193, erlang:get(allbinary_java:static_key(?MODULE, 'SIZE')), (erlang:get({CanvasNode, '$class'})):getChildNodes(CanvasNode)) end)('DomHelper':getInstance()),
            XNode = (fun(Target_N67274) -> (erlang:get({Target_N67274, '$class'})):searchNodeList(Target_N67274, erlang:get(allbinary_java:static_key(?MODULE, 'X')), (erlang:get({SizeNode, '$class'})):getChildNodes(SizeNode)) end)('DomHelper':getInstance()),
            XTextNode = (erlang:get({XNode, '$class'})):getFirstChild(XNode),
            X = (fun(Target_N67398) -> (erlang:get({Target_N67398, '$class'})):intValue(Target_N67398) end)((erlang:get({XTextNode, '$class'})):getNodeValue(XTextNode)),
            YNode = (fun(Target_N67460) -> (erlang:get({Target_N67460, '$class'})):searchNodeList(Target_N67460, erlang:get(allbinary_java:static_key(?MODULE, 'Y')), (erlang:get({SizeNode, '$class'})):getChildNodes(SizeNode)) end)('DomHelper':getInstance()),
            YTextNode = (erlang:get({YNode, '$class'})):getFirstChild(YNode),
            Y = (fun(Target_N67584) -> (erlang:get({Target_N67584, '$class'})):intValue(Target_N67584) end)((erlang:get({YTextNode, '$class'})):getNodeValue(YTextNode)),
            (erlang:get({This, '$class'})):setWorkArea(This, X, Y),
            ZoomNode = (fun(Target_N67680) -> (erlang:get({Target_N67680, '$class'})):searchNodeList(Target_N67680, erlang:get(allbinary_java:static_key(?MODULE, 'ZOOM')), (erlang:get({CanvasNode, '$class'})):getChildNodes(CanvasNode)) end)('DomHelper':getInstance()),
            ZoomTextNode = (erlang:get({ZoomNode, '$class'})):getFirstChild(ZoomNode),
            (fun(Target_N67796) -> (erlang:get({Target_N67796, '$class'})):setZoom(Target_N67796, (fun(Target_N67816) -> (erlang:get({Target_N67816, '$class'})):intValue(Target_N67816) end)((erlang:get({ZoomTextNode, '$class'})):getNodeValue(ZoomTextNode))) end)(erlang:get({This, grid})),
            GridNode = (fun(Target_N67869) -> (erlang:get({Target_N67869, '$class'})):searchNodeList(Target_N67869, erlang:get(allbinary_java:static_key(?MODULE, 'GRID')), (erlang:get({CanvasNode, '$class'})):getChildNodes(CanvasNode)) end)('DomHelper':getInstance()),
            GridSizeNode = (fun(Target_N67950) -> (erlang:get({Target_N67950, '$class'})):searchNodeList(Target_N67950, erlang:get(allbinary_java:static_key(?MODULE, 'SIZE')), (erlang:get({GridNode, '$class'})):getChildNodes(GridNode)) end)('DomHelper':getInstance()),
            GridXNode = (fun(Target_N68031) -> (erlang:get({Target_N68031, '$class'})):searchNodeList(Target_N68031, erlang:get(allbinary_java:static_key(?MODULE, 'X')), (erlang:get({GridSizeNode, '$class'})):getChildNodes(GridSizeNode)) end)('DomHelper':getInstance()),
            GridXTextNode = (erlang:get({GridXNode, '$class'})):getFirstChild(GridXNode),
            GridX = (fun(Target_N68155) -> (erlang:get({Target_N68155, '$class'})):intValue(Target_N68155) end)((erlang:get({GridXTextNode, '$class'})):getNodeValue(GridXTextNode)),
            GridYNode = (fun(Target_N68217) -> (erlang:get({Target_N68217, '$class'})):searchNodeList(Target_N68217, erlang:get(allbinary_java:static_key(?MODULE, 'Y')), (erlang:get({GridSizeNode, '$class'})):getChildNodes(GridSizeNode)) end)('DomHelper':getInstance()),
            GridYTextNode = (erlang:get({GridYNode, '$class'})):getFirstChild(GridYNode),
            GridY = (fun(Target_N68341) -> (erlang:get({Target_N68341, '$class'})):intValue(Target_N68341) end)((erlang:get({GridYTextNode, '$class'})):getNodeValue(GridYTextNode)),
            (erlang:get({This, '$class'})):setGrid(This, GridX, GridY),
            EnableNode = (fun(Target_N68437) -> (erlang:get({Target_N68437, '$class'})):searchNodeList(Target_N68437, erlang:get(allbinary_java:static_key(?MODULE, 'ENABLED')), (erlang:get({GridNode, '$class'})):getChildNodes(GridNode)) end)('DomHelper':getInstance()),
            EnableTextNode = (erlang:get({EnableNode, '$class'})):getFirstChild(EnableNode),
            (fun(Target_N68553) -> (erlang:get({Target_N68553, '$class'})):showGrid(Target_N68553, (fun(Target_N68573) -> (erlang:get({Target_N68573, '$class'})):booleanValue(Target_N68573) end)((erlang:get({EnableTextNode, '$class'})):getNodeValue(EnableTextNode))) end)(erlang:get({This, grid})),
            PossibleNode = (fun(Target_N68626) -> (erlang:get({Target_N68626, '$class'})):searchNodeList(Target_N68626, erlang:get(allbinary_java:static_key(?MODULE, 'POSSIBLE')), (erlang:get({GridNode, '$class'})):getChildNodes(GridNode)) end)('DomHelper':getInstance()),
            PossibleTextNode = (erlang:get({PossibleNode, '$class'})):getFirstChild(PossibleNode),
            erlang:put({erlang:get({This, grid}), isGridPossible}, (fun(Target_N68765) -> (erlang:get({Target_N68765, '$class'})):booleanValue(Target_N68765) end)((erlang:get({PossibleTextNode, '$class'})):getNodeValue(PossibleTextNode))),
            GraphicItemNodeList = (fun(Target_N68817) -> (erlang:get({Target_N68817, '$class'})):getChildrenWithoutTextNodes(Target_N68817, erlang:get(allbinary_java:static_key(?MODULE, 'GRAPHICITEMS')), (erlang:get({CanvasNode, '$class'})):getChildNodes(CanvasNode)) end)('DomHelper':getInstance()),
            case (GraphicItemNodeList =/= undefined) of
                true ->
                erlang:put({This, graphicItemHashMap}, (fun(Target_N68929) -> (erlang:get({Target_N68929, '$class'})):getInstance(Target_N68929, GraphicItemNodeList) end)('GraphicItemFactory':getInstance()));
                false -> ok
            end;
            false ->
            erlang:error({'Exception', allbinary_java:string_concat(["Frame Element Not Found but Found: ", Name])})
        end
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N69021'(This, CanvasJPanel) ->
    init_fields(This),
        erlang:put({This, angle}, (erlang:get({CanvasJPanel, '$class'})):getAngle(CanvasJPanel)),
        erlang:put({This, graphicItemHashMap}, (erlang:get({CanvasJPanel, '$class'})):getGraphicItemHashMap(CanvasJPanel)),
        erlang:put({This, dimension}, (erlang:get({CanvasJPanel, '$class'})):getCanvasDimension(CanvasJPanel)),
        erlang:put({This, grid}, 'Grid':new((erlang:get({CanvasJPanel, '$class'})):getGrid(CanvasJPanel))),
        erlang:put({This, angle}, (erlang:get({CanvasJPanel, '$class'})):getAngle(CanvasJPanel)).


getAngle(This) ->
        erlang:get({This, angle}).

getGraphicItemHashMap(This) ->
        erlang:get({This, graphicItemHashMap}).

setAngle(This, Angle) when is_number(Angle) ->
        erlang:put({This, angle}, Angle).

% throws Exception
setWorkArea(This, X, Y) when is_integer(X), is_integer(Y) ->
        (erlang:get({This, '$class'})):setDimension(This, 'IntegerDimension':new(X, Y)).

% throws Exception
setGrid(This, GridX, GridY) when is_integer(GridX), is_integer(GridY) ->
        erlang:put({erlang:get({This, grid}), grid}, (fun(Target_N69580) -> (erlang:get({Target_N69580, '$class'})):createXY(Target_N69580, GridX, GridY) end)('PointFactory':getInstance())).

getPointNode(This, Point, PointName) when (is_list(PointName) orelse PointName =:= undefined) ->
        Document = 'WorkAreaJPanel':getDocument(),
        PointNode = (erlang:get({Document, '$class'})):createElement(Document, PointName),
        XNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key(?MODULE, 'X'))),
        XTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, allbinary_java:to_string((erlang:get({Point, '$class'})):getX(Point))),
        (erlang:get({XNode, '$class'})):appendChild(XNode, XTextNode),
        YNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key(?MODULE, 'Y'))),
        YTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, allbinary_java:to_string((erlang:get({Point, '$class'})):getY(Point))),
        (erlang:get({YNode, '$class'})):appendChild(YNode, YTextNode),
        (erlang:get({PointNode, '$class'})):appendChild(PointNode, XNode),
        (erlang:get({PointNode, '$class'})):appendChild(PointNode, YNode),
        PointNode.

% throws Exception
toDom(This) ->
        Document = 'WorkAreaJPanel':getDocument(),
        FrameNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key(?MODULE, 'FRAME'))),
        AngleNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key(?MODULE, 'ROTATE'))),
        AngleTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, (fun(Target_N70538) -> (erlang:get({Target_N70538, '$class'})):toString(Target_N70538) end)((erlang:get({This, '$class'})):getAngle(This))),
        (erlang:get({AngleNode, '$class'})):appendChild(AngleNode, AngleTextNode),
        SizeNode = (erlang:get({This, '$class'})):getPointNode(This, (fun(Target_N70656) -> (erlang:get({Target_N70656, '$class'})):createXY(Target_N70656, (fun(Target_N70681) -> (erlang:get({Target_N70681, '$class'})):getWidth(Target_N70681) end)((erlang:get({This, '$class'})):getDimension(This)), (fun(Target_N70700) -> (erlang:get({Target_N70700, '$class'})):getHeight(Target_N70700) end)((erlang:get({This, '$class'})):getDimension(This))) end)('PointFactory':getInstance()), erlang:get(allbinary_java:static_key(?MODULE, 'SIZE'))),
        ZoomNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key(?MODULE, 'ZOOM'))),
        ZoomTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, (fun(Target_N70859) -> (erlang:get({Target_N70859, '$class'})):toString(Target_N70859) end)((fun(Target_N70879) -> (erlang:get({Target_N70879, '$class'})):getZoom(Target_N70879) end)((erlang:get({This, '$class'})):getGrid(This)))),
        (erlang:get({ZoomNode, '$class'})):appendChild(ZoomNode, ZoomTextNode),
        GridNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key(?MODULE, 'GRID'))),
        GridSizeNode = (erlang:get({This, '$class'})):getPointNode(This, erlang:get({(erlang:get({This, '$class'})):getGrid(This), grid}), erlang:get(allbinary_java:static_key(?MODULE, 'SIZE'))),
        (erlang:get({GridNode, '$class'})):appendChild(GridNode, GridSizeNode),
        EnableNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key(?MODULE, 'ENABLED'))),
        EnableTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, (fun(Target_N71242) -> (erlang:get({Target_N71242, '$class'})):toString(Target_N71242) end)((fun(Target_N71262) -> (erlang:get({Target_N71262, '$class'})):isGridOn(Target_N71262) end)((erlang:get({This, '$class'})):getGrid(This)))),
        (erlang:get({EnableNode, '$class'})):appendChild(EnableNode, EnableTextNode),
        (erlang:get({GridNode, '$class'})):appendChild(GridNode, EnableNode),
        PossibleNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key(?MODULE, 'POSSIBLE'))),
        PossibleTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, (fun(Target_N71473) -> (erlang:get({Target_N71473, '$class'})):toString(Target_N71473) end)((fun(Target_N71493) -> (erlang:get({Target_N71493, '$class'})):isGridPossible(Target_N71493) end)((erlang:get({This, '$class'})):getGrid(This)))),
        (erlang:get({PossibleNode, '$class'})):appendChild(PossibleNode, PossibleTextNode),
        (erlang:get({GridNode, '$class'})):appendChild(GridNode, PossibleNode),
        RealSizeNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('CanvasDom', 'REAL_SIZE'))),
        VectorCenterGenerator = 'VectorCenterGenerator':new(),
        (erlang:get({VectorCenterGenerator, '$class'})):calculate(VectorCenterGenerator, (erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
        WidthNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({erlang:get({This, graphicsStrings}), 'WIDTH'})),
        WidthTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, allbinary_java:to_string((erlang:get({VectorCenterGenerator, '$class'})):getWidth(VectorCenterGenerator))),
        (erlang:get({WidthNode, '$class'})):appendChild(WidthNode, WidthTextNode),
        (erlang:get({RealSizeNode, '$class'})):appendChild(RealSizeNode, WidthNode),
        HeightNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({erlang:get({This, graphicsStrings}), 'HEIGHT'})),
        HeightTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, allbinary_java:to_string((erlang:get({VectorCenterGenerator, '$class'})):getHeight(VectorCenterGenerator))),
        (erlang:get({HeightNode, '$class'})):appendChild(HeightNode, HeightTextNode),
        (erlang:get({RealSizeNode, '$class'})):appendChild(RealSizeNode, HeightNode),
        (erlang:get({FrameNode, '$class'})):appendChild(FrameNode, AngleNode),
        (erlang:get({FrameNode, '$class'})):appendChild(FrameNode, SizeNode),
        (erlang:get({FrameNode, '$class'})):appendChild(FrameNode, ZoomNode),
        (erlang:get({FrameNode, '$class'})):appendChild(FrameNode, GridNode),
        (erlang:get({FrameNode, '$class'})):appendChild(FrameNode, RealSizeNode),
        GraphicItemNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key(?MODULE, 'GRAPHICITEMS'))),
        GraphicItemArray = (fun(Target_N72449) -> (erlang:get({Target_N72449, '$class'})):toArray(Target_N72449) end)((fun(Target_N72456) -> (erlang:get({Target_N72456, '$class'})):keySet(Target_N72456) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This))),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            Item = (fun(Target_N72565) -> (erlang:get({Target_N72565, '$class'})):get(Target_N72565, array:get(Index, GraphicItemArray)) end)(erlang:get({This, graphicItemHashMap})),
            case ((erlang:get({Item, '$class'})):getName(Item) =:= 'LinesGraphicItem':getStaticName()) of
                true ->
                case (erlang:get({Item, '$class'})):isValid(Item) of
                    true ->
                    (erlang:get({GraphicItemNode, '$class'})):appendChild(GraphicItemNode, (erlang:get({Item, '$class'})):toDom(Item, This));
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (erlang:get({FrameNode, '$class'})):appendChild(FrameNode, GraphicItemNode),
        FrameNode.

getDimension(This) ->
        erlang:get({This, dimension}).

setDimension(This, Dimension) ->
        erlang:put({This, dimension}, Dimension).

getGrid(This) ->
        erlang:get({This, grid}).

