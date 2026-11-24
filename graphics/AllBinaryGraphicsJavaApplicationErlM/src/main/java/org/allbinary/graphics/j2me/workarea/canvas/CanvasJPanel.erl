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
% import java.awt.Color
% import java.awt.Dimension
% import java.awt.Graphics
% import java.util.HashMap
% import javax.swing.tree.DefaultMutableTreeNode
% import javax.swing.tree.MutableTreeNode
% import org.allbinary.animation.VectorExplosionGenerator
% import org.allbinary.animation.VectorMirrorGenerator
% import org.allbinary.animation.vector.VectorCenterGenerator
% import org.allbinary.game.input.GameInputStrings
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.j2me.GraphicsException
% import org.allbinary.graphics.j2me.StatusFactory
% import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel
% import org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory
% import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface
% import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem
% import org.allbinary.graphics.j2me.workarea.tools.MouseStrings
% import org.allbinary.graphics.j2me.workarea.tools.Points
% import org.allbinary.graphics.j2me.workarea.tools.ToolFactory
% import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent
% import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventListener
% import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService
% import org.allbinary.graphics.pipeline.RandomRotationFactory
% import org.allbinary.log.LOGGING
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.GuiLog
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.math.PositionStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.w3c.dom.Node
% import java.awt.GridLayout
% import java.awt.event.KeyEvent
% import java.awt.event.KeyListener
% import java.awt.event.MouseEvent
% import java.awt.event.MouseListener
% import java.awt.event.MouseMotionListener
% import javax.swing.JPanel

-module('CanvasJPanel').
-allbinary_package('org.allbinary.graphics.j2me.workarea.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MouseListener
% implements MouseMotionListener
% implements KeyListener
% implements MyGraphicItemEventListener
-allbinary_super(['JPanel']).
-allbinary_implements(['MouseListener', 'MouseMotionListener', 'KeyListener', 'MyGraphicItemEventListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

static_init() ->
    put({?MODULE, frame}, 0),
    put({?MODULE, gridColor}, 'Color':new((fun(Target_N67343) -> (get({Target_N67343, '$class'})):intValue(Target_N67343) end)(get({'BasicColorFactory':getInstance(), 'WHITE'})))),
    put({?MODULE, backgroundColor}, 'Color':new((fun(Target_N67428) -> (get({Target_N67428, '$class'})):intValue(Target_N67428) end)(get({'BasicColorFactory':getInstance(), 'CLEAR_COLOR'})))),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, guiLog}, 'GuiLog':getInstance()),
    put({This, gameInputStrings}, 'GameInputStrings':getInstance()),
    put({This, selectedTool}, undefined),
    allbinary_java:init_field(This, graphicItemHashMap, undefined),
    allbinary_java:init_field(This, canvasDimension, undefined),
    put({This, angle}, 0.0),
    allbinary_java:init_field(This, canvasTreeNode, undefined),
    allbinary_java:init_field(This, frameLabel, undefined),
    allbinary_java:init_field(This, workAreaJTreeJPanel, undefined),
    allbinary_java:init_field(This, grid, undefined),
    ok.


new(WorkAreaJTreeJPanel, Dimension, X, Y) when is_integer(X), is_integer(Y) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, WorkAreaJTreeJPanel, Dimension, X, Y),
    This.

'$init'(This, WorkAreaJTreeJPanel, Dimension, X, Y) when is_integer(X), is_integer(Y) ->
    'JPanel':'$init'(This),
    init_fields(This),
        put({This, grid}, 'Grid':new()),
        try
            put({This, workAreaJTreeJPanel}, WorkAreaJTreeJPanel),
            (get({This, '$class'})):initComponents(This),
            (get({This, '$class'})):initMyComponents(This),
            (get({This, '$class'})):setSize(This, Dimension),
            (get({This, '$class'})):setCanvasSize(This, X, Y)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(get(allbinary_java:static_key('LOGGING', 'GRAPHICSCREATION'))) of
                true ->
                (get({get({This, guiLog}), '$class'})):put(get({This, guiLog}), "Constructor Error", This, "contructor", E);
                false -> ok
            end
        end.

new(WorkAreaJTreeJPanel, Dimension, CanvasDom) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, WorkAreaJTreeJPanel, Dimension, CanvasDom),
    This.

