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
% package org.allbinary.animation.compound
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.RotationAnimation
% import org.allbinary.direction.Direction
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.math.Angle
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo
% import org.allbinary.util.CircularIndexUtil

-module('SimultaneousCompoundRotationAnimation').
-allbinary_package('org.allbinary.animation.compound').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RotationAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, animationInterfaceArray, undefined),
    ok.


new(AnimationInterfaceArray, AnimationBehavior) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterfaceArray, AnimationBehavior),
    This.

'$init'(This, AnimationInterfaceArray, AnimationBehavior) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        'RotationAnimation':'$init'(This, 'AngleInfo':getInstance(erlang:get({'AngleFactory':getInstance(), 'QUARTER_TOTAL_ANGLE'})), 'CircularIndexUtil':createInstance(4), AnimationBehavior),
        init_fields(This),
        erlang:put({This, animationInterfaceArray}, AnimationInterfaceArray).

setFrame(This, FrameIndex) when is_integer(FrameIndex) ->
        erlang:put({local, ?MODULE, 'N66081', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66081', index}, erlang:get({local, ?MODULE, 'N66081', index}) - 1), erlang:get({local, ?MODULE, 'N66081', index}) end >= 0) of true ->
            (fun(Target_N66100) -> (erlang:get({Target_N66100, '$class'})):setFrame(Target_N66100, FrameIndex) end)(array:get(erlang:get({local, ?MODULE, 'N66081', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)();
setFrame(This, Argument1) ->
    'RotationAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N66271) -> (erlang:get({Target_N66271, '$class'})):getFrame(Target_N66271) end)(array:get(0, erlang:get({This, animationInterfaceArray}))).

% throws Exception
getAnimationSize(This) ->
        (fun(Target_N66339) -> (erlang:get({Target_N66339, '$class'})):getAnimationSize(Target_N66339) end)(array:get(0, erlang:get({This, animationInterfaceArray}))).

getSize(This) ->
        (fun(Target_N66418) -> (erlang:get({Target_N66418, '$class'})):getSize(Target_N66418) end)(array:get(0, erlang:get({This, animationInterfaceArray}))).

previousFrame(This) ->
        erlang:put({local, ?MODULE, 'N66475', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66475', index}, erlang:get({local, ?MODULE, 'N66475', index}) - 1), erlang:get({local, ?MODULE, 'N66475', index}) end >= 0) of true ->
            (fun(Target_N66494) -> (erlang:get({Target_N66494, '$class'})):previousFrame(Target_N66494) end)(array:get(erlang:get({local, ?MODULE, 'N66475', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)().

% throws Exception
nextFrame(This) ->
        erlang:put({local, ?MODULE, 'N66620', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66620', index}, erlang:get({local, ?MODULE, 'N66620', index}) - 1), erlang:get({local, ?MODULE, 'N66620', index}) end >= 0) of true ->
            (fun(Target_N66639) -> (erlang:get({Target_N66639, '$class'})):nextFrame(Target_N66639) end)(array:get(erlang:get({local, ?MODULE, 'N66620', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)().

previousRotation(This) ->
        erlang:put({local, ?MODULE, 'N66776', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66776', index}, erlang:get({local, ?MODULE, 'N66776', index}) - 1), erlang:get({local, ?MODULE, 'N66776', index}) end >= 0) of true ->
            (fun(Target_N66795) -> (erlang:get({Target_N66795, '$class'})):previousRotation(Target_N66795) end)(array:get(erlang:get({local, ?MODULE, 'N66776', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)().

nextRotation(This) ->
        erlang:put({local, ?MODULE, 'N66921', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66921', index}, erlang:get({local, ?MODULE, 'N66921', index}) - 1), erlang:get({local, ?MODULE, 'N66921', index}) end >= 0) of true ->
            (fun(Target_N66940) -> (erlang:get({Target_N66940, '$class'})):nextRotation(Target_N66940) end)(array:get(erlang:get({local, ?MODULE, 'N66921', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)().

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'RotationAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        erlang:put({local, ?MODULE, 'N67188', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67188', index}, erlang:get({local, ?MODULE, 'N67188', index}) - 1), erlang:get({local, ?MODULE, 'N67188', index}) end >= 0) of true ->
            (fun(Target_N67207) -> (erlang:get({Target_N67207, '$class'})):paintXY(Target_N67207, Graphics, X, Y) end)(array:get(erlang:get({local, ?MODULE, 'N67188', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)();
paintXY(This, Argument1, Argument2, Argument3) ->
    'RotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        erlang:put({local, ?MODULE, 'N67427', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67427', index}, erlang:get({local, ?MODULE, 'N67427', index}) - 1), erlang:get({local, ?MODULE, 'N67427', index}) end >= 0) of true ->
            (fun(Target_N67446) -> (erlang:get({Target_N67446, '$class'})):paintThreedXYZ(Target_N67446, Graphics, X, Y, Z) end)(array:get(erlang:get({local, ?MODULE, 'N67427', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)();
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'RotationAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

setFrameByDirection(This, Direction) ->
        erlang:put({local, ?MODULE, 'N67694', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67694', index}, erlang:get({local, ?MODULE, 'N67694', index}) - 1), erlang:get({local, ?MODULE, 'N67694', index}) end >= 0) of true ->
            (fun(Target_N67713) -> (erlang:get({Target_N67713, '$class'})):setFrameByDirection(Target_N67713, Direction) end)(array:get(erlang:get({local, ?MODULE, 'N67694', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)().

setFrameToAngle(This, Angle) ->
        erlang:put({local, ?MODULE, 'N67877', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67877', index}, erlang:get({local, ?MODULE, 'N67877', index}) - 1), erlang:get({local, ?MODULE, 'N67877', index}) end >= 0) of true ->
            (fun(Target_N67896) -> (erlang:get({Target_N67896, '$class'})):setFrameToAngle(Target_N67896, Angle) end)(array:get(erlang:get({local, ?MODULE, 'N67877', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)().

adjustFrameToAngle(This, NewAngle) ->
        (erlang:get({This, '$class'})):adjustFrame(This, (erlang:get({NewAngle, '$class'})):getValue(NewAngle)).

adjustFrame(This, Angle) when is_integer(Angle) ->
        erlang:put({local, ?MODULE, 'N68157', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N68157', index}, erlang:get({local, ?MODULE, 'N68157', index}) - 1), erlang:get({local, ?MODULE, 'N68157', index}) end >= 0) of true ->
            (fun(Target_N68176) -> (erlang:get({Target_N68176, '$class'})):adjustFrame(Target_N68176, Angle) end)(array:get(erlang:get({local, ?MODULE, 'N68157', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)();
adjustFrame(This, Argument1) ->
    'RotationAnimation':adjustFrame(This, Argument1).

getAngleInfoP(This) ->
        (fun(Target_N68347) -> (erlang:get({Target_N68347, '$class'})):getAngleInfoP(Target_N68347) end)(array:get(0, erlang:get({This, animationInterfaceArray}))).

getAnimationInterfaceArray(This) ->
        erlang:get({This, animationInterfaceArray}).

setAnimationInterfaceArray(This, AnimationInterfaceArray) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        erlang:put({This, animationInterfaceArray}, AnimationInterfaceArray);
setAnimationInterfaceArray(This, Argument1) ->
    'RotationAnimation':setAnimationInterfaceArray(This, Argument1).

% throws Exception
set(This, Gl) ->
        erlang:put({local, ?MODULE, 'N68551', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N68551', index}, erlang:get({local, ?MODULE, 'N68551', index}) - 1), erlang:get({local, ?MODULE, 'N68551', index}) end >= 0) of true ->
            (fun(Target_N68570) -> (erlang:get({Target_N68570, '$class'})):set(Target_N68570, Gl) end)(array:get(erlang:get({local, ?MODULE, 'N68551', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)().

