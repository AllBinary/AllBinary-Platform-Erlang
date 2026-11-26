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
% package org.allbinary.math
% import jsinterop.annotations.JsType
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor

-module('AngleInfo').
-allbinary_package('org.allbinary.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'ANGLE'}, "Angle: "),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, angleIncrementInfo, undefined),
    erlang:put({This, angle}, 0),
    erlang:put({This, frameUtil}, 'FrameUtil':getInstance()),
    ok.


getInstance(AngleIncrement) when is_integer(AngleIncrement) ->
        'AngleInfo':new((fun(Target_N65815) -> (erlang:get({Target_N65815, '$class'})):getAt(Target_N65815, AngleIncrement) end)('AngleIncrementInfoFactory':getInstance())).

new(AngleIncrementInfo) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AngleIncrementInfo),
    This.

'$init'(This, AngleIncrementInfo) ->
    init_fields(This),
        erlang:put({This, angleIncrementInfo}, AngleIncrementInfo).

adjustAngle(This, Frame) when is_integer(Frame) ->
        NewAngle = (((fun(Target_N66085) -> (erlang:get({Target_N66085, '$class'})):getAngleIncrement(Target_N66085) end)(erlang:get({This, angleIncrementInfo})) * Frame) - 90),
        (erlang:get({This, '$class'})):setAngle(This, trunc((fun(Target_N66148) -> (erlang:get({Target_N66148, '$class'})):adjustAngleToFrameAngle(Target_N66148, NewAngle) end)(erlang:get({This, frameUtil})))).

getAngle(This) ->
        erlang:get({This, angle}).

setAngle(This, Angle) when is_integer(Angle) ->
        erlang:put({This, angle}, Angle).

getAngleIncrementInfo(This) ->
        erlang:get({This, angleIncrementInfo}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('AngleInfo', 'ANGLE'))),
        (erlang:get({StringBuffer, '$class'})):appendshort(StringBuffer, erlang:get({This, angle})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66676) -> (erlang:get({Target_N66676, '$class'})):toString(Target_N66676, (erlang:get({This, '$class'})):getAngleIncrementInfo(This)) end)('StringUtil':getInstance())),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