'$init'(This, WorkAreaJTreeJPanel, Dimension, CanvasDom) ->
    'JPanel':'$init'(This),
    init_fields(This),
        put({This, grid}, 'Grid':new((get({CanvasDom, '$class'})):getGrid(CanvasDom))),
        try
            put({This, workAreaJTreeJPanel}, WorkAreaJTreeJPanel),
            (get({This, '$class'})):initComponents(This),
            (get({This, '$class'})):initMyComponents(This),
            (get({This, '$class'})):setSize(This, Dimension),
            (get({This, '$class'})):setCanvasSize(This, (fun(Target_N68045) -> (get({Target_N68045, '$class'})):getWidth(Target_N68045) end)((get({CanvasDom, '$class'})):getDimension(CanvasDom)), (fun(Target_N68069) -> (get({Target_N68069, '$class'})):getHeight(Target_N68069) end)((get({CanvasDom, '$class'})):getDimension(CanvasDom))),
            put({This, graphicItemHashMap}, (get({CanvasDom, '$class'})):getGraphicItemHashMap(CanvasDom)),
            GraphicItemArray = (fun(Target_N68150) -> (get({Target_N68150, '$class'})):toArray(Target_N68150) end)((get({get({This, graphicItemHashMap}), '$class'})):keySet(get({This, graphicItemHashMap}))),
            Size = array:size(GraphicItemArray),
            lists:foreach(fun(Index) ->
                GraphicItemTreeNode = array:get(Index, GraphicItemArray),
                (get({get({This, canvasTreeNode}), '$class'})):add(get({This, canvasTreeNode}), GraphicItemTreeNode)
            end, lists:seq(0, Size - 1)),
            (get({This, '$class'})):repaint(This),
            (get({This, '$class'})):setAngle(This, (get({CanvasDom, '$class'})):getAngle(CanvasDom)),
            (get({get({This, workAreaJTreeJPanel}), '$class'})):updateTree(get({This, workAreaJTreeJPanel})),
            (get({get({This, workAreaJTreeJPanel}), '$class'})):expand(get({This, workAreaJTreeJPanel})),
            (get({get({This, workAreaJTreeJPanel}), '$class'})):repaint(get({This, workAreaJTreeJPanel}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(get(allbinary_java:static_key('LOGGING', 'GRAPHICSCREATION'))) of
                true ->
                (get({get({This, guiLog}), '$class'})):put(get({This, guiLog}), "Constructor Error", This, "contructor", E);
                false -> ok
            end
        end.

% throws Exception
initMyComponents(This) ->
        put({This, frameLabel}, 'CanvasTreeLabel':new(allbinary_java:string_concat(["FrameLabel", (fun(Target_N68769) -> (get({Target_N68769, '$class'})):toString(Target_N68769) end)(get(allbinary_java:static_key('CanvasJPanel', frame)))]))),
        put({This, canvasTreeNode}, 'DefaultMutableTreeNode':new(get({This, frameLabel}))),
        put(allbinary_java:static_key('CanvasJPanel', frame), get(allbinary_java:static_key('CanvasJPanel', frame)) + 1),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):add(get({This, workAreaJTreeJPanel}), (get({This, '$class'})):getTreeNode(This)),
        put({This, graphicItemHashMap}, (fun(Target_N68939) -> (get({Target_N68939, '$class'})):createHashMap(Target_N68939) end)('StdUtil':getInstance())),
        put({get({This, grid}), grid}, (fun(Target_N68991) -> (get({Target_N68991, '$class'})):createXY(Target_N68991, 0, 0) end)('PointFactory':getInstance())),
        (get({This, '$class'})):setCanvasDimension(This, 'IntegerDimension':new(0, 0)),
        put({This, selectedTool}, undefined),
        (get({This, '$class'})):addKeyListener(This, This),
        (get({This, '$class'})):addMouseListener(This, This),
        (get({This, '$class'})):addMouseMotionListener(This, This),
        'MyGraphicItemEventService':addListener(This).

getTreeNode(This) ->
        get({This, canvasTreeNode}).

initComponents(This) ->
        (get({This, '$class'})):setLayout(This, 'GridLayout':new(1, 1)).

% throws Exception
setCanvasSize(This, X, Y) when is_integer(X), is_integer(Y) ->
        put({get({This, grid}), isGridPossible}, true),
        case (X =< 0) of
            true ->
            put({get({This, grid}), isGridPossible}, false),
            erlang:error({'GraphicsException', allbinary_java:string_concat(["X Size Error: ", X]), This, "setWorkAreaSize"});
            false -> ok
        end,
        case (Y =< 0) of
            true ->
            put({get({This, grid}), isGridPossible}, false),
            erlang:error({'GraphicsException', allbinary_java:string_concat(["Y Size Error: ", Y]), This, "setWorkAreaSize"});
            false -> ok
        end,
        case (X > (get({This, '$class'})):getWidth(This)) of
            true ->
            put({get({This, grid}), isGridPossible}, false);
            false -> ok
        end,
        case (Y > (get({This, '$class'})):getHeight(This)) of
            true ->
            put({get({This, grid}), isGridPossible}, false);
            false -> ok
        end,
        (get({This, '$class'})):setCanvasDimension(This, 'IntegerDimension':new(X, Y)),
        put({get({This, grid}), isChanged}, true);
setCanvasSize(This, Argument1, Argument2) ->
    'JPanel':setCanvasSize(This, Argument1, Argument2).

setGrid(This, Point) ->
        (get({This, '$class'})):setGrid(This, (get({Point, '$class'})):getX(Point), (get({Point, '$class'})):getY(Point)).

setGrid(This, XSize, YSize) when is_integer(XSize), is_integer(YSize) ->
        try
            case ((XSize >= ((fun(Target_N69983) -> (get({Target_N69983, '$class'})):getWidth(Target_N69983) end)((get({This, '$class'})):getCanvasDimension(This)) / 2)) orelse (XSize < 1)) of
                true ->
                erlang:error({'GraphicsException', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["X Size Error: ", XSize]), " WorkArea X: "]), (fun(Target_N70074) -> (get({Target_N70074, '$class'})):getWidth(Target_N70074) end)((get({This, '$class'})):getCanvasDimension(This))]), This, "setGrid"});
                false -> ok
            end,
            case ((YSize >= ((fun(Target_N70127) -> (get({Target_N70127, '$class'})):getHeight(Target_N70127) end)((get({This, '$class'})):getCanvasDimension(This)) / 2)) orelse (YSize < 1)) of
                true ->
                erlang:error({'GraphicsException', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Y Size Error", YSize]), " WorkArea Y: "]), (fun(Target_N70218) -> (get({Target_N70218, '$class'})):getHeight(Target_N70218) end)((get({This, '$class'})):getCanvasDimension(This))]), This, "setGrid"});
                false -> ok
            end,
            put({get({This, grid}), grid}, (fun(Target_N70274) -> (get({Target_N70274, '$class'})):createXY(Target_N70274, XSize, YSize) end)('PointFactory':getInstance())),
            put({get({This, grid}), isChanged}, true)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end;
setGrid(This, Argument1, Argument2) ->
    'JPanel':setGrid(This, Argument1, Argument2).

% throws Exception
setDefaultGrid(This) ->
        XPixelsPerWorkAreaPixel = ((get({This, '$class'})):getWidth(This) / (fun(Target_N70465) -> (get({Target_N70465, '$class'})):getWidth(Target_N70465) end)((get({This, '$class'})):getCanvasDimension(This))),
        YPixelsPerWorkAreaPixel = ((get({This, '$class'})):getHeight(This) / (fun(Target_N70523) -> (get({Target_N70523, '$class'})):getHeight(Target_N70523) end)((get({This, '$class'})):getCanvasDimension(This))),
        (get({This, '$class'})):setGrid(This, 1, 1),
        put({get({This, grid}), isChanged}, true).

getAngle(This) ->
        get({This, angle}).

setAngle(This, Angle) when is_number(Angle) ->
        put({This, angle}, Angle);
setAngle(This, Argument1) ->
    'JPanel':setAngle(This, Argument1).

addAngle(This, Angle) when is_number(Angle) ->
        (get({This, '$class'})):setAngle(This, (get({This, angle}) + Angle));
addAngle(This, Argument1) ->
    'JPanel':addAngle(This, Argument1).

explodeAll(This) ->
        NewPoints = 'BasicArrayListD':new(),
        GraphicItemArray = (fun(Target_N70907) -> (get({Target_N70907, '$class'})):toArray(Target_N70907) end)((fun(Target_N70914) -> (get({Target_N70914, '$class'})):keySet(Target_N70914) end)((get({This, '$class'})):getGraphicItemHashMap(This))),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            GraphicItemNode = array:get(Index, GraphicItemArray),
            GraphicItem = (fun(Target_N71082) -> (get({Target_N71082, '$class'})):get(Target_N71082, GraphicItemNode) end)((get({This, '$class'})):getGraphicItemHashMap(This)),
            case ((get({GraphicItem, '$class'})):getName(GraphicItem) =:= 'LinesGraphicItem':getStaticName()) of
                true ->
                (fun Loop() -> case ((fun(Target_N71549) -> (get({Target_N71549, '$class'})):getSize(Target_N71549) end)((get({GraphicItem, '$class'})):getPointsInterface(GraphicItem)) > 2) of true ->
                    put({local, newGraphicItem}, (fun(Target_N71201) -> (get({Target_N71201, '$class'})):getInstance(Target_N71201, This) end)((fun(Target_N71208) -> (get({Target_N71208, '$class'})):getInstance(Target_N71208, (get({GraphicItem, '$class'})):getName(GraphicItem)) end)('GraphicItemFactory':getInstance()))),
                    PointOne = 'GPoint':getInstance((get({GraphicItem, '$class'})):removePoint(GraphicItem)),
                    PointTwo = 'GPoint':getInstance((get({GraphicItem, '$class'})):removePoint(GraphicItem)),
                    case ((PointOne =/= undefined) andalso (PointTwo =/= undefined)) of
                        true ->
                        (get({get({local, newGraphicItem}), '$class'})):addPoint(get({local, newGraphicItem}), PointOne),
                        (get({get({local, newGraphicItem}), '$class'})):addPoint(get({local, newGraphicItem}), PointTwo);
                        false -> ok
                    end,
                    (get({NewPoints, '$class'})):add(NewPoints, get({local, newGraphicItem})),
                    Loop();
                false -> ok end end)();
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        Size2 = (get({NewPoints, '$class'})):size(NewPoints),
        lists:foreach(fun(Index) ->
            put({local, newGraphicItem}, (get({NewPoints, '$class'})):get(NewPoints, Index)),
            (get({get({This, canvasTreeNode}), '$class'})):add(get({This, canvasTreeNode}), (get({get({local, newGraphicItem}), '$class'})):getTreeNode(get({local, newGraphicItem}))),
            (fun(Target_N71813) -> (get({Target_N71813, '$class'})):put(Target_N71813, (get({get({local, newGraphicItem}), '$class'})):getTreeNode(get({local, newGraphicItem})), get({local, newGraphicItem})) end)((get({This, '$class'})):getGraphicItemHashMap(This))
        end, lists:seq(0, Size2 - 1)),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):updateTree(get({This, workAreaJTreeJPanel})),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):expand(get({This, workAreaJTreeJPanel})),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):repaint(get({This, workAreaJTreeJPanel})).

