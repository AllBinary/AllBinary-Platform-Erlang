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
% package org.allbinary.business.category
% import java.util.HashMap
% import org.allbinary.logic.io.path.AbPath
% import org.w3c.dom.Node

-module('CategoryFactoryInterface').
-allbinary_package('org.allbinary.business.category').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


getRootInstance(This) ->
    erlang:error({abstract_method, getRootInstance}).

getRootInstance(This, CategoryPath) ->
    erlang:error({abstract_method, getRootInstance}).

getRootInstanceFromNode(This, Node) ->
    erlang:error({abstract_method, getRootInstanceFromNode}).

getInstance(This, RootCategoryInterface, ParentCategoryInterface, Name) when (is_list(Name) orelse Name =:= undefined) ->
    erlang:error({abstract_method, getInstance});
getInstance(This, RootCategoryInterface, ParentCategoryInterface, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'HashMap')), getInstance__LCategoryInterface_2LCategoryInterface_2LHashMap_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N65825} -> apply(?MODULE, AllBinaryOverload_N65825, [This, RootCategoryInterface, ParentCategoryInterface, Node]);
        false -> getInstance__LCategoryInterface_2LCategoryInterface_2LNode_2(This, RootCategoryInterface, ParentCategoryInterface, Node)
    end
% unreachable Java overload getInstance(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, HashMap categoryPropertiesHashMap) has the same guards as an earlier clause
.

getInstance__LCategoryInterface_2LCategoryInterface_2LString_2(This, RootCategoryInterface, ParentCategoryInterface, Name) when (is_list(Name) orelse Name =:= undefined) ->
    erlang:error({abstract_method, getInstance}).

getInstance__LCategoryInterface_2LCategoryInterface_2LNode_2(This, RootCategoryInterface, ParentCategoryInterface, Node) ->
    erlang:error({abstract_method, getInstance}).

getInstance__LCategoryInterface_2LCategoryInterface_2LHashMap_2(This, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesHashMap) ->
    erlang:error({abstract_method, getInstance}).



