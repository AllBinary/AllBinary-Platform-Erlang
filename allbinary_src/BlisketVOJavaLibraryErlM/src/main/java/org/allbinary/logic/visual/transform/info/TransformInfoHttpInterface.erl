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
% package org.allbinary.logic.visual.transform.info
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface

-module('TransformInfoHttpInterface').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformInfoInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformInfoInterface', Function, Arguments).


getWeblisketSession(This) ->
    erlang:error({abstract_method, getWeblisketSession}).

getPageContext(This) ->
    erlang:error({abstract_method, getPageContext}).

getPropertiesHashMap(This) ->
    erlang:error({abstract_method, getPropertiesHashMap}).

