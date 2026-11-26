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
    erlang:put({?MODULE, 'NAME'}, "Java Robot"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, robot, undefined),
    ok.


new(GraphicsDevice) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GraphicsDevice),
    This.

'$init'(This, GraphicsDevice) ->
    init_fields(This),
        erlang:put({This, robot}, 'Robot':new(GraphicsDevice)).

getName(This) ->
        erlang:get(allbinary_java:static_key('InputRobot', 'NAME')).

getHelpSet(This) ->
        undefined.

getMousePoint(This) ->
        Point = (fun(Target_N66198) -> (erlang:get({Target_N66198, '$class'})):getLocation(Target_N66198) end)('MouseInfo':getPointerInfo()),
        Point.

% throws Exception
mouseMoveToTarget(This, Rectangle, X, Y) ->
        Point = 'PointHelper':getCenterPoint(Rectangle),
        (fun(Target_N66344) -> (erlang:get({Target_N66344, '$class'})):mouseMove(Target_N66344, (erlang:get({Point, x}) + X), (erlang:get({Point, y}) + Y)) end)(erlang:get({This, robot})),
        Message = (fun(Target_N66443) -> (erlang:get({Target_N66443, '$class'})):toString(Target_N66443) end)((fun(Target_N66450) -> (erlang:get({Target_N66450, '$class'})):append(Target_N66450, (fun(Target_N66570) -> (erlang:get({Target_N66570, '$class'})):toString(Target_N66570, Rectangle) end)('StringUtil':getInstance())) end)((fun(Target_N66457) -> (erlang:get({Target_N66457, '$class'})):append(Target_N66457, " in the middle of: ") end)((fun(Target_N66464) -> (erlang:get({Target_N66464, '$class'})):appendint(Target_N66464, trunc(erlang:get({Point, y}))) end)((fun(Target_N66471) -> (erlang:get({Target_N66471, '$class'})):append(Target_N66471, " y: ") end)((fun(Target_N66478) -> (erlang:get({Target_N66478, '$class'})):appendint(Target_N66478, trunc(erlang:get({Point, x}))) end)((fun(Target_N66485) -> (erlang:get({Target_N66485, '$class'})):append(Target_N66485, "Moved Mouse To: x: ") end)('StringMaker':new()))))))),
        (fun(Target_N66627) -> (erlang:get({Target_N66627, '$class'})):putF(Target_N66627, Message, This, "moveMouseToTarget") end)(erlang:get({This, logUtil})).

mouseMove(This, Point) ->
        (erlang:get({This, '$class'})):mouseMove(This, erlang:get({Point, x}), erlang:get({Point, y})).

mouseMove(This, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66874) -> (erlang:get({Target_N66874, '$class'})):mouseMove(Target_N66874, X, Y) end)(erlang:get({This, robot})),
        Message = (fun(Target_N66931) -> (erlang:get({Target_N66931, '$class'})):toString(Target_N66931) end)((fun(Target_N66938) -> (erlang:get({Target_N66938, '$class'})):appendint(Target_N66938, Y) end)((fun(Target_N66945) -> (erlang:get({Target_N66945, '$class'})):append(Target_N66945, " y: ") end)((fun(Target_N66952) -> (erlang:get({Target_N66952, '$class'})):appendint(Target_N66952, X) end)((fun(Target_N66959) -> (erlang:get({Target_N66959, '$class'})):append(Target_N66959, "Moved Mouse To: x: ") end)('StringMaker':new()))))),
        (fun(Target_N67038) -> (erlang:get({Target_N67038, '$class'})):putF(Target_N67038, Message, This, "moveMouse") end)(erlang:get({This, logUtil}));
mouseMove(This, X, Y) ->
        (fun(Target_N67769) -> (erlang:get({Target_N67769, '$class'})):mouseMove(Target_N67769, X, Y) end)(erlang:get({This, robot})).

% throws Exception
mouseMoveToTarget(This, Rectangle) ->
        (erlang:get({This, '$class'})):mouseMoveToTarget(This, Rectangle, 0, 0).

createScreenCapture(This, ScreenRect) ->
        (fun(Target_N67237) -> (erlang:get({Target_N67237, '$class'})):createScreenCapture(Target_N67237, ScreenRect) end)(erlang:get({This, robot})).

delay(This, Ms) ->
        (fun(Target_N67321) -> (erlang:get({Target_N67321, '$class'})):delay(Target_N67321, Ms) end)(erlang:get({This, robot})).

getAutoDelay(This) ->
        (fun(Target_N67400) -> (erlang:get({Target_N67400, '$class'})):getAutoDelay(Target_N67400) end)(erlang:get({This, robot})).

getPixelColor(This, X, Y) ->
        (fun(Target_N67453) -> (erlang:get({Target_N67453, '$class'})):getPixelColor(Target_N67453, X, Y) end)(erlang:get({This, robot})).

isAutoWaitForIdle(This) ->
        (fun(Target_N67562) -> (erlang:get({Target_N67562, '$class'})):isAutoWaitForIdle(Target_N67562) end)(erlang:get({This, robot})).

keyPress(This, Keycode) ->
        (fun(Target_N67611) -> (erlang:get({Target_N67611, '$class'})):keyPress(Target_N67611, Keycode) end)(erlang:get({This, robot})).

keyRelease(This, Keycode) ->
        (fun(Target_N67690) -> (erlang:get({Target_N67690, '$class'})):keyRelease(Target_N67690, Keycode) end)(erlang:get({This, robot})).


mousePress(This, Buttons) ->
        (fun(Target_N67873) -> (erlang:get({Target_N67873, '$class'})):mousePress(Target_N67873, Buttons) end)(erlang:get({This, robot})).

mouseRelease(This, Buttons) ->
        (fun(Target_N67952) -> (erlang:get({Target_N67952, '$class'})):mouseRelease(Target_N67952, Buttons) end)(erlang:get({This, robot})).

mouseWheel(This, WheelAmt) ->
        (fun(Target_N68031) -> (erlang:get({Target_N68031, '$class'})):mouseWheel(Target_N68031, WheelAmt) end)(erlang:get({This, robot})).

setAutoDelay(This, Ms) ->
        (fun(Target_N68110) -> (erlang:get({Target_N68110, '$class'})):setAutoDelay(Target_N68110, Ms) end)(erlang:get({This, robot})).

setAutoWaitForIdle(This, IsOn) when is_boolean(IsOn) ->
        (fun(Target_N68189) -> (erlang:get({Target_N68189, '$class'})):setAutoWaitForIdle(Target_N68189, IsOn) end)(erlang:get({This, robot})).

toString(This) ->
        (fun(Target_N68264) -> (erlang:get({Target_N68264, '$class'})):toString(Target_N68264) end)(erlang:get({This, robot})).

waitForIdle(This) ->
        (fun(Target_N68317) -> (erlang:get({Target_N68317, '$class'})):waitForIdle(Target_N68317) end)(erlang:get({This, robot})).

on(This) ->
        ok.

off(This) ->
        ok.

