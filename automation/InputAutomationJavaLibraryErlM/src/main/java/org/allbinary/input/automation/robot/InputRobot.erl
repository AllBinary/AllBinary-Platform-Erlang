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
% import java.awt.Robot
% import java.awt.GraphicsDevice
% import java.awt.MouseInfo
% import java.awt.Point
% import java.awt.Rectangle
% import java.awt.Color
% import java.awt.image.BufferedImage
% import javax.help.HelpSet
% import org.allbinary.input.automation.PointHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('InputRobot').
-allbinary_package('org.allbinary.input.automation.robot').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements InputRobotInterface
-allbinary_implements(['InputRobotInterface']).

static_init() ->
    put({?MODULE, 'NAME'}, "Java Robot"),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, robot, undefined),
    ok.


new(GraphicsDevice) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, GraphicsDevice),
    This.

'$init'(This, GraphicsDevice) ->
    init_fields(This),
        put({This, robot}, 'Robot':new(GraphicsDevice)).

getName(This) ->
        get(allbinary_java:static_key('InputRobot', 'NAME')).

getHelpSet(This) ->
        undefined.

getMousePoint(This) ->
        Point = (fun(Target_N66198) -> (get({Target_N66198, '$class'})):getLocation(Target_N66198) end)('MouseInfo':getPointerInfo()),
        Point.

% throws Exception
mouseMoveToTarget(This, Rectangle, X, Y) ->
        Point = 'PointHelper':getCenterPoint(Rectangle),
        (get({get({This, robot}), '$class'})):mouseMove(get({This, robot}), (get({Point, x}) + X), (get({Point, y}) + Y)),
        Message = (fun(Target_N66443) -> (get({Target_N66443, '$class'})):toString(Target_N66443) end)((fun(Target_N66450) -> (get({Target_N66450, '$class'})):append(Target_N66450, (fun(Target_N66570) -> (get({Target_N66570, '$class'})):toString(Target_N66570, Rectangle) end)('StringUtil':getInstance())) end)((fun(Target_N66457) -> (get({Target_N66457, '$class'})):append(Target_N66457, " in the middle of: ") end)((fun(Target_N66464) -> (get({Target_N66464, '$class'})):appendint(Target_N66464, trunc(get({Point, y}))) end)((fun(Target_N66471) -> (get({Target_N66471, '$class'})):append(Target_N66471, " y: ") end)((fun(Target_N66478) -> (get({Target_N66478, '$class'})):appendint(Target_N66478, trunc(get({Point, x}))) end)((fun(Target_N66485) -> (get({Target_N66485, '$class'})):append(Target_N66485, "Moved Mouse To: x: ") end)('StringMaker':new()))))))),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Message, This, "moveMouseToTarget").

mouseMove(This, Point) ->
        (get({This, '$class'})):mouseMove(This, get({Point, x}), get({Point, y})).

mouseMove(This, X, Y) when is_integer(X), is_integer(Y) ->
        (get({get({This, robot}), '$class'})):mouseMove(get({This, robot}), X, Y),
        Message = (fun(Target_N66931) -> (get({Target_N66931, '$class'})):toString(Target_N66931) end)((fun(Target_N66938) -> (get({Target_N66938, '$class'})):appendint(Target_N66938, Y) end)((fun(Target_N66945) -> (get({Target_N66945, '$class'})):append(Target_N66945, " y: ") end)((fun(Target_N66952) -> (get({Target_N66952, '$class'})):appendint(Target_N66952, X) end)((fun(Target_N66959) -> (get({Target_N66959, '$class'})):append(Target_N66959, "Moved Mouse To: x: ") end)('StringMaker':new()))))),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Message, This, "moveMouse");
mouseMove(This, X, Y) ->
        (get({get({This, robot}), '$class'})):mouseMove(get({This, robot}), X, Y).

% throws Exception
mouseMoveToTarget(This, Rectangle) ->
        (get({This, '$class'})):mouseMoveToTarget(This, Rectangle, 0, 0).

createScreenCapture(This, ScreenRect) ->
        (get({get({This, robot}), '$class'})):createScreenCapture(get({This, robot}), ScreenRect).

delay(This, Ms) ->
        (get({get({This, robot}), '$class'})):delay(get({This, robot}), Ms).

getAutoDelay(This) ->
        (get({get({This, robot}), '$class'})):getAutoDelay(get({This, robot})).

getPixelColor(This, X, Y) ->
        (get({get({This, robot}), '$class'})):getPixelColor(get({This, robot}), X, Y).

isAutoWaitForIdle(This) ->
        (get({get({This, robot}), '$class'})):isAutoWaitForIdle(get({This, robot})).

keyPress(This, Keycode) ->
        (get({get({This, robot}), '$class'})):keyPress(get({This, robot}), Keycode).

keyRelease(This, Keycode) ->
        (get({get({This, robot}), '$class'})):keyRelease(get({This, robot}), Keycode).


mousePress(This, Buttons) ->
        (get({get({This, robot}), '$class'})):mousePress(get({This, robot}), Buttons).

mouseRelease(This, Buttons) ->
        (get({get({This, robot}), '$class'})):mouseRelease(get({This, robot}), Buttons).

mouseWheel(This, WheelAmt) ->
        (get({get({This, robot}), '$class'})):mouseWheel(get({This, robot}), WheelAmt).

setAutoDelay(This, Ms) ->
        (get({get({This, robot}), '$class'})):setAutoDelay(get({This, robot}), Ms).

setAutoWaitForIdle(This, IsOn) when is_boolean(IsOn) ->
        (get({get({This, robot}), '$class'})):setAutoWaitForIdle(get({This, robot}), IsOn).

toString(This) ->
        (get({get({This, robot}), '$class'})):toString(get({This, robot})).

waitForIdle(This) ->
        (get({get({This, robot}), '$class'})):waitForIdle(get({This, robot})).

on(This) ->
        ok.

off(This) ->
        ok.

