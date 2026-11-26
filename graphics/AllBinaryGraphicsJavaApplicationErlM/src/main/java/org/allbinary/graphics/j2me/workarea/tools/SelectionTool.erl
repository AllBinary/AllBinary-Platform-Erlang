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
% package org.allbinary.graphics.j2me.workarea.tools
% import java.awt.Color
% import java.awt.Graphics
% import java.util.HashMap
% import javax.swing.tree.MutableTreeNode
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom
% import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel
% import org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.math.RectangleCollisionPointUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Node
% import java.awt.event.KeyEvent
% import java.awt.event.MouseEvent

-module('SelectionTool').
-allbinary_package('org.allbinary.graphics.j2me.workarea.tools').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GraphicItemInterface
-allbinary_implements(['GraphicItemInterface']).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "Selection Tool"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, canvasJPanel, undefined),
    erlang:put({This, active}, true),
    allbinary_java:init_field(This, controlIdDown, false),
    erlang:put({This, rectColor}, 'Color':new((fun(Target_N67810) -> (erlang:get({Target_N67810, '$class'})):intValue(Target_N67810) end)(erlang:get({'BasicColorFactory':getInstance(), 'RED'})))),
    erlang:put({This, startPoint}, erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'})),
    erlang:put({This, endPoint}, erlang:get({This, startPoint})),
    ok.


new(CanvasJPanel) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CanvasJPanel),
    This.

'$init'(This, CanvasJPanel) ->
    init_fields(This),
        erlang:put({This, canvasJPanel}, CanvasJPanel).

setColor(This, Color) ->
        ok.

getTreeNode(This) ->
        undefined.

getPointsInterface(This) ->
        undefined.

setPointsInterface(This, Points) ->
        ok.

isValid(This) ->
        true.

isActive(This) ->
        erlang:get({This, active}).

deactivate(This) ->
        ok.

activate(This) ->
        ok.

setFulcrumPoint(This, Point) ->
        ok.

% throws Exception
translate(This, X, Y) when is_integer(X), is_integer(Y) ->
        ok.

setRotate(This, Theta) when is_number(Theta) ->
        ok.

addRotate(This, Theta) when is_number(Theta) ->
        ok.

setAngle(This, Angle) when is_number(Angle) ->
        ok.

addAngle(This, Angle) when is_number(Angle) ->
        ok.

getAngle(This) ->
        0.0.

makeSelection(This) ->
        XRect = (erlang:get({This, '$class'})):getXRect(This),
        XRect2 = (erlang:abs(((fun(Target_N66943) -> (erlang:get({Target_N66943, '$class'})):getX(Target_N66943) end)(erlang:get({This, endPoint})) - (fun(Target_N66962) -> (erlang:get({Target_N66962, '$class'})):getX(Target_N66962) end)(erlang:get({This, startPoint})))) + XRect),
        YRect = (erlang:get({This, '$class'})):getYRect(This),
        YRect2 = (erlang:abs(((fun(Target_N67075) -> (erlang:get({Target_N67075, '$class'})):getY(Target_N67075) end)(erlang:get({This, endPoint})) - (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):getY(Target_N67094) end)(erlang:get({This, startPoint})))) + YRect),
        HashMap = (fun(Target_N67148) -> (erlang:get({Target_N67148, '$class'})):getGraphicItemHashMap(Target_N67148) end)(erlang:get({This, canvasJPanel})),
        GraphicItemArray = (fun(Target_N67201) -> (erlang:get({Target_N67201, '$class'})):toArray(Target_N67201) end)((erlang:get({HashMap, '$class'})):keySet(HashMap)),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            Item = (erlang:get({HashMap, '$class'})):get(HashMap, array:get(Index, GraphicItemArray)),
            case ((erlang:get({Item, '$class'})):getName(Item) =:= 'LinesGraphicItem':getStaticName()) of
                true ->
                case 'RectangleCollisionPointUtil':allPointsInsideCell(XRect, YRect, XRect2, YRect2, (fun(Target_N67475) -> (erlang:get({Target_N67475, '$class'})):getPoints(Target_N67475) end)((erlang:get({Item, '$class'})):getPointsInterface(Item)), (fun(Target_N67499) -> (erlang:get({Target_N67499, '$class'})):getXPixelsPerWorkAreaPixel(Target_N67499) end)(erlang:get({This, canvasJPanel})), (fun(Target_N67518) -> (erlang:get({Target_N67518, '$class'})):getYPixelsPerWorkAreaPixel(Target_N67518) end)(erlang:get({This, canvasJPanel}))) of
                    true ->
                    (erlang:get({Item, '$class'})):setColor(Item, erlang:get(allbinary_java:static_key('Color', 'YELLOW'))),
                    (erlang:get({Item, '$class'})):activate(Item);
                    false ->
                    case (not erlang:get({This, controlIdDown})) of
                    true ->
                    (erlang:get({Item, '$class'})):setColor(Item, erlang:get(allbinary_java:static_key('Color', 'WHITE'))),
                    (erlang:get({Item, '$class'})):deactivate(Item);
                    false -> ok
                end
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

getXRect(This) ->
        XDiff = ((fun(Target_N67882) -> (erlang:get({Target_N67882, '$class'})):getX(Target_N67882) end)(erlang:get({This, endPoint})) - (fun(Target_N67901) -> (erlang:get({Target_N67901, '$class'})):getX(Target_N67901) end)(erlang:get({This, startPoint}))),
        erlang:put({local, ?MODULE, 'N67859', xRect}, (fun(Target_N67944) -> (erlang:get({Target_N67944, '$class'})):getX(Target_N67944) end)(erlang:get({This, startPoint}))),
        case (XDiff < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67859', xRect}, (fun(Target_N68015) -> (erlang:get({Target_N68015, '$class'})):getX(Target_N68015) end)(erlang:get({This, endPoint})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67859', xRect}).

