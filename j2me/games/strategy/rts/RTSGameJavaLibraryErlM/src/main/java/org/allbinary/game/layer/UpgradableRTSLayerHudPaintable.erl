% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.logic.java.character.CharArrayFactory
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.input.motion.button.CommonButtons

-module('UpgradableRTSLayerHudPaintable').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SelectionHudPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SelectionHudPaintable', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'UpgradableRTSLayerHudPaintable':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'PERCENT'}, "%"),
    erlang:put({This, rtsLayer}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
    allbinary_java:init_field(This, costY, 0),
    allbinary_java:init_field(This, costY1, 0),
    allbinary_java:init_field(This, percentCompleteX2, 0),
    allbinary_java:init_field(This, rtsLayerCompositePaintableLateInit, undefined),
    allbinary_java:init_field(This, charHeight, 0),
    allbinary_java:init_field(This, charWidth, 0),
    allbinary_java:init_field(This, percentComplete, 0),
    allbinary_java:init_field(This, percentCompleteX, 0),
    erlang:put({This, percentCompleteArray}, (fun(Target_N67143) -> (erlang:get({Target_N67143, '$class'})):getZeroCharArray(Target_N67143) end)('CharArrayFactory':getInstance())),
    allbinary_java:init_field(This, currentTotalDigits, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('UpgradableRTSLayerHudPaintable', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'SelectionHudPaintable':'$init'(This),
    init_fields(This),
        ok.

updateMeasurement(This, Graphics) ->
        'SelectionHudPaintable':updateMeasurement(This, Graphics),
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, charHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, charWidth}, 'MyFontProcessor':defaultCharWidth(Font)).

update(This) ->
        'SelectionHudPaintable':update(This),
        CommonButtons = 'CommonButtons':getInstance(),
        erlang:put({This, costY}, ((erlang:get({This, y}) + erlang:get({CommonButtons, 'STANDARD_BUTTON_SIZE'})))),
        erlang:put({This, costY1}, (((erlang:get({This, y}) + erlang:get({CommonButtons, 'STANDARD_BUTTON_SIZE'})) - erlang:get({This, charHeight})))),
        erlang:put({This, percentCompleteX2}, ((erlang:get({This, imageX}) + erlang:get({CommonButtons, 'STANDARD_BUTTON_SIZE'})) - erlang:get({This, charWidth}))),
        DisplayInfoSingleton = 'DisplayInfoSingleton':getInstance(),
        case ((erlang:get({DisplayInfoSingleton, '$class'})):getLastWidth(DisplayInfoSingleton) > 320) of
            true ->
            erlang:put({This, rtsLayerCompositePaintableLateInit}, 'UpgradableWideRTSLayerPaintable':new(This));
            false ->
            erlang:put({This, rtsLayerCompositePaintableLateInit}, 'RTSLayerCompositePaintable':new(This))
        end.

updateSelectionInfo(This) ->
        RtsLayer = (erlang:get({This, '$class'})):getRtsLayer(This),
        (fun(Target_N66945) -> (erlang:get({Target_N66945, '$class'})):update(Target_N66945, RtsLayer) end)(erlang:get({This, rtsLayerCompositePaintableLateInit})),
        (erlang:get({This, '$class'})):setAnimationInterface(This, (erlang:get({RtsLayer, '$class'})):getVerticleBuildAnimationInterface(RtsLayer)),
        (erlang:get({This, '$class'})):setName(This, (erlang:get({RtsLayer, '$class'})):getName(RtsLayer)).

updateInfo(This) ->
        RtsLayer = (erlang:get({This, '$class'})):getRtsLayer(This),
        erlang:put({This, percentComplete}, (erlang:get({RtsLayer, '$class'})):getPercentComplete(RtsLayer)),
        case (erlang:get({This, percentComplete}) < 10) of
            true ->
            erlang:put({This, percentCompleteX}, 32);
            false ->
            case (erlang:get({This, percentComplete}) < 100) of
            true ->
            erlang:put({This, percentCompleteX}, 24);
            false ->
            erlang:put({This, percentCompleteX}, 16)
        end
        end,
        erlang:put({This, percentCompleteArray}, (fun(Target_N67469) -> (erlang:get({Target_N67469, '$class'})):getCharArray(Target_N67469, erlang:get({This, percentComplete})) end)((erlang:get({This, '$class'})):getPrimitiveLongUtil(This))),
        erlang:put({This, currentTotalDigits}, (fun(Target_N67522) -> (erlang:get({Target_N67522, '$class'})):getCurrentTotalDigits(Target_N67522) end)((erlang:get({This, '$class'})):getPrimitiveLongUtil(This))).

paint(This, Graphics) ->
        'SelectionHudPaintable':paint(This, Graphics),
        (fun(Target_N67612) -> (erlang:get({Target_N67612, '$class'})):paint(Target_N67612, Graphics) end)(erlang:get({This, rtsLayerCompositePaintableLateInit})),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, erlang:get({This, percentCompleteArray}), 0, erlang:get({This, currentTotalDigits}), (erlang:get({This, imageX}) + erlang:get({This, percentCompleteX})), erlang:get({This, costY}), 0),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'PERCENT'}), erlang:get({This, percentCompleteX2}), erlang:get({This, costY}), 0),
        (fun(Target_N67801) -> (erlang:get({Target_N67801, '$class'})):paintXY(Target_N67801, Graphics, erlang:get({This, imageX}), erlang:get({This, y})) end)((erlang:get({This, '$class'})):getAnimationInterface(This)).

setRtsLayer(This, RtsLayer) ->
        erlang:put({This, rtsLayer}, RtsLayer).

getRtsLayer(This) ->
        erlang:get({This, rtsLayer}).

