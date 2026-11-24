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
% package org.allbinary.logic.control.validate
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList

-module('ValidatorBaseInterface').
-allbinary_package('org.allbinary.logic.control.validate').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


isValid(This) ->
    erlang:error({abstract_method, isValid}).

validationInfo(This) ->
    erlang:error({abstract_method, validationInfo}).

toHashtable(This) ->
    erlang:error({abstract_method, toHashtable}).

toList(This) ->
    erlang:error({abstract_method, toList}).

