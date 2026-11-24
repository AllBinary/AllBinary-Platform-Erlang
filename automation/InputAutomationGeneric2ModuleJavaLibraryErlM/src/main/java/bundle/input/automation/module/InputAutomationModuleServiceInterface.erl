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
% package bundle.input.automation.module
% import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface
% import org.allbinary.osgi.OSGIServiceInterface

-module('InputAutomationModuleServiceInterface').
-allbinary_package('bundle.input.automation.module').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['OSGIServiceInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('OSGIServiceInterface', Function, Arguments).


getInputAutomationModuleInterfaceArray(This) ->
    erlang:error({abstract_method, getInputAutomationModuleInterfaceArray}).

