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
% package org.allbinary.game.layer.item
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.CostLayerInterfaceFactoryInterface
% import org.allbinary.game.rts.technology.event.TechEventListenerInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.animation.Animation
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.math.PrimitiveLongUtil
% import org.allbinary.logic.util.event.EventStrings

-module('RTSLayerCostAnimation').
-allbinary_package('org.allbinary.game.layer.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TechEventListenerInterface
% implements UpdateMyFontInterface
-allbinary_super(['Animation']).
-allbinary_implements(['TechEventListenerInterface', 'UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, primitiveLongUtil}, 'PrimitiveLongUtil':createPowerOfTen(10000)),
    erlang:put({This, 'DOLLAR'}, "$"),
    allbinary_java:init_field(This, image, undefined),
    allbinary_java:init_field(This, layerInterfaceFactoryInterface, undefined),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, costString}, erlang:get({'NullUtil':getInstance(), 'NULL_CHAR_ARRAY'})),
    allbinary_java:init_field(This, len, 0),
    allbinary_java:init_field(This, adjustedCostX, 0),
    erlang:put({This, fontHeight}, 0),
    ok.


new(Image, LayerInterfaceFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, LayerInterfaceFactoryInterface),
    This.

'$init'(This, Image, LayerInterfaceFactoryInterface) ->
    'Animation':'$init'(This),
    init_fields(This),
        erlang:put({This, image}, Image),
        erlang:put({This, layerInterfaceFactoryInterface}, LayerInterfaceFactoryInterface),
        (erlang:get({This, '$class'})):update(This).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, fontHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, adjustedCostX}, (erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, 'DOLLAR'}))),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

onEvent(This, Event) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onTechEvent(This, Event) ->
        try
            (erlang:get({This, '$class'})):update(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N67079) -> (erlang:get({Target_N67079, '$class'})):put(Target_N67079, erlang:get({CommonStrings, 'EXCEPTION'}), This, "onTechEvent", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
update(This) ->
        erlang:put({This, len}, 0),
        erlang:put({This, costString}, (fun(Target_N67253) -> (erlang:get({Target_N67253, '$class'})):getCharArray(Target_N67253, (fun(Target_N67273) -> (erlang:get({Target_N67273, '$class'})):getCost(Target_N67273) end)(erlang:get({This, layerInterfaceFactoryInterface}))) end)(erlang:get({This, primitiveLongUtil}))),
        erlang:put({This, len}, (fun(Target_N67314) -> (erlang:get({Target_N67314, '$class'})):getCurrentTotalDigits(Target_N67314) end)(erlang:get({This, primitiveLongUtil}))).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N67374) -> (erlang:get({Target_N67374, '$class'})):process(Target_N67374, Graphics) end)(erlang:get({This, myFontProcessor})),
        'Animation':paintXY(This, Graphics, X, Y),
        AdjustedCostY = ((fun(Target_N67469) -> (erlang:get({Target_N67469, '$class'})):getHeight(Target_N67469) end)(erlang:get({This, image})) - erlang:get({This, fontHeight})),
        Xa = (X + 2),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'DOLLAR'}), Xa, (Y + AdjustedCostY), 0),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, erlang:get({This, costString}), 0, erlang:get({This, len}), (X + erlang:get({This, adjustedCostX})), (Y + AdjustedCostY), 0);
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

