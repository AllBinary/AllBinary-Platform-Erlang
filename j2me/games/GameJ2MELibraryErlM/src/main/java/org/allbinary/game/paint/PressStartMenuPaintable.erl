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
% import org.allbinary.AppletUtil
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.time.TimeDelayHelper

-module('PressStartMenuPaintable').
-allbinary_package('org.allbinary.game.paint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['Paintable']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, displayInfo}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, 'PRESS_START'}, "Press Screen To Start"),
    erlang:put({This, 'KEY_START'}, "Press or Click F2 To Begin"),
    erlang:put({This, 'MENU_START'}, "Press Start From The Menu To Begin"),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, startString}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(1100)),
    allbinary_java:init_field(This, flash, false),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    allbinary_java:init_field(This, beginWidth, 0),
    allbinary_java:init_field(This, line, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Paintable':'$init'(This),
    init_fields(This),
        case (fun(Target_N66297) -> (erlang:get({Target_N66297, '$class'})):isTouch(Target_N66297) end)('TouchScreenFactory':getInstance()) of
            true ->
            erlang:put({This, startString}, erlang:get({This, 'PRESS_START'}));
            false ->
            case 'AppletUtil':isAppletLoader(This) of
            true ->
            erlang:put({This, startString}, erlang:get({This, 'KEY_START'}));
            false ->
            erlang:put({This, startString}, erlang:get({This, 'MENU_START'}))
        end
        end.

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, beginWidth}, (((fun(Target_N66654) -> (erlang:get({Target_N66654, '$class'})):stringWidth(Target_N66654, erlang:get({This, startString})) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)) bsr 1))),
        erlang:put({This, line}, (((4 * 'MyFontProcessor':defaultCharWidth(Font))) + (((erlang:get({Font, '$class'})):getHeight(Font) bsr 1)))),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

paint(This, Graphics) ->
        case (fun(Target_N66896) -> (erlang:get({Target_N66896, '$class'})):isTimeTNT(Target_N66896) end)(erlang:get({This, timeDelayHelper})) of
            true ->
            case (erlang:get({This, '$class'})):isFlash(This) of
                true ->
                (erlang:get({This, '$class'})):setFlash(This, false);
                false ->
                (erlang:get({This, '$class'})):setFlash(This, true)
            end;
            false -> ok
        end,
        case (erlang:get({This, '$class'})):isFlash(This) of
            true ->
            (fun(Target_N67018) -> (erlang:get({Target_N67018, '$class'})):process(Target_N67018, Graphics) end)(erlang:get({This, myFontProcessor})),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, startString}), ((fun(Target_N67084) -> (erlang:get({Target_N67084, '$class'})):getLastHalfWidth(Target_N67084) end)(erlang:get({This, displayInfo})) - erlang:get({This, beginWidth})), ((fun(Target_N67113) -> (erlang:get({Target_N67113, '$class'})):getLastHeight(Target_N67113) end)(erlang:get({This, displayInfo})) - erlang:get({This, line})), erlang:get({This, anchor}));
            false -> ok
        end.

setFlash(This, Flash) when is_boolean(Flash) ->
        erlang:put({This, flash}, Flash);
setFlash(This, Argument1) ->
    'Paintable':setFlash(This, Argument1).

isFlash(This) ->
        erlang:get({This, flash}).

