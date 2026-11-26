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
% package org.allbinary.input.automation.module.generic.constraints
% import java.awt.Dimension
% import java.awt.Rectangle
% import java.awt.image.BufferedImage
% import org.allbinary.input.automation.module.MotionRectangleConstraints

-module('NoMotionRectangleConstraints').
-allbinary_package('org.allbinary.input.automation.module.generic.constraints').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MotionRectangleConstraints']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MotionRectangleConstraints', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'MotionRectangleConstraints':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):setMinDimension(This, 'Dimension':new(0, 0)),
        (erlang:get({This, '$class'})):setMinArea(This, 0),
        (erlang:get({This, '$class'})):setMaxDimension(This, 'Dimension':new('Integer':'MAX_VALUE'(), 'Integer':'MAX_VALUE'())),
        (erlang:get({This, '$class'})):setMaxMotionRectangles(This, 'Integer':'MAX_VALUE'()).

isValid(This, Frame, BufferedImage, Rectangle) ->
        true.

