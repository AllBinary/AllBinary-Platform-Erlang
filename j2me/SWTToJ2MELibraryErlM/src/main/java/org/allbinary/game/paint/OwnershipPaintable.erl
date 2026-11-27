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
% package org.allbinary.game.paint
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.logic.communication.log.LogUtil

-module('OwnershipPaintable').
-allbinary_package('org.allbinary.game.paint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['Paintable']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, displayInfo}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, 'COPYRIGHT'}, "AllBinary Copyright (c) 2011"),
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})),
    erlang:put({This, color}, (fun(Target_N66247) -> (erlang:get({Target_N66247, '$class'})):intValue(Target_N66247) end)(erlang:get({This, basicColor}))),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    allbinary_java:init_field(This, 'COPYRIGHT_Y', 0),
    allbinary_java:init_field(This, beginWidth, 0),
    ok.


getInstance() ->
        'OwnershipPaintable':new().

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Paintable':'$init'(This),
    init_fields(This),
        ok.

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, 'COPYRIGHT_Y'}, (2 * (erlang:get({Font, '$class'})):getHeight(Font))),
        erlang:put({This, beginWidth}, (((erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, 'COPYRIGHT'})) bsr 1))),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

setBasicColorP(This, BasicColor) ->
        erlang:put({This, basicColor}, BasicColor),
        erlang:put({This, color}, (erlang:get({BasicColor, '$class'})):intValue(BasicColor)).

getBasicColorP(This) ->
        erlang:get({This, basicColor}).

paint(This, Graphics) ->
        (fun(Target_N66823) -> (erlang:get({Target_N66823, '$class'})):process(Target_N66823, Graphics) end)(erlang:get({This, myFontProcessor})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, color})),
        HalfWidth = (fun(Target_N66910) -> (erlang:get({Target_N66910, '$class'})):getLastHalfWidth(Target_N66910) end)(erlang:get({This, displayInfo})),
        Height = (fun(Target_N66959) -> (erlang:get({Target_N66959, '$class'})):getLastHeight(Target_N66959) end)(erlang:get({This, displayInfo})),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'COPYRIGHT'}), (HalfWidth - erlang:get({This, beginWidth})), (Height - erlang:get({This, 'COPYRIGHT_Y'})), erlang:get({This, anchor})).