% throws Exception
explode(This, HowMuch, ExplosionType) when is_integer(HowMuch), is_integer(ExplosionType) ->
        GraphicItemArray = (fun(Target_N72042) -> (get({Target_N72042, '$class'})):toArray(Target_N72042) end)((fun(Target_N72049) -> (get({Target_N72049, '$class'})):keySet(Target_N72049) end)((get({This, '$class'})):getGraphicItemHashMap(This))),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            Item = (fun(Target_N72162) -> (get({Target_N72162, '$class'})):get(Target_N72162, array:get(Index, GraphicItemArray)) end)((get({This, '$class'})):getGraphicItemHashMap(This)),
            BasicArrayList = (fun(Target_N72240) -> (get({Target_N72240, '$class'})):createList(Target_N72240, (fun(Target_N72265) -> (get({Target_N72265, '$class'})):getPoints(Target_N72265) end)((get({Item, '$class'})):getPointsInterface(Item)), HowMuch, get({'VectorExplosionGenerator':getInstance(), 'RANDOM'})) end)('VectorExplosionGenerator':getInstance()),
            NewPoints = 'Points':new(),
            (get({NewPoints, '$class'})):addPoints(NewPoints, BasicArrayList),
            (get({Item, '$class'})):setPointsInterface(Item, NewPoints),
            AngleDelta = (fun(Target_N72451) -> (get({Target_N72451, '$class'})):getNextRandomAngle(Target_N72451, HowMuch) end)('RandomRotationFactory':getInstance()),
            (get({Item, '$class'})):setAngle(Item, AngleDelta)
        end, lists:seq(0, Size - 1)),
        (get({This, '$class'})):repaint(This);
