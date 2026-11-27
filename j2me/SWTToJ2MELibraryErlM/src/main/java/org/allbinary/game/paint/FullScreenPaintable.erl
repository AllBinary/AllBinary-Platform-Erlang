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
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.paint.Paintable

-module('FullScreenPaintable').
-allbinary_package('org.allbinary.game.paint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['Paintable']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, displayInfo}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, 'FULLSCREEN_TEXT'}, "F11 - Toggle Fullscreen"),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    allbinary_java:init_field(This, 'Y', 0),
    allbinary_java:init_field(This, beginWidth, 0),
    ok.


getInstance() ->
        'FullScreenPaintable':new().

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
        erlang:put({This, 'Y'}, (4 * (erlang:get({Font, '$class'})):getHeight(Font))),
        erlang:put({This, beginWidth}, (((erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, 'FULLSCREEN_TEXT'})) bsr 1))),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

paint(This, Graphics) ->
        (fun(Target_N66402) -> (erlang:get({Target_N66402, '$class'})):process(Target_N66402, Graphics) end)(erlang:get({This, myFontProcessor})),
        HalfWidth = (fun(Target_N66451) -> (erlang:get({Target_N66451, '$class'})):getLastHalfWidth(Target_N66451) end)(erlang:get({This, displayInfo})),
        Height = (fun(Target_N66500) -> (erlang:get({Target_N66500, '$class'})):getLastHeight(Target_N66500) end)(erlang:get({This, displayInfo})),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'FULLSCREEN_TEXT'}), (HalfWidth - erlang:get({This, beginWidth})), (Height - erlang:get({This, 'Y'})), erlang:get({This, anchor})).

