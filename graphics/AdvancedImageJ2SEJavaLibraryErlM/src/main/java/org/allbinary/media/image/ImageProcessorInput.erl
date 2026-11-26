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
% package org.allbinary.media.image
% import java.awt.image.BufferedImage
% import java.io.File

-module('ImageProcessorInput').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, bufferedImageArray, undefined),
    allbinary_java:init_field(This, files, undefined),
    ok.


new(Files, BufferedImageArray) when (is_tuple(Files) orelse Files =:= undefined), (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Files, BufferedImageArray),
    This.

'$init'(This, Files, BufferedImageArray) when (is_tuple(Files) orelse Files =:= undefined), (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined) ->
        ok,
        init_fields(This),
        erlang:put({This, bufferedImageArray}, BufferedImageArray),
        erlang:put({This, files}, Files).

getBufferedImageArray(This) ->
        erlang:get({This, bufferedImageArray}).

getFiles(This) ->
        erlang:get({This, files}).

