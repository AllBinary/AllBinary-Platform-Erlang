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
% package org.allbinary.media.image.comparison.motion
% import java.awt.Rectangle
% import java.awt.image.BufferedImage
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil

-module('ConstrainedMotionRectangles').
-allbinary_package('org.allbinary.media.image.comparison.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MotionRectangles']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MotionRectangles', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "constrainedMotionRectangles_"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, motionRectangleConstraintsInterface, undefined),
    ok.


new(MotionRectangleConstraintsInterface, MotionRectangles) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MotionRectangleConstraintsInterface, MotionRectangles),
    This.

'$init'(This, MotionRectangleConstraintsInterface, MotionRectangles) ->
        'MotionRectangles':'$init'(This, erlang:get(allbinary_java:static_key('ConstrainedMotionRectangles', 'NAME')), (erlang:get({MotionRectangles, '$class'})):getImageComparisonResult(MotionRectangles)),
        init_fields(This),
        (erlang:get({This, '$class'})):setMotionRectangleConstraintsInterface(This, MotionRectangleConstraintsInterface).

% throws Exception
applyMotionRectangleConstraints(This, MotionRectangles) ->
        (fun(Target_N66038) -> (erlang:get({Target_N66038, '$class'})):putF(Target_N66038, allbinary_java:string_concat(["Start - Size Before: ", (fun(Target_N66066) -> (erlang:get({Target_N66066, '$class'})):size(Target_N66066) end)((erlang:get({MotionRectangles, '$class'})):getVector(MotionRectangles))]), This, "applyMotionRectangleConstraints") end)(erlang:get({This, logUtil})),
        BufferedImageArray = (fun(Target_N66119) -> (erlang:get({Target_N66119, '$class'})):getBufferedImages(Target_N66119) end)((erlang:get({MotionRectangles, '$class'})):getImageComparisonResult(MotionRectangles)),
        BufferedImage = array:get(1, BufferedImageArray),
        Vector = 'BasicArrayListD':new(),
        Vector2 = (erlang:get({MotionRectangles, '$class'})):getVector(MotionRectangles),
        Size = (erlang:get({Vector2, '$class'})):size(Vector2),
        lists:foreach(fun(Index) ->
            try
            MotionRectangle = (erlang:get({Vector2, '$class'})):get(Vector2, Index),
            Rectangle = (erlang:get({MotionRectangle, '$class'})):getRectangle(MotionRectangle),
            IsTooSmall = (fun(Target_N66498) -> (erlang:get({Target_N66498, '$class'})):isTooSmall(Target_N66498, Rectangle) end)((erlang:get({This, '$class'})):getMotionRectangleConstraintsInterface(This)),
            case IsTooSmall of
                true ->
                throw('$continue');
                false -> ok
            end,
            IsAreaTooSmall = (fun(Target_N66578) -> (erlang:get({Target_N66578, '$class'})):isAreaTooSmall(Target_N66578, Rectangle) end)((erlang:get({This, '$class'})):getMotionRectangleConstraintsInterface(This)),
            case IsAreaTooSmall of
                true ->
                throw('$continue');
                false -> ok
            end,
            IsTooBig = (fun(Target_N66658) -> (erlang:get({Target_N66658, '$class'})):isTooBig(Target_N66658, Rectangle) end)((erlang:get({This, '$class'})):getMotionRectangleConstraintsInterface(This)),
            case IsTooBig of
                true ->
                throw('$continue');
                false -> ok
            end,
            IsValid = (fun(Target_N66738) -> (erlang:get({Target_N66738, '$class'})):isValid(Target_N66738, (fun(Target_N66758) -> (erlang:get({Target_N66758, '$class'})):getFrameTwo(Target_N66758) end)((erlang:get({This, '$class'})):getImageComparisonResult(This)), BufferedImage, (erlang:get({MotionRectangle, '$class'})):getRectangle(MotionRectangle)) end)((erlang:get({This, '$class'})):getMotionRectangleConstraintsInterface(This)),
            case (not IsValid) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case ((((not IsTooSmall) andalso (not IsAreaTooSmall)) andalso (not IsTooBig)) andalso IsValid) of
                true ->
                (erlang:get({Vector, '$class'})):add(Vector, MotionRectangle);
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):setVector(This, Vector).

getMotionRectangleConstraintsInterface(This) ->
        erlang:get({This, motionRectangleConstraintsInterface}).

setMotionRectangleConstraintsInterface(This, MotionRectangleConstraintsInterface) ->
        erlang:put({This, motionRectangleConstraintsInterface}, MotionRectangleConstraintsInterface).