getYRect(This) ->
        YDiff = ((fun(Target_N68092) -> (erlang:get({Target_N68092, '$class'})):getY(Target_N68092) end)(erlang:get({This, endPoint})) - (fun(Target_N68111) -> (erlang:get({Target_N68111, '$class'})):getY(Target_N68111) end)(erlang:get({This, startPoint}))),
        erlang:put({local, ?MODULE, 'N68069', yRect}, (fun(Target_N68154) -> (erlang:get({Target_N68154, '$class'})):getY(Target_N68154) end)(erlang:get({This, startPoint}))),
        case (YDiff < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N68069', yRect}, (fun(Target_N68225) -> (erlang:get({Target_N68225, '$class'})):getY(Target_N68225) end)(erlang:get({This, endPoint})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N68069', yRect}).

paint(This, G, CanvasAngle, Dimension, X, Y) when is_integer(X), is_integer(Y) ->
        (erlang:get({G, '$class'})):setColor(G, erlang:get({This, rectColor})),
        XRect = (erlang:get({This, '$class'})):getXRect(This),
        Width = erlang:abs(((fun(Target_N68391) -> (erlang:get({Target_N68391, '$class'})):getX(Target_N68391) end)(erlang:get({This, endPoint})) - (fun(Target_N68410) -> (erlang:get({Target_N68410, '$class'})):getX(Target_N68410) end)(erlang:get({This, startPoint})))),
        YRect = (erlang:get({This, '$class'})):getYRect(This),
        Height = erlang:abs(((fun(Target_N68510) -> (erlang:get({Target_N68510, '$class'})):getY(Target_N68510) end)(erlang:get({This, endPoint})) - (fun(Target_N68529) -> (erlang:get({Target_N68529, '$class'})):getY(Target_N68529) end)(erlang:get({This, startPoint})))),
        (erlang:get({G, '$class'})):drawRect(G, XRect, YRect, Width, Height).

% throws Exception
toDom(This, CanvasDom) ->
        undefined.

removePoint(This) ->
        undefined.

addPoint(This, Point) ->
        ok.

getName(This) ->
        erlang:get(allbinary_java:static_key('SelectionTool', 'NAME')).

getStaticName() ->
        erlang:get(allbinary_java:static_key('SelectionTool', 'NAME')).

mouseClicked(This, MouseEvent, XPixelsPerCell, YPixelsPerCell) when is_integer(XPixelsPerCell), is_integer(YPixelsPerCell) ->
        ok.

mouseMoved(This, MouseEvent, XPixelsPerCell, YPixelsPerCell) when is_integer(XPixelsPerCell), is_integer(YPixelsPerCell) ->
        ok.

mouseEntered(This, MouseEvent) ->
        ok.

mouseExited(This, MouseEvent) ->
        ok.

mousePressed(This, MouseEvent, XPixelsPerCell, YPixelsPerCell) when is_integer(XPixelsPerCell), is_integer(YPixelsPerCell) ->
        (fun(Target_N69333) -> (erlang:get({Target_N69333, '$class'})):putF(Target_N69333, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({'MouseStrings':getInstance(), 'MOUSE_PRESSED'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, startPoint}, (fun(Target_N69420) -> (erlang:get({Target_N69420, '$class'})):createXY(Target_N69420, (erlang:get({MouseEvent, '$class'})):getX(MouseEvent), (erlang:get({MouseEvent, '$class'})):getY(MouseEvent)) end)('PointFactory':getInstance())),
        erlang:put({This, endPoint}, erlang:get({This, startPoint})).

mouseReleased(This, MouseEvent, XPixelsPerCell, YPixelsPerCell) when is_integer(XPixelsPerCell), is_integer(YPixelsPerCell) ->
        (fun(Target_N69586) -> (erlang:get({Target_N69586, '$class'})):putF(Target_N69586, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({'MouseStrings':getInstance(), 'MOUSE_RELEASED'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, endPoint}, (fun(Target_N69673) -> (erlang:get({Target_N69673, '$class'})):createXY(Target_N69673, (erlang:get({MouseEvent, '$class'})):getX(MouseEvent), (erlang:get({MouseEvent, '$class'})):getY(MouseEvent)) end)('PointFactory':getInstance())),
        erlang:put({This, active}, false),
        (erlang:get({This, '$class'})):makeSelection(This).

mouseDragged(This, MouseEvent, XPixelsPerCell, YPixelsPerCell) when is_integer(XPixelsPerCell), is_integer(YPixelsPerCell) ->
        erlang:put({This, endPoint}, (fun(Target_N69862) -> (erlang:get({Target_N69862, '$class'})):createXY(Target_N69862, (erlang:get({MouseEvent, '$class'})):getX(MouseEvent), (erlang:get({MouseEvent, '$class'})):getY(MouseEvent)) end)('PointFactory':getInstance())).

keyPressed(This, KeyEvent) ->
        case ((erlang:get({KeyEvent, '$class'})):getKeyCode(KeyEvent) =:= erlang:get({KeyEvent, 'VK_CONTROL'})) of
            true ->
            erlang:put({This, controlIdDown}, true);
            false -> ok
        end.

keyReleased(This, KeyEvent) ->
        case ((erlang:get({KeyEvent, '$class'})):getKeyCode(KeyEvent) =:= erlang:get({KeyEvent, 'VK_CONTROL'})) of
            true ->
            erlang:put({This, controlIdDown}, false);
            false -> ok
        end.

keyTyped(This, KeyEvent) ->
        ok.

% throws Exception
duplicate(This) ->
        undefined.

