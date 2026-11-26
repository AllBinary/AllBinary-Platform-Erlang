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
% import java.util.Vector
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('MotionRectangle').
-allbinary_package('org.allbinary.media.image.comparison.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Cloneable
-allbinary_implements(['Cloneable']).

init_fields(This) ->
    allbinary_java:init_field(This, rectangle, undefined),
    allbinary_java:init_field(This, pixelDeltaVector, undefined),
    ok.


new(Rectangle) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Rectangle),
    This.

'$init'(This, Rectangle) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setRectangle(This, Rectangle),
        (erlang:get({This, '$class'})):setPixelDeltaVector(This, 'BasicArrayListD':new()).

getRectangle(This) ->
        erlang:get({This, rectangle}).

setRectangle(This, Rectangle) ->
        erlang:put({This, rectangle}, Rectangle).

getPixelDeltaVector(This) ->
        erlang:get({This, pixelDeltaVector}).

setPixelDeltaVector(This, PixelDeltaVector) ->
        erlang:put({This, pixelDeltaVector}, PixelDeltaVector).

clone(This) ->
        MotionRectangle = 'MotionRectangle':new((fun(Target_N66123) -> (erlang:get({Target_N66123, '$class'})):clone(Target_N66123) end)((erlang:get({This, '$class'})):getRectangle(This))),
        (erlang:get({MotionRectangle, '$class'})):setPixelDeltaVector(MotionRectangle, (fun(Target_N66192) -> (erlang:get({Target_N66192, '$class'})):clone(Target_N66192) end)((erlang:get({This, '$class'})):getPixelDeltaVector(This))),
        MotionRectangle.

