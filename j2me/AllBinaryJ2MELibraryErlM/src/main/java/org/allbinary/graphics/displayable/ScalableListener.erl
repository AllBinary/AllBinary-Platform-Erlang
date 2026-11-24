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
% package org.allbinary.graphics.displayable

-module('ScalableListener').
-allbinary_package('org.allbinary.graphics.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


getRatio(This, Ratio) when is_number(Ratio) ->
    erlang:error({abstract_method, getRatio}).

getLeft(This, XOffset) when is_integer(XOffset) ->
    erlang:error({abstract_method, getLeft}).

getTop(This, YOffset) when is_integer(YOffset) ->
    erlang:error({abstract_method, getTop}).

scale(This, Ratio) when is_number(Ratio) ->
    erlang:error({abstract_method, scale}).

