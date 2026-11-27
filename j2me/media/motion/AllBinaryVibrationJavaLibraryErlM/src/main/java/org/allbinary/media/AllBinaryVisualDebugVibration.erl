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
% package org.allbinary.media
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.time.TimeDelayHelper

-module('AllBinaryVisualDebugVibration').
-allbinary_package('org.allbinary.media').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['AllBinaryVibrationME']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryVibrationME', Function, Arguments).

init_fields(This) ->
    erlang:put({This, displayInfoSingleton}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new('Integer':'MAX_VALUE'())),
    erlang:put({This, 'VIBRATING'}, "Vibrating"),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    allbinary_java:init_field(This, width, 0),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'AllBinaryVibrationME':'$init'(This),
    init_fields(This).


updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, width}, (erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, 'VIBRATING'}))),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

vibrate(This, Duration, Type, Volume) when is_integer(Duration), is_integer(Type), is_integer(Volume) ->
        erlang:put({erlang:get({This, timeDelayHelper}), delay}, Duration);
vibrate(This, Argument1, Argument2, Argument3) ->
    'AllBinaryVibrationME':vibrate(This, Argument1, Argument2, Argument3).

paint(This, Graphics) ->
        case (fun(Target_N66436) -> (erlang:get({Target_N66436, '$class'})):isTimeTNT(Target_N66436) end)(erlang:get({This, timeDelayHelper})) of
            true ->
            erlang:put({erlang:get({This, timeDelayHelper}), delay}, 'Integer':'MAX_VALUE'()),
            (fun(Target_N66507) -> (erlang:get({Target_N66507, '$class'})):process(Target_N66507, Graphics) end)(erlang:get({This, myFontProcessor})),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'VIBRATING'}), ((fun(Target_N66573) -> (erlang:get({Target_N66573, '$class'})):getLastHalfWidth(Target_N66573) end)(erlang:get({This, displayInfoSingleton})) - ((erlang:get({This, width}) bsr 1))), 0, erlang:get({This, anchor}));
            false -> ok
        end.