explode(This, Argument1, Argument2) ->
    'JPanel':explode(This, Argument1, Argument2).

% throws Exception
mirror(This) ->
        Width = (fun(Target_N72690) -> (get({Target_N72690, '$class'})):getWidth(Target_N72690) end)((get({This, '$class'})):getCanvasDimension(This)),
        GraphicItemArray = (fun(Target_N72739) -> (get({Target_N72739, '$class'})):toArray(Target_N72739) end)((fun(Target_N72746) -> (get({Target_N72746, '$class'})):keySet(Target_N72746) end)((get({This, '$class'})):getGraphicItemHashMap(This))),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            Item = (fun(Target_N72859) -> (get({Target_N72859, '$class'})):get(Target_N72859, array:get(Index, GraphicItemArray)) end)((get({This, '$class'})):getGraphicItemHashMap(This)),
            BasicArrayList = (fun(Target_N72937) -> (get({Target_N72937, '$class'})):getInstance(Target_N72937, (fun(Target_N72962) -> (get({Target_N72962, '$class'})):getPoints(Target_N72962) end)((get({Item, '$class'})):getPointsInterface(Item)), Width) end)('VectorMirrorGenerator':getInstance()),
            NewPoints = 'Points':new(),
            (get({NewPoints, '$class'})):addPoints(NewPoints, BasicArrayList),
            (get({Item, '$class'})):setPointsInterface(Item, NewPoints)
        end, lists:seq(0, Size - 1)),
        (get({This, '$class'})):repaint(This).

% throws Exception
center(This) ->
        (fun(Target_N73233) -> (get({Target_N73233, '$class'})):transform(Target_N73233, (get({This, '$class'})):getGraphicItemHashMap(This)) end)('VectorCenterGenerator':new()),
        (get({This, '$class'})):repaint(This).

setNewTool(This) ->
        try
            (fun(Target_N73330) -> (get({Target_N73330, '$class'})):setStatus(Target_N73330, "Tool Selected") end)('StatusFactory':getInstance()),
            put({This, selectedTool}, (fun(Target_N73380) -> (get({Target_N73380, '$class'})):getInstance(Target_N73380, This) end)((fun(Target_N73387) -> (get({Target_N73387, '$class'})):getSelectedToolFactory(Target_N73387) end)('ToolFactory':getInstance()))),
            NewNode = (get({get({This, selectedTool}), '$class'})):getTreeNode(get({This, selectedTool})),
            (fun(Target_N73477) -> (get({Target_N73477, '$class'})):put(Target_N73477, NewNode, get({This, selectedTool})) end)((get({This, '$class'})):getGraphicItemHashMap(This)),
            (get({get({This, canvasTreeNode}), '$class'})):add(get({This, canvasTreeNode}), NewNode),
            case ((get({This, '$class'})):getSelectedTool(This) =:= undefined) of
                true ->
                erlang:error({'GraphicsException', "No Tool Selected", This, "setSelectedTool"});
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end.

% throws Exception
duplicateGraphicItem(This, GraphicItem) ->
        GraphicItemClone = (get({GraphicItem, '$class'})):duplicate(GraphicItem),
        (fun(Target_N73722) -> (get({Target_N73722, '$class'})):put(Target_N73722, (get({GraphicItemClone, '$class'})):getTreeNode(GraphicItemClone), GraphicItemClone) end)((get({This, '$class'})):getGraphicItemHashMap(This)),
        (get({get({This, canvasTreeNode}), '$class'})):add(get({This, canvasTreeNode}), (get({GraphicItemClone, '$class'})):getTreeNode(GraphicItemClone)).

