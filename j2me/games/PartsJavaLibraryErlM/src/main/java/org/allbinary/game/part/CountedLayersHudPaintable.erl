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
% package org.allbinary.game.part
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.layer.AllBinaryLayer

-module('CountedLayersHudPaintable').
-allbinary_package('org.allbinary.game.part').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PaintableInterface
% implements UpdateMyFontInterface
-allbinary_implements(['PaintableInterface', 'UpdateMyFontInterface']).

static_init() ->
    erlang:put({?MODULE, 'XXStringWidth'}, 0),
    ok.

init_fields(This) ->
    erlang:put({This, 'displayInfoSingleton_pCountedLayersHudPaintable'}, 'DisplayInfoSingleton':getInstance()),
    allbinary_java:init_field(This, 'partInterfaceArray_pCountedLayersHudPaintable', undefined),
    allbinary_java:init_field(This, 'countedTotalStringColor_pCountedLayersHudPaintable', 0),
    allbinary_java:init_field(This, 'countedPartsBorder_pCountedLayersHudPaintable', 0),
    allbinary_java:init_field(This, 'startIndex_pCountedLayersHudPaintable', 0),
    allbinary_java:init_field(This, 'dropSize_pCountedLayersHudPaintable', 0),
    erlang:put({This, 'myFontProcessor_pCountedLayersHudPaintable'}, 'UpdateMyFontProcessor':new(This)),
    allbinary_java:init_field(This, 'height_pCountedLayersHudPaintable', 0),
    ok.


new(PartInterfaceArray, DropSize, StartIndex, CountedTotalStringColor, CountedPartsBorder) when (is_tuple(PartInterfaceArray) orelse PartInterfaceArray =:= undefined), is_integer(DropSize), is_integer(StartIndex), is_integer(CountedTotalStringColor), is_integer(CountedPartsBorder) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PartInterfaceArray, DropSize, StartIndex, CountedTotalStringColor, CountedPartsBorder),
    This.

'$init'(This, PartInterfaceArray, DropSize, StartIndex, CountedTotalStringColor, CountedPartsBorder) when (is_tuple(PartInterfaceArray) orelse PartInterfaceArray =:= undefined), is_integer(DropSize), is_integer(StartIndex), is_integer(CountedTotalStringColor), is_integer(CountedPartsBorder) ->
    init_fields(This),
        erlang:put({This, 'partInterfaceArray_pCountedLayersHudPaintable'}, PartInterfaceArray),
        erlang:put({This, 'startIndex_pCountedLayersHudPaintable'}, StartIndex),
        erlang:put({This, 'countedTotalStringColor_pCountedLayersHudPaintable'}, CountedTotalStringColor),
        erlang:put({This, 'countedPartsBorder_pCountedLayersHudPaintable'}, CountedPartsBorder),
        erlang:put({This, 'dropSize_pCountedLayersHudPaintable'}, DropSize).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, 'height_pCountedLayersHudPaintable'}, (erlang:get({Font, '$class'})):getHeight(Font)),
        case (erlang:get({This, 'dropSize_pCountedLayersHudPaintable'}) > (erlang:get({Font, '$class'})):getHeight(Font)) of
            true ->
            erlang:put({This, 'height_pCountedLayersHudPaintable'}, erlang:get({This, 'dropSize_pCountedLayersHudPaintable'}));
            false -> ok
        end,
        case (erlang:get(allbinary_java:static_key('CountedLayersHudPaintable', 'XXStringWidth')) =:= 0) of
            true ->
            XXString = "XX",
            erlang:put(allbinary_java:static_key('CountedLayersHudPaintable', 'XXStringWidth'), (erlang:get({Font, '$class'})):stringWidth(Font, XXString));
            false -> ok
        end,
        erlang:put({This, 'myFontProcessor_pCountedLayersHudPaintable'}, 'MyFontProcessor':getInstance()).

