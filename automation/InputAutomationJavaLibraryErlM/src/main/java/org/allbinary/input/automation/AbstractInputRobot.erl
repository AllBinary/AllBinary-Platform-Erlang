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
% package org.allbinary.input.automation
% import java.awt.Point
% import java.awt.Rectangle
% import javax.help.HelpSet
% import org.allbinary.logic.communication.log.LogUtil

-module('AbstractInputRobot').
-allbinary_package('org.allbinary.input.automation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, helpSet, undefined),
    ok.


new(HelpSet) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HelpSet),
    This.

'$init'(This, HelpSet) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setHelpSet(This, HelpSet).

getHelpSet(This) ->
        erlang:get({This, helpSet}).

mouseMove(This, Point) ->
        (erlang:get({This, '$class'})):mouseMove(This, erlang:get({Point, x}), erlang:get({Point, y})),
        (fun(Target_N65923) -> (erlang:get({Target_N65923, '$class'})):putF(Target_N65923, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Moved Mouse To: x: ", erlang:get({Point, x})]), " y: "]), erlang:get({Point, y})]), This, "moveMouse") end)(erlang:get({This, logUtil})).

% throws Exception
mouseMoveToTarget(This, Rectangle, X, Y) ->
        Point = 'PointHelper':getCenterPoint(Rectangle),
        (erlang:get({This, '$class'})):mouseMove(This, (erlang:get({Point, x}) + X), (erlang:get({Point, y}) + Y)),
        (fun(Target_N66186) -> (erlang:get({Target_N66186, '$class'})):putF(Target_N66186, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Moved Mouse To: x: ", erlang:get({Point, x})]), " y: "]), erlang:get({Point, y})]), " in the middle of: "]), Rectangle]), This, "moveMouseToTarget") end)(erlang:get({This, logUtil})).

% throws Exception
mouseMoveToTarget(This, Rectangle) ->
        (erlang:get({This, '$class'})):mouseMoveToTarget(This, Rectangle, 0, 0).

mouseMove(This, X, Y) ->
        erlang:error({'RuntimeException'}).

setHelpSet(This, HelpSet) ->
        erlang:put({This, helpSet}, HelpSet).