% throws Exception
duplicateGraphicItemHashMap(This, HashMap) ->
        MutableTreeNodeArray = (fun(Target_N73885) -> (get({Target_N73885, '$class'})):toArray(Target_N73885) end)((get({HashMap, '$class'})):keySet(HashMap)),
        Size = array:size(MutableTreeNodeArray),
        lists:foreach(fun(Index) ->
            TreeNode = array:get(Index, MutableTreeNodeArray),
            GraphicItem = (get({HashMap, '$class'})):get(HashMap, TreeNode),
            (get({This, '$class'})):duplicateGraphicItem(This, GraphicItem)
        end, lists:seq(0, Size - 1)).

getGraphicItemHashMap(This) ->
        get({This, graphicItemHashMap}).

getXPixelsPerWorkAreaPixel(This) ->
        try
        X = (((fun(Target_N74321) -> (get({Target_N74321, '$class'})):getX(Target_N74321) end)(get({(get({This, '$class'})):getGrid(This), grid})) * (((get({This, '$class'})):getWidth(This) - 10))) / (fun(Target_N74373) -> (get({Target_N74373, '$class'})):getWidth(Target_N74373) end)((get({This, '$class'})):getCanvasDimension(This))),
        case ((fun(Target_N74416) -> (get({Target_N74416, '$class'})):getZoom(Target_N74416) end)((get({This, '$class'})):getGrid(This)) =:= 1) of
            true ->
            throw({'$return', 1});
            false ->
            throw({'$return', X})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getYPixelsPerWorkAreaPixel(This) ->
        try
        Y = (((fun(Target_N74520) -> (get({Target_N74520, '$class'})):getY(Target_N74520) end)(get({(get({This, '$class'})):getGrid(This), grid})) * (((get({This, '$class'})):getHeight(This) - 10))) / (fun(Target_N74572) -> (get({Target_N74572, '$class'})):getHeight(Target_N74572) end)((get({This, '$class'})):getCanvasDimension(This))),
        case ((fun(Target_N74611) -> (get({Target_N74611, '$class'})):getZoom(Target_N74611) end)((get({This, '$class'})):getGrid(This)) =:= 1) of
            true ->
            throw({'$return', 1});
            false ->
            throw({'$return', Y})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getSelectedTool(This) ->
        get({This, selectedTool}).

drawItems(This, Graphics) ->
        AngleDouble = get({This, angle}),
        GraphicItemArray = (fun(Target_N74812) -> (get({Target_N74812, '$class'})):toArray(Target_N74812) end)((fun(Target_N74819) -> (get({Target_N74819, '$class'})):keySet(Target_N74819) end)((get({This, '$class'})):getGraphicItemHashMap(This))),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            Item = (fun(Target_N74932) -> (get({Target_N74932, '$class'})):get(Target_N74932, array:get(Index, GraphicItemArray)) end)((get({This, '$class'})):getGraphicItemHashMap(This)),
            (get({Item, '$class'})):paint(Item, Graphics, AngleDouble, (get({This, '$class'})):getCanvasDimension(This), (get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (get({This, '$class'})):getYPixelsPerWorkAreaPixel(This))
        end, lists:seq(0, Size - 1)).

drawGrid(This, Graphics) ->
        XAdjust = ((((get({This, '$class'})):getWidth(This) rem (get({This, '$class'})):getXPixelsPerWorkAreaPixel(This))) / 2),
        YAdjust = ((((get({This, '$class'})):getHeight(This) rem (get({This, '$class'})):getYPixelsPerWorkAreaPixel(This))) / 2),
        XLeft = XAdjust,
        YUpper = YAdjust,
        XRight = ((get({This, '$class'})):getWidth(This) - XAdjust),
        YLower = ((get({This, '$class'})):getHeight(This) - YAdjust),
        (get({Graphics, '$class'})):setColor(Graphics, get(allbinary_java:static_key('CanvasJPanel', gridColor))),
        lists:foreach(fun(Value) ->
            (get({Graphics, '$class'})):drawLine(Graphics, XLeft, Value, XRight, Value)
        end, lists:seq(YAdjust, ((get({This, '$class'})):getHeight(This) - YAdjust), (get({This, '$class'})):getYPixelsPerWorkAreaPixel(This))),
        lists:foreach(fun(Value) ->
            (get({Graphics, '$class'})):drawLine(Graphics, Value, YUpper, Value, YLower)
        end, lists:seq(XAdjust, ((get({This, '$class'})):getWidth(This) - XAdjust), (get({This, '$class'})):getYPixelsPerWorkAreaPixel(This))).

