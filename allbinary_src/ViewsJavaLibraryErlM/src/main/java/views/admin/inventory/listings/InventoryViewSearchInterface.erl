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
% package views.admin.inventory.listings

-module('InventoryViewSearchInterface').
-allbinary_package('views.admin.inventory.listings').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


% throws Exception
searchSingleStaticPage(This) ->
    erlang:error({abstract_method, searchSingleStaticPage}).

% throws Exception
searchSingleDynamicPage(This) ->
    erlang:error({abstract_method, searchSingleDynamicPage}).

% throws Exception
search(This) ->
    erlang:error({abstract_method, search}).

% throws Exception
getProduct(This, Product) when (is_list(Product) orelse Product =:= undefined) ->
    erlang:error({abstract_method, getProduct}).

