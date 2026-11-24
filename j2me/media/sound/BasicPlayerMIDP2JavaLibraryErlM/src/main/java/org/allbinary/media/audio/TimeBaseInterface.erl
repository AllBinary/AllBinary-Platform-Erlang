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
% package org.allbinary.media.audio
% import javax.microedition.media.MediaException
% import javax.microedition.media.TimeBase

-module('TimeBaseInterface').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


getTimeBase(This) ->
    erlang:error({abstract_method, getTimeBase}).

% throws MediaException
setTimeBase(This, TimeBase) ->
    erlang:error({abstract_method, setTimeBase}).