paint(This, Graphics) ->
        try
            case get({(get({This, '$class'})):getGrid(This), isChanged}) of
                true ->
                (get({Graphics, '$class'})):setColor(Graphics, get(allbinary_java:static_key('CanvasJPanel', backgroundColor))),
                (get({Graphics, '$class'})):fillRect(Graphics, 0, 0, (get({This, '$class'})):getWidth(This), (get({This, '$class'})):getHeight(This)),
                case ((((fun(Target_N76004) -> (get({Target_N76004, '$class'})):getZoom(Target_N76004) end)((get({This, '$class'})):getGrid(This)) > 2) andalso get({(get({This, '$class'})):getGrid(This), isGridOn})) andalso get({(get({This, '$class'})):getGrid(This), isGridPossible})) of
                    true ->
                    (get({This, '$class'})):setDefaultGrid(This),
                    (get({This, '$class'})):drawGrid(This, Graphics);
                    false -> ok
                end,
                (get({This, '$class'})):drawItems(This, Graphics),
                (get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N76167) -> (get({Target_N76167, '$class'})):toString(Target_N76167) end)((get({This, '$class'})):getAngle(This)), ((get({This, '$class'})):getWidth(This) - 75), ((get({This, '$class'})):getHeight(This) - 15)),
                put({get({This, grid}), isChanged}, false);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end.

repaint(This) ->
        case (get({This, grid}) =/= undefined) of
            true ->
            put({get({This, grid}), isChanged}, true);
            false -> ok
        end,
        'JPanel':repaint(This).

% throws Exception
toDom(This) ->
        (fun(Target_N76459) -> (get({Target_N76459, '$class'})):toDom(Target_N76459) end)('CanvasDom':new(This)).

changed(This) ->
        put({get({This, grid}), isChanged}, true).

mouseClicked(This, MouseEvent) ->
        (fun(Target_N76587) -> (get({Target_N76587, '$class'})):setStatusNoLog(Target_N76587, (get({'MouseStrings':getInstance(), 'MOUSE_CLICKED_LABEL'}) + (get({This, '$class'})):logMouseEvent(This, MouseEvent))) end)('StatusFactory':getInstance()),
        case (((get({This, '$class'})):getSelectedTool(This) =/= undefined) andalso (fun(Target_N76692) -> (get({Target_N76692, '$class'})):isActive(Target_N76692) end)((get({This, '$class'})):getSelectedTool(This))) of
            true ->
            put({local, graphicItem}, (get({This, '$class'})):getSelectedTool(This)),
            (get({get({local, graphicItem}), '$class'})):mouseClicked(get({local, graphicItem}), MouseEvent, (get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (get({This, '$class'})):getYPixelsPerWorkAreaPixel(This));
            false ->
            (get({This, '$class'})):setNewTool(This),
            put({local, graphicItem}, (get({This, '$class'})):getSelectedTool(This)),
            case (get({local, graphicItem}) =/= undefined) of
                true ->
                (get({get({local, graphicItem}), '$class'})):mouseClicked(get({local, graphicItem}), MouseEvent, (get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (get({This, '$class'})):getYPixelsPerWorkAreaPixel(This));
                false -> ok
            end
        end,
        put({get({This, grid}), isChanged}, true),
        (get({This, '$class'})):repaint(This),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):updateTree(get({This, workAreaJTreeJPanel})),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):expand(get({This, workAreaJTreeJPanel})),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):repaint(get({This, workAreaJTreeJPanel})).

mouseEntered(This, MouseEvent) ->
        (fun(Target_N77127) -> (get({Target_N77127, '$class'})):setStatusNoLog(Target_N77127, (get({This, '$class'})):logMouseEvent(This, MouseEvent)) end)('StatusFactory':getInstance()).

mouseExited(This, MouseEvent) ->
        (fun(Target_N77225) -> (get({Target_N77225, '$class'})):setStatusNoLog(Target_N77225, (get({This, '$class'})):logMouseEvent(This, MouseEvent)) end)('StatusFactory':getInstance()).

