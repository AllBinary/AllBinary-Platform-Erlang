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
% package org.allbinary.graphics.form.item
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.J2MEUtil
% import org.allbinary.game.displayable.canvas.GameCommandCanvas
% import org.allbinary.game.input.Input
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.PlatformKeyFactory
% import org.allbinary.game.input.event.RawKeyEventListener
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.form.item.validation.TextItemVisitor
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps

-module('CustomTextBox').
-allbinary_package('org.allbinary.graphics.form.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RawKeyEventListener
-allbinary_super(['GameCommandCanvas']).
-allbinary_implements(['RawKeyEventListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameCommandCanvas', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, textFieldItem, undefined),
    erlang:put({This, inputFactory}, 'InputFactory':getInstance()),
    ok.


new(CmdListener, Label, Text, MaxSize, Constraints, Font, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Label) orelse Label =:= undefined), (is_list(Text) orelse Text =:= undefined), is_integer(MaxSize), is_integer(Constraints) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CmdListener, Label, Text, MaxSize, Constraints, Font, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, CmdListener, Label, Text, MaxSize, Constraints, Font, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Label) orelse Label =:= undefined), (is_list(Text) orelse Text =:= undefined), is_integer(MaxSize), is_integer(Constraints) ->
        'GameCommandCanvas':'$init'(This, CmdListener, Label, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This),
        StringUtil = 'StringUtil':getInstance(),
        TextFieldItem = 'ABTextFieldItem':new(This, 'TextItemVisitor':new(), erlang:get({StringUtil, 'EMPTY_STRING'}), erlang:get({StringUtil, 'EMPTY_STRING'}), MaxSize, 0, erlang:get({StringUtil, 'EMPTY_STRING'}), Font, BackgroundBasicColor, ForegroundBasicColor),
        (erlang:get({TextFieldItem, '$class'})):setString(TextFieldItem, Text),
        erlang:put({This, textFieldItem}, TextFieldItem),
        (erlang:get({This, '$class'})):setTitle(This, Label).

submit(This) ->
        ok.

onEventRaw(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        (fun(Target_N66685) -> (erlang:get({Target_N66685, '$class'})):putF(Target_N66685, (fun(Target_N66705) -> (erlang:get({Target_N66705, '$class'})):toString(Target_N66705) end)((fun(Target_N66712) -> (erlang:get({Target_N66712, '$class'})):appendint(Target_N66712, KeyCode) end)((fun(Target_N66719) -> (erlang:get({Target_N66719, '$class'})):append(Target_N66719, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new()))), This, "onEvent") end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):keyPressedByDevice(This, KeyCode, DeviceId);
onEventRaw(This, Argument1, Argument2, Argument3) ->
    'GameCommandCanvas':onEventRaw(This, Argument1, Argument2, Argument3).

keyPressed(This, KeyCode) when is_integer(KeyCode) ->
        (erlang:get({This, '$class'})):keyPressedByDevice(This, KeyCode, 0);
keyPressed(This, Argument1) ->
    'GameCommandCanvas':keyPressed(This, Argument1).

keyReleased(This, KeyCode) when is_integer(KeyCode) ->
        (erlang:get({This, '$class'})):keyReleasedByDevice(This, KeyCode, 0);
keyReleased(This, Argument1) ->
    'GameCommandCanvas':keyReleased(This, Argument1).

keyRepeated(This, KeyCode) when is_integer(KeyCode) ->
        (erlang:get({This, '$class'})):keyRepeatedByDevice(This, KeyCode, 0);
keyRepeated(This, Argument1) ->
    'GameCommandCanvas':keyRepeated(This, Argument1).

keyPressedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        try
            (fun(Target_N67195) -> (erlang:get({Target_N67195, '$class'})):putF(Target_N67195, (fun(Target_N67215) -> (erlang:get({Target_N67215, '$class'})):toString(Target_N67215) end)((fun(Target_N67222) -> (erlang:get({Target_N67222, '$class'})):appendint(Target_N67222, KeyCode) end)((fun(Target_N67229) -> (erlang:get({Target_N67229, '$class'})):append(Target_N67229, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'KEY_PRESSED'})) end)(erlang:get({This, logUtil})),
            PlatformKeyFactory = 'PlatformKeyFactory':getInstance(),
            Input = (fun(Target_N67382) -> (erlang:get({Target_N67382, '$class'})):getInstanceById(Target_N67382, KeyCode) end)(erlang:get({This, inputFactory})),
            case (erlang:get({PlatformKeyFactory, '$class'})):isSubmission(PlatformKeyFactory, Input) of
                true ->
                (erlang:get({This, '$class'})):submit(This);
                false ->
                (fun(Target_N67466) -> (erlang:get({Target_N67466, '$class'})):keyPressed(Target_N67466, KeyCode) end)(erlang:get({This, textFieldItem}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67537) -> (erlang:get({Target_N67537, '$class'})):put(Target_N67537, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'KEY_PRESSED'}), E) end)(erlang:get({This, logUtil}))
        end;
keyPressedByDevice(This, Argument1, Argument2) ->
    'GameCommandCanvas':keyPressedByDevice(This, Argument1, Argument2).

keyReleasedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        ok;
keyReleasedByDevice(This, Argument1, Argument2) ->
    'GameCommandCanvas':keyReleasedByDevice(This, Argument1, Argument2).

paint(This, Graphics) ->
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, backgroundColor})),
        (erlang:get({Graphics, '$class'})):fillRect(Graphics, 0, 0, (fun(Target_N67847) -> (erlang:get({Target_N67847, '$class'})):getLastWidth(Target_N67847) end)(erlang:get({This, displayInfo})), (fun(Target_N67866) -> (erlang:get({Target_N67866, '$class'})):getLastHeight(Target_N67866) end)(erlang:get({This, displayInfo}))),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, foregroundColor})),
        case (not 'J2MEUtil':isJ2ME()) of
            true ->
            (erlang:get({Graphics, '$class'})):drawString(Graphics, (erlang:get({This, '$class'})):getTitle(This), 8, 1, 0);
            false -> ok
        end,
        (erlang:get({This, '$class'})):paintXY(This, Graphics, 8, ((fun(Target_N68039) -> (erlang:get({Target_N68039, '$class'})):getHeight(Target_N68039) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)) + 2)),
        'GameCommandCanvas':paint(This, Graphics).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N68167) -> (erlang:get({Target_N68167, '$class'})):paintXY(Target_N68167, Graphics, X, Y) end)(erlang:get({This, textFieldItem}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'GameCommandCanvas':paintXY(This, Argument1, Argument2, Argument3).

getTextFieldItem(This) ->
        erlang:get({This, textFieldItem}).

