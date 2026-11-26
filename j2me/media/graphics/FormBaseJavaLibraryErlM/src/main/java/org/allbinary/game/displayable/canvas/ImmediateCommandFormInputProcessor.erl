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
% package org.allbinary.game.displayable.canvas
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.graphics.form.ScrollSelectionForm
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList

-module('ImmediateCommandFormInputProcessor').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CommandFormInputProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CommandFormInputProcessor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, timeHelper}, 'TimeDelayHelper':new(25)),
    allbinary_java:init_field(This, gameCommandCanvas, undefined),
    ok.


new(GameKeyEventList, PlayerInputId, GameCommandCanvas, Form) when is_integer(PlayerInputId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameKeyEventList, PlayerInputId, GameCommandCanvas, Form),
    This.

'$init'(This, GameKeyEventList, PlayerInputId, GameCommandCanvas, Form) when is_integer(PlayerInputId) ->
        'CommandFormInputProcessor':'$init'(This, GameKeyEventList, PlayerInputId, GameCommandCanvas, Form),
        init_fields(This),
        erlang:put({This, gameCommandCanvas}, GameCommandCanvas).

onPressGameKeyEvent(This, GameKeyEvent) ->
        try
            'CommandFormInputProcessor':onPressGameKeyEvent(This, GameKeyEvent),
            case (fun(Target_N66043) -> (erlang:get({Target_N66043, '$class'})):isTimeTNT(Target_N66043) end)(erlang:get({This, timeHelper})) of
                true ->
                (erlang:get({This, '$class'})):processInputList(This),
                (fun(Target_N66085) -> (erlang:get({Target_N66085, '$class'})):onChangeRepaint(Target_N66085, (erlang:get({This, '$class'})):getCanvas(This)) end)(erlang:get({erlang:get({This, gameCommandCanvas}), repaintBehavior}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66145) -> (erlang:get({Target_N66145, '$class'})):put(Target_N66145, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'ON_PRESS_GAME_KEY'}), E) end)(erlang:get({This, logUtil}))
        end.

onDownGameKeyEvent(This, GameKeyEvent) ->
        try
            'CommandFormInputProcessor':onDownGameKeyEvent(This, GameKeyEvent),
            case (fun(Target_N66340) -> (erlang:get({Target_N66340, '$class'})):isTimeTNT(Target_N66340) end)(erlang:get({This, timeHelper})) of
                true ->
                (erlang:get({This, '$class'})):processInputList(This),
                (fun(Target_N66382) -> (erlang:get({Target_N66382, '$class'})):onChangeRepaint(Target_N66382, (erlang:get({This, '$class'})):getCanvas(This)) end)(erlang:get({erlang:get({This, gameCommandCanvas}), repaintBehavior}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66442) -> (erlang:get({Target_N66442, '$class'})):put(Target_N66442, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'ON_DOWN_GAME_KEY'}), E) end)(erlang:get({This, logUtil}))
        end.

onUpGameKeyEvent(This, GameKeyEvent) ->
        try
            'CommandFormInputProcessor':onUpGameKeyEvent(This, GameKeyEvent),
            case (fun(Target_N66637) -> (erlang:get({Target_N66637, '$class'})):isTimeTNT(Target_N66637) end)(erlang:get({This, timeHelper})) of
                true ->
                (erlang:get({This, '$class'})):processInputList(This),
                (fun(Target_N66679) -> (erlang:get({Target_N66679, '$class'})):onChangeRepaint(Target_N66679, (erlang:get({This, '$class'})):getCanvas(This)) end)(erlang:get({erlang:get({This, gameCommandCanvas}), repaintBehavior}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66739) -> (erlang:get({Target_N66739, '$class'})):put(Target_N66739, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'ON_UP_GAME_KEY'}), E) end)(erlang:get({This, logUtil}))
        end.

onMotionGestureEvent(This, MotionGestureEvent) ->
        try
            'CommandFormInputProcessor':onMotionGestureEvent(This, MotionGestureEvent),
            case (fun(Target_N66934) -> (erlang:get({Target_N66934, '$class'})):isTimeTNT(Target_N66934) end)(erlang:get({This, timeHelper})) of
                true ->
                (erlang:get({This, '$class'})):processInputList(This),
                (fun(Target_N66976) -> (erlang:get({Target_N66976, '$class'})):onChangeRepaint(Target_N66976, (erlang:get({This, '$class'})):getCanvas(This)) end)(erlang:get({erlang:get({This, gameCommandCanvas}), repaintBehavior}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):put(Target_N67036, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onMotionGestureEvent", E) end)(erlang:get({This, logUtil}))
        end.

