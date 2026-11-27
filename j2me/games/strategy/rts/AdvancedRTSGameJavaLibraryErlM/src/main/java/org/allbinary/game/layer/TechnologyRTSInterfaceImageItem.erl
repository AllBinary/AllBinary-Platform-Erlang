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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.NullImage
% import org.allbinary.graphics.form.item.ABCustomImageItem
% import org.allbinary.logic.java.character.CharArrayFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.logic.math.PrimitiveLongUtil

-module('TechnologyRTSInterfaceImageItem').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['ABCustomImageItem']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ABCustomImageItem', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, rtsInterface, undefined),
    erlang:put({This, primitiveLongUtil}, 'PrimitiveLongUtil':createPowerOfTen(10000)),
    erlang:put({This, 'LEVEL'}, "Level"),
    erlang:put({This, 'COST'}, "Cost"),
    erlang:put({This, 'DOLLAR'}, "$"),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, costString}, (fun(Target_N66203) -> (erlang:get({Target_N66203, '$class'})):getZeroCharArray(Target_N66203) end)('CharArrayFactory':getInstance())),
    allbinary_java:init_field(This, costLength, 0),
    erlang:put({This, levelString}, (fun(Target_N66288) -> (erlang:get({Target_N66288, '$class'})):getZeroCharArray(Target_N66288) end)('CharArrayFactory':getInstance())),
    allbinary_java:init_field(This, levelLength, 0),
    allbinary_java:init_field(This, adjustedCostLabelY, 0),
    allbinary_java:init_field(This, adjustedCostX, 0),
    allbinary_java:init_field(This, adjustedCostY, 0),
    allbinary_java:init_field(This, adjustedLevelX, 0),
    allbinary_java:init_field(This, adjustedLevelY, 0),
    ok.


new(Label, Img, Layout, AltText, BasicColor, RtsInterface) when (is_list(Label) orelse Label =:= undefined), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, Img, Layout, AltText, BasicColor, RtsInterface),
    This.

'$init'(This, Label, Img, Layout, AltText, BasicColor, RtsInterface) when (is_list(Label) orelse Label =:= undefined), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined) ->
        'ABCustomImageItem':'$init'(This, Label, Img, Layout, AltText, BasicColor, 0),
        init_fields(This),
        erlang:put({This, rtsInterface}, RtsInterface),
        (erlang:get({This, '$class'})):update(This).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        FontHeight = (erlang:get({Font, '$class'})):getHeight(Font),
        erlang:put({local, ?MODULE, 'N66756', imageHeight}, 0),
        Image = (erlang:get({This, '$class'})):getImage(This),
        case (Image =/= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            erlang:put({local, ?MODULE, 'N66756', imageHeight}, (erlang:get({Image, '$class'})):getHeight(Image));
            false -> ok
        end,
        erlang:put({This, adjustedCostLabelY}, (((-erlang:get({This, yOffset})) + erlang:get({local, ?MODULE, 'N66756', imageHeight})) - ((3 * FontHeight)))),
        erlang:put({This, adjustedCostY}, (((-erlang:get({This, yOffset})) + erlang:get({local, ?MODULE, 'N66756', imageHeight})) - ((2 * FontHeight)))),
        erlang:put({This, adjustedCostX}, (2 + ((string:length(erlang:get({This, 'DOLLAR'})) * ((FontHeight - 1)))))),
        erlang:put({This, adjustedLevelY}, (((-erlang:get({This, yOffset})) + erlang:get({local, ?MODULE, 'N66756', imageHeight})) - FontHeight)),
        erlang:put({This, adjustedLevelX}, (2 + ((string:length(erlang:get({This, 'LEVEL'})) * ((FontHeight - 1)))))),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

getRtsInterface(This) ->
        erlang:get({This, rtsInterface}).

update(This) ->
        erlang:put({This, costString}, (fun(Target_N67541) -> (erlang:get({Target_N67541, '$class'})):getCharArray(Target_N67541, (fun(Target_N67561) -> (erlang:get({Target_N67561, '$class'})):getUpgradeCost(Target_N67561) end)((erlang:get({This, '$class'})):getRtsInterface(This))) end)(erlang:get({This, primitiveLongUtil}))),
        erlang:put({This, levelString}, (fun(Target_N67606) -> (erlang:get({Target_N67606, '$class'})):getCharArray(Target_N67606, (fun(Target_N67626) -> (erlang:get({Target_N67626, '$class'})):getLevel(Target_N67626) end)((erlang:get({This, '$class'})):getRtsInterface(This))) end)(erlang:get({This, primitiveLongUtil}))).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N67681) -> (erlang:get({Target_N67681, '$class'})):process(Target_N67681, Graphics) end)(erlang:get({This, myFontProcessor})),
        'ABCustomImageItem':paintXY(This, Graphics, X, Y),
        Xa = (X + 2),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'COST'}), Xa, (Y + erlang:get({This, adjustedCostLabelY})), 0),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'DOLLAR'}), Xa, (Y + erlang:get({This, adjustedCostY})), 0),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, erlang:get({This, costString}), 0, erlang:get({This, costLength}), (X + erlang:get({This, adjustedCostX})), (Y + erlang:get({This, adjustedCostY})), 0),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'LEVEL'}), Xa, (Y + erlang:get({This, adjustedLevelY})), 0),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, erlang:get({This, levelString}), 0, erlang:get({This, levelLength}), (X + erlang:get({This, adjustedLevelX})), (Y + erlang:get({This, adjustedLevelY})), 0);
paintXY(This, Argument1, Argument2, Argument3) ->
    'ABCustomImageItem':paintXY(This, Argument1, Argument2, Argument3).

