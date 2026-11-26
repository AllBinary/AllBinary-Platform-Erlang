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
% package org.allbinary.input.automation.robot
% import java.awt.Point
% import java.awt.Rectangle
% import java.awt.Color
% import java.awt.image.BufferedImage
% import javax.help.HelpSet
% import org.allbinary.input.automation.AbstractInputRobot
% import org.allbinary.input.automation.PointFactory
% import org.allbinary.logic.communication.log.LogUtil

-module('NullInputRobot').
-allbinary_package('org.allbinary.input.automation.robot').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements InputRobotInterface
-allbinary_super(['AbstractInputRobot']).
-allbinary_implements(['InputRobotInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbstractInputRobot', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'LIBRARY_NAME'}, "null"),
    erlang:put({?MODULE, 'NAME'}, "NULL"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbstractInputRobot':'$init'(This, undefined),
        init_fields(This).

getName(This) ->
        erlang:get(allbinary_java:static_key('NullInputRobot', 'NAME')).

getHelpSet(This) ->
        undefined.

getMousePoint(This) ->
        'PointFactory':getInstance(0, 0).

keyPress(This, Keycode) ->
        (fun(Target_N66133) -> (erlang:get({Target_N66133, '$class'})):putF(Target_N66133, allbinary_java:string_concat(["KeyCode: ", Keycode]), This, "keyPress") end)(erlang:get({This, logUtil})).

keyRelease(This, Keycode) ->
        (fun(Target_N66228) -> (erlang:get({Target_N66228, '$class'})):putF(Target_N66228, allbinary_java:string_concat(["KeyCode: ", Keycode]), This, "keyRelease") end)(erlang:get({This, logUtil})).

mouseMove(This, X, Y) ->
        (fun(Target_N66323) -> (erlang:get({Target_N66323, '$class'})):putF(Target_N66323, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["X: ", X]), " Y: "]), Y]), This, "mouseMove") end)(erlang:get({This, logUtil})).

mousePress(This, Buttons) ->
        (fun(Target_N66457) -> (erlang:get({Target_N66457, '$class'})):putF(Target_N66457, allbinary_java:string_concat(["Buttons: ", Buttons]), This, "mousePress") end)(erlang:get({This, logUtil})).

mouseRelease(This, Buttons) ->
        (fun(Target_N66552) -> (erlang:get({Target_N66552, '$class'})):putF(Target_N66552, allbinary_java:string_concat(["Buttons: ", Buttons]), This, "mouseRelease") end)(erlang:get({This, logUtil})).

createScreenCapture(This, ScreenRect) ->
        undefined.

delay(This, Ms) ->
        ok.

getAutoDelay(This) ->
        (-1).

getPixelColor(This, X, Y) ->
        undefined.

isAutoWaitForIdle(This) ->
        false.

mouseWheel(This, WheelAmt) ->
        ok.

setAutoDelay(This, Ms) ->
        ok.

setAutoWaitForIdle(This, IsOn) when is_boolean(IsOn) ->
        ok;
setAutoWaitForIdle(This, Argument1) ->
    'AbstractInputRobot':setAutoWaitForIdle(This, Argument1).

toString(This) ->
        "DirectXWindowsInputRobot".

waitForIdle(This) ->
        ok.

mouseMove(This, Point) ->
        'AbstractInputRobot':mouseMove(This, Point).

% throws Exception
mouseMoveToTarget(This, Rectangle) ->
        'AbstractInputRobot':mouseMoveToTarget(This, Rectangle).

% throws Exception
mouseMoveToTarget(This, Rectangle, X, Y) ->
        'AbstractInputRobot':mouseMoveToTarget(This, Rectangle, X, Y).