mousePressed(This, MouseEvent) ->
        (fun(Target_N77323) -> (get({Target_N77323, '$class'})):setStatusNoLog(Target_N77323, (get({'MouseStrings':getInstance(), 'MOUSE_PRESSED_LABEL'}) + (get({This, '$class'})):logMouseEvent(This, MouseEvent))) end)('StatusFactory':getInstance()),
        case ((get({This, '$class'})):getSelectedTool(This) =/= undefined) of
            true ->
            GraphicItem = (get({This, '$class'})):getSelectedTool(This),
            (get({GraphicItem, '$class'})):mousePressed(GraphicItem, MouseEvent, (get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (get({This, '$class'})):getYPixelsPerWorkAreaPixel(This));
            false -> ok
        end,
        (get({This, '$class'})):requestFocus(This),
        put({get({This, grid}), isChanged}, true),
        (get({This, '$class'})):repaint(This).

mouseReleased(This, MouseEvent) ->
        (fun(Target_N77637) -> (get({Target_N77637, '$class'})):setStatusNoLog(Target_N77637, (get({'MouseStrings':getInstance(), 'MOUSE_RELEASED_LABEL'}) + (get({This, '$class'})):logMouseEvent(This, MouseEvent))) end)('StatusFactory':getInstance()),
        GraphicItem = (get({This, '$class'})):getSelectedTool(This),
        case (GraphicItem =/= undefined) of
            true ->
            (get({GraphicItem, '$class'})):mouseReleased(GraphicItem, MouseEvent, (get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (get({This, '$class'})):getYPixelsPerWorkAreaPixel(This));
            false -> ok
        end,
        (get({This, '$class'})):requestFocus(This),
        put({get({This, grid}), isChanged}, true),
        (get({This, '$class'})):repaint(This).

mouseDragged(This, MouseEvent) ->
        (fun(Target_N77948) -> (get({Target_N77948, '$class'})):setStatusNoLog(Target_N77948, (get({'MouseStrings':getInstance(), 'MOUSE_DRAGGED_LABEL'}) + (get({This, '$class'})):logMouseEvent(This, MouseEvent))) end)('StatusFactory':getInstance()),
        GraphicItem = (get({This, '$class'})):getSelectedTool(This),
        case (GraphicItem =/= undefined) of
            true ->
            (get({GraphicItem, '$class'})):mouseDragged(GraphicItem, MouseEvent, (get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (get({This, '$class'})):getYPixelsPerWorkAreaPixel(This));
            false -> ok
        end,
        (get({This, '$class'})):requestFocus(This),
        put({get({This, grid}), isChanged}, true),
        (get({This, '$class'})):repaint(This).

mouseMoved(This, MouseEvent) ->
        (fun(Target_N78259) -> (get({Target_N78259, '$class'})):setStatusNoLog(Target_N78259, (get({'MouseStrings':getInstance(), 'MOUSE_MOVED_LABEL'}) + (get({This, '$class'})):logMouseEvent(This, MouseEvent))) end)('StatusFactory':getInstance()),
        case (((get({This, '$class'})):getSelectedTool(This) =/= undefined) andalso (fun(Target_N78364) -> (get({Target_N78364, '$class'})):isActive(Target_N78364) end)((get({This, '$class'})):getSelectedTool(This))) of
            true ->
            GraphicItem = (get({This, '$class'})):getSelectedTool(This),
            (get({GraphicItem, '$class'})):mouseMoved(GraphicItem, MouseEvent, (get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (get({This, '$class'})):getYPixelsPerWorkAreaPixel(This));
            false -> ok
        end,
        (get({This, '$class'})):requestFocus(This),
        put({get({This, grid}), isChanged}, true),
        (get({This, '$class'})):repaint(This).

logMouseEvent(This, MouseEvent) ->
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'PositionStrings':getInstance(), 'X_LABEL'})),
        (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(((get({MouseEvent, '$class'})):getX(MouseEvent) / (get({This, '$class'})):getXPixelsPerWorkAreaPixel(This)))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'CommonSeps':getInstance(), 'SPACE'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'PositionStrings':getInstance(), 'Y_LABEL'})),
        (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(((get({MouseEvent, '$class'})):getY(MouseEvent) / (get({This, '$class'})):getYPixelsPerWorkAreaPixel(This)))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

keyPressed(This, KeyEvent) ->
        (fun(Target_N78967) -> (get({Target_N78967, '$class'})):setStatus(Target_N78967, "Key Pressed") end)('StatusFactory':getInstance()),
        try
            GraphicItemArray = (fun(Target_N79025) -> (get({Target_N79025, '$class'})):toArray(Target_N79025) end)((get({get({This, graphicItemHashMap}), '$class'})):keySet(get({This, graphicItemHashMap}))),
            Size = array:size(GraphicItemArray),
            lists:foreach(fun(Index) ->
                GraphicItemInterface = (get({get({This, graphicItemHashMap}), '$class'})):get(get({This, graphicItemHashMap}), array:get(Index, GraphicItemArray)),
                KeyCode = (get({KeyEvent, '$class'})):getKeyCode(KeyEvent),
                case (get({GraphicItemInterface, '$class'})):isActive(GraphicItemInterface) of
                    true ->
                    case (KeyCode =:= get({KeyEvent, 'VK_UP'})) of
                        true ->
                        (get({GraphicItemInterface, '$class'})):translate(GraphicItemInterface, 0, (-1));
                        false ->
                        case (KeyCode =:= get({KeyEvent, 'VK_DOWN'})) of
                        true ->
                        (get({GraphicItemInterface, '$class'})):translate(GraphicItemInterface, 0, 1);
                        false ->
                        case (KeyCode =:= get({KeyEvent, 'VK_LEFT'})) of
                        true ->
                        (get({GraphicItemInterface, '$class'})):translate(GraphicItemInterface, (-1), 0);
                        false ->
                        case (KeyCode =:= get({KeyEvent, 'VK_RIGHT'})) of
                        true ->
                        (get({GraphicItemInterface, '$class'})):translate(GraphicItemInterface, 1, 0);
                        false -> ok
                    end
                    end
                    end
                    end;
                    false -> ok
                end
            end, lists:seq(0, Size - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, get({get({This, gameInputStrings}), 'KEY_PRESSED'}), E)
        end,
        case (((get({This, '$class'})):getSelectedTool(This) =/= undefined) andalso (fun(Target_N79816) -> (get({Target_N79816, '$class'})):isActive(Target_N79816) end)((get({This, '$class'})):getSelectedTool(This))) of
            true ->
            (fun(Target_N79866) -> (get({Target_N79866, '$class'})):setStatus(Target_N79866, "Key Pressed for Tool") end)('StatusFactory':getInstance()),
            GraphicItem = (get({This, '$class'})):getSelectedTool(This),
            (get({GraphicItem, '$class'})):keyPressed(GraphicItem, KeyEvent);
            false ->
            (get({This, '$class'})):setNewTool(This)
        end,
        put({get({This, grid}), isChanged}, true),
        (get({This, '$class'})):repaint(This).

keyReleased(This, KeyEvent) ->
        ok.

keyTyped(This, KeyEvent) ->
        ok.

delete(This, Evt) ->
        (fun(Target_N80147) -> (get({Target_N80147, '$class'})):remove(Target_N80147, (get({Evt, '$class'})):getTreeNode(Evt)) end)((get({This, '$class'})):getGraphicItemHashMap(This)),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):updateTree(get({This, workAreaJTreeJPanel})),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):expand(get({This, workAreaJTreeJPanel})),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):repaint(get({This, workAreaJTreeJPanel})).