paint(This, Graphics) ->
        (fun(Target_N66820) -> (erlang:get({Target_N66820, '$class'})):process(Target_N66820, Graphics) end)(erlang:get({This, 'myFontProcessor_pCountedLayersHudPaintable'})),
        LastWidth = (fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):getLastWidth(Target_N66869) end)(erlang:get({This, 'displayInfoSingleton_pCountedLayersHudPaintable'})),
        WidthEdge = (LastWidth - erlang:get({This, 'dropSize_pCountedLayersHudPaintable'})),
        Size = array:size(erlang:get({This, 'partInterfaceArray_pCountedLayersHudPaintable'})),
        erlang:put({local, ?MODULE, 'N66809', count}, 0),
        erlang:put({local, ?MODULE, 'N66809', y}, 0),
        erlang:put({local, ?MODULE, 'N66809', countedLayerInterfaceFactory}, undefined),
        erlang:put({local, ?MODULE, 'N66809', pickedUpLayerInterfaceFactoryInterface}, undefined),
        erlang:put({local, ?MODULE, 'N66809', layerInterface}, undefined),
        erlang:put({local, ?MODULE, 'N66809', charArray}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66809', countedLayerInterfaceFactory}, array:get(Index, erlang:get({This, 'partInterfaceArray_pCountedLayersHudPaintable'}))),
            case ((fun(Target_N67229) -> (erlang:get({Target_N67229, '$class'})):getTotal(Target_N67229) end)(erlang:get({local, ?MODULE, 'N66809', countedLayerInterfaceFactory})) > 0) of
                true ->
                erlang:put({local, ?MODULE, 'N66809', pickedUpLayerInterfaceFactoryInterface}, (fun(Target_N67270) -> (erlang:get({Target_N67270, '$class'})):getCountedPickedUpLayerInterfaceFactory(Target_N67270) end)(erlang:get({local, ?MODULE, 'N66809', countedLayerInterfaceFactory}))),
                erlang:put({local, ?MODULE, 'N66809', layerInterface}, (fun(Target_N67307) -> (erlang:get({Target_N67307, '$class'})):getIconLayer(Target_N67307) end)(erlang:get({local, ?MODULE, 'N66809', pickedUpLayerInterfaceFactoryInterface}))),
                erlang:put({local, ?MODULE, 'N66809', y}, (40 + ((erlang:get({local, ?MODULE, 'N66809', count}) * erlang:get({This, 'height_pCountedLayersHudPaintable'}))))),
                (fun(Target_N67382) -> (erlang:get({Target_N67382, '$class'})):setPosition(Target_N67382, WidthEdge, erlang:get({local, ?MODULE, 'N66809', y}), (fun(Target_N67415) -> (erlang:get({Target_N67415, '$class'})):getZP(Target_N67415) end)(erlang:get({local, ?MODULE, 'N66809', layerInterface}))) end)(erlang:get({local, ?MODULE, 'N66809', layerInterface})),
                (fun(Target_N67437) -> (erlang:get({Target_N67437, '$class'})):paint(Target_N67437, Graphics) end)(erlang:get({local, ?MODULE, 'N66809', layerInterface})),
                (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, 'countedTotalStringColor_pCountedLayersHudPaintable'})),
                (fun(Target_N67502) -> (erlang:get({Target_N67502, '$class'})):paint(Target_N67502, Graphics) end)(erlang:get({local, ?MODULE, 'N66809', countedLayerInterfaceFactory})),
                erlang:put({local, ?MODULE, 'N66809', charArray}, (fun(Target_N67545) -> (erlang:get({Target_N67545, '$class'})):getTotalString(Target_N67545) end)(erlang:get({local, ?MODULE, 'N66809', countedLayerInterfaceFactory}))),
                begin erlang:erase({'$out_array', 'drawChars', 6, 1}), erlang:put({'$out_array_taking', 'drawChars', 6, 1}, true), OutArrayCall_N67570 = (erlang:get({Graphics, '$class'})):drawChars(Graphics, erlang:get({local, ?MODULE, 'N66809', charArray}), 0, array:size(erlang:get({local, ?MODULE, 'N66809', charArray})), (WidthEdge - (fun(Target_N67627) -> (erlang:get({Target_N67627, '$class'})):getXOffset(Target_N67627) end)(erlang:get({local, ?MODULE, 'N66809', countedLayerInterfaceFactory}))), erlang:get({local, ?MODULE, 'N66809', y}), 0), erlang:erase({'$out_array_taking', 'drawChars', 6, 1}), case erlang:erase({'$out_array', 'drawChars', 6, 1}) of undefined -> ok; OutArray_N67587 -> erlang:put({local, ?MODULE, 'N66809', charArray}, OutArray_N67587) end, OutArrayCall_N67570 end,
                erlang:put({local, ?MODULE, 'N66809', count}, erlang:get({local, ?MODULE, 'N66809', count}) + 1);
                false -> ok
            end
        end, allbinary_java:seq(erlang:get({This, 'startIndex_pCountedLayersHudPaintable'}), Size - 1)),
        case (erlang:get({local, ?MODULE, 'N66809', count}) > 0) of
            true ->
            (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, 'countedPartsBorder_pCountedLayersHudPaintable'})),
            (erlang:get({Graphics, '$class'})):drawRect(Graphics, (LastWidth - ((erlang:get(allbinary_java:static_key('CountedLayersHudPaintable', 'XXStringWidth')) + erlang:get({This, 'dropSize_pCountedLayersHudPaintable'})))), 40, (erlang:get(allbinary_java:static_key('CountedLayersHudPaintable', 'XXStringWidth')) + erlang:get({This, 'dropSize_pCountedLayersHudPaintable'})), (((erlang:get({local, ?MODULE, 'N66809', count}) * erlang:get({This, 'height_pCountedLayersHudPaintable'}))) + 3));
            false -> ok
        end.

paintThreed(This, Graphics) ->
        ok.

