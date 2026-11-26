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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil

-module('ConsolidateMotionRectangles').
-allbinary_package('org.allbinary.media.image.comparison.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MotionRectangles']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MotionRectangles', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "consolidatedMotionRectangles_"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(MotionRectangles) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MotionRectangles),
    This.

'$init'(This, MotionRectangles) ->
        'MotionRectangles':'$init'(This, erlang:get(allbinary_java:static_key('ConsolidateMotionRectangles', 'NAME')), (erlang:get({MotionRectangles, '$class'})):getImageComparisonResult(MotionRectangles)),
        init_fields(This),
        Vector = (erlang:get({MotionRectangles, '$class'})):getVector(MotionRectangles),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            MotionRectangle = (erlang:get({Vector, '$class'})):get(Vector, Index),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({MotionRectangle, '$class'})):clone(MotionRectangle))
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):consolidateMotionRectangles(This).

consolidateMotionRectangles(This) ->
        Vector = (erlang:get({This, '$class'})):getVector(This),
        (fun(Target_N66253) -> (erlang:get({Target_N66253, '$class'})):putF(Target_N66253, allbinary_java:string_concat(["Start - Size Before: ", (erlang:get({Vector, '$class'})):size(Vector)]), This, "consolidateMotionRectangleConstraints") end)(erlang:get({This, logUtil})),
        RemoveVector = 'BasicArrayListD':new(),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            MotionRectangle = (erlang:get({Vector, '$class'})):get(Vector, Index),
            lists:foreach(fun(I) ->
                MotionRectangle2 = (erlang:get({Vector, '$class'})):get(Vector, I),
                Rectangle = (erlang:get({MotionRectangle, '$class'})):getRectangle(MotionRectangle),
                Rectangle2 = (erlang:get({MotionRectangle2, '$class'})):getRectangle(MotionRectangle2),
                X2 = (erlang:get({Rectangle, x}) + erlang:get({Rectangle, width})),
                Y2 = (erlang:get({Rectangle, y}) + erlang:get({Rectangle, height})),
                RightX = (erlang:get({Rectangle2, x}) + erlang:get({Rectangle2, width})),
                BottomY = (erlang:get({Rectangle2, y}) + erlang:get({Rectangle2, height})),
                case ((((erlang:get({Rectangle, x}) =< erlang:get({Rectangle2, x})) andalso (erlang:get({Rectangle, y}) =< erlang:get({Rectangle2, y}))) andalso (X2 >= RightX)) andalso (Y2 >= BottomY)) of
                    true ->
                    (erlang:get({RemoveVector, '$class'})):add(RemoveVector, MotionRectangle2);
                    false -> ok
                end
            end, lists:seq((Index + 1), (erlang:get({Vector, '$class'})):size(Vector) - 1))
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):remove(This, RemoveVector).

remove(This, RemoveVector) ->
        Vector = (erlang:get({This, '$class'})):getVector(This),
        Size = (erlang:get({RemoveVector, '$class'})):size(RemoveVector),
        lists:foreach(fun(Index) ->
            (erlang:get({Vector, '$class'})):remove(Vector, (erlang:get({RemoveVector, '$class'})):get(RemoveVector, Index))
        end, lists:seq(0, Size - 1)).

