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
% package org.allbinary.data.tables.workflow
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tables.BasicDataTableInterface
% import org.allbinary.logic.control.workflow.WorkFlowInterface
% import org.allbinary.logic.system.security.licensing.LicensingException

-module('WorkFlowEntityInterface').
-allbinary_package('org.allbinary.data.tables.workflow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicDataTableInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicDataTableInterface', Function, Arguments).


get(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
    erlang:error({abstract_method, get}).

% throws Exception, LicensingException
get(This, Name, StoreName) when (is_list(Name) orelse Name =:= undefined), (is_list(StoreName) orelse StoreName =:= undefined) ->
    erlang:error({abstract_method, get}).

delete(This, Name, StoreName) when (is_list(Name) orelse Name =:= undefined), (is_list(StoreName) orelse StoreName =:= undefined) ->
    erlang:error({abstract_method, delete}).

insert(This, Values) ->
    erlang:error({abstract_method, insert}).

update(This, UpdatedValues) ->
    erlang:error({abstract_method, update}).