deselect(This, Evt) ->
        GraphicItemInterface = (fun(Target_N80314) -> (get({Target_N80314, '$class'})):get(Target_N80314, (get({Evt, '$class'})):getTreeNode(Evt)) end)((get({This, '$class'})):getGraphicItemHashMap(This)),
        case (GraphicItemInterface =/= undefined) of
            true ->
            (get({GraphicItemInterface, '$class'})):setColor(GraphicItemInterface, get(allbinary_java:static_key('Color', 'WHITE'))),
            (get({GraphicItemInterface, '$class'})):deactivate(GraphicItemInterface),
            (get({get({This, workAreaJTreeJPanel}), '$class'})):repaint(get({This, workAreaJTreeJPanel}));
            false -> ok
        end.

highlight(This, Evt) ->
        GraphicItemInterface = (fun(Target_N80549) -> (get({Target_N80549, '$class'})):get(Target_N80549, (get({Evt, '$class'})):getTreeNode(Evt)) end)((get({This, '$class'})):getGraphicItemHashMap(This)),
        case (GraphicItemInterface =/= undefined) of
            true ->
            (get({GraphicItemInterface, '$class'})):setColor(GraphicItemInterface, get(allbinary_java:static_key('Color', 'YELLOW'))),
            (get({GraphicItemInterface, '$class'})):activate(GraphicItemInterface),
            (get({get({This, workAreaJTreeJPanel}), '$class'})):repaint(get({This, workAreaJTreeJPanel}));
            false -> ok
        end.

% throws Exception
duplicate(This) ->
        NewCanvasJPanel = 'CanvasJPanel':new(get({This, workAreaJTreeJPanel}), (get({This, '$class'})):getSize(This), (fun(Target_N80812) -> (get({Target_N80812, '$class'})):getWidth(Target_N80812) end)((get({This, '$class'})):getCanvasDimension(This)), (fun(Target_N80831) -> (get({Target_N80831, '$class'})):getHeight(Target_N80831) end)((get({This, '$class'})):getCanvasDimension(This))),
        (get({NewCanvasJPanel, '$class'})):setGrid(NewCanvasJPanel, (fun(Target_N80888) -> (get({Target_N80888, '$class'})):getGrid(Target_N80888) end)((get({This, '$class'})):getGrid(This))),
        (get({NewCanvasJPanel, '$class'})):setAngle(NewCanvasJPanel, (get({This, '$class'})):getAngle(This)),
        (get({NewCanvasJPanel, '$class'})):duplicateGraphicItemHashMap(NewCanvasJPanel, (get({This, '$class'})):getGraphicItemHashMap(This)),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):updateTree(get({This, workAreaJTreeJPanel})),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):expand(get({This, workAreaJTreeJPanel})),
        (get({get({This, workAreaJTreeJPanel}), '$class'})):repaint(get({This, workAreaJTreeJPanel})),
        NewCanvasJPanel.

% throws Exception
duplicate(This, Event) ->
        TreeNode = (get({Event, '$class'})):getTreeNode(Event),
        GraphicItem = (fun(Target_N81157) -> (get({Target_N81157, '$class'})):get(Target_N81157, TreeNode) end)((get({This, '$class'})):getGraphicItemHashMap(This)),
        case (GraphicItem =/= undefined) of
            true ->
            (get({This, '$class'})):duplicateGraphicItem(This, GraphicItem),
            (get({get({This, workAreaJTreeJPanel}), '$class'})):updateTree(get({This, workAreaJTreeJPanel})),
            (get({get({This, workAreaJTreeJPanel}), '$class'})):expand(get({This, workAreaJTreeJPanel})),
            (get({get({This, workAreaJTreeJPanel}), '$class'})):repaint(get({This, workAreaJTreeJPanel}));
            false -> ok
        end.

rotate(This, Event) ->
        TreeNode = (get({Event, '$class'})):getTreeNode(Event),
        GraphicItem = (fun(Target_N81447) -> (get({Target_N81447, '$class'})):get(Target_N81447, TreeNode) end)((get({This, '$class'})):getGraphicItemHashMap(This)),
        case (GraphicItem =/= undefined) of
            true ->
            (get({GraphicItem, '$class'})):addAngle(GraphicItem, (get({Event, '$class'})):getAngle(Event));
            false -> ok
        end.

getCanvasDimension(This) ->
        get({This, canvasDimension}).

setCanvasDimension(This, CanvasDimension) ->
        put({This, canvasDimension}, CanvasDimension).

getGrid(This) ->
        get({This, grid}).

