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
% package org.allbinary.graphics.color
% import jsinterop.annotations.JsType
% import jsinterop.annotations.JsMethod

-module('ColorCompositeInterface').
-allbinary_package('org.allbinary.graphics.color').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicColorCompositeSetterInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicColorCompositeSetterInterface', Function, Arguments).


getBasicColorP(This) ->
    erlang:error({abstract_method, getBasicColorP}).

