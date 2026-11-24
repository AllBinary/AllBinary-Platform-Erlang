% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% import java.io.IOException

-module('ImageProcessedVisitor').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageProcessorInputCompositeInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageProcessorInputCompositeInterface', Function, Arguments).


% throws IOException
visit(This, GeneratedBufferedImage, NameEnding, Index) when (is_list(NameEnding) orelse NameEnding =:= undefined), is_integer(Index) ->
    erlang:error({abstract_method, visit}).

