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
% package org.allbinary.business.category.properties.root.store.theme
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Node

-module('RootStoreThemeCategoryProperties').
-allbinary_package('org.allbinary.business.category.properties.root.store.theme').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RootStoreCategoryProperties']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RootStoreCategoryProperties', Function, Arguments).

init_fields(This) ->
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'RootStoreCategoryProperties':'$init'(This, TransformInfoInterface),
        init_fields(This).

new(TransformInfoInterface, AbPath) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, AbPath),
    This.

'$init'(This, TransformInfoInterface, AbPath) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(AbPath, 'Node')), '$ctor_N66236'}, {(allbinary_java:instance_of(AbPath, 'HashMap')), '$ctor_N66330'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66142} -> apply(?MODULE, AllBinaryCtor_N66142, [This, TransformInfoInterface, AbPath]);
        false ->
        'RootStoreCategoryProperties':'$init'(This, TransformInfoInterface, AbPath),
        init_fields(This)
    end
% no separate public constructor clause for guards already emitted

% no separate public constructor clause for guards already emitted
.

'$ctor_N66236'(This, TransformInfoInterface, Node) ->
        'RootStoreCategoryProperties':'$init'(This, TransformInfoInterface, Node),
        init_fields(This).

'$ctor_N66330'(This, TransformInfoInterface, CategoryPropertiesHashMap) ->
        'RootStoreCategoryProperties':'$init'(This, TransformInfoInterface, CategoryPropertiesHashMap),
        init_fields(This).



% throws Exception
initPath(This) ->
        TransformInfoHttpStoreInterface = erlang:get({This, transformInfoInterface}),
        StoreFrontInterface = 'StoreFrontFactory':getInstance((erlang:get({TransformInfoHttpStoreInterface, '$class'})):getStoreName(TransformInfoHttpStoreInterface)),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'THEMEPATH'})),
        AbPath = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        HttpServletRequest = (fun(Target_N66906) -> (erlang:get({Target_N66906, '$class'})):getRequest(Target_N66906) end)((erlang:get({TransformInfoHttpStoreInterface, '$class'})):getPageContext(TransformInfoHttpStoreInterface)),
        erlang:put({This, webAppAbPath}, 'AbPath':new(allbinary_java:string_concat([(erlang:get({HttpServletRequest, '$class'})):getContextPath(HttpServletRequest), (erlang:get({AbPath, '$class'})):toString(AbPath)]), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        (erlang:get({This, '$class'})):setRootFilePath(This, 'AbPath':new(allbinary_java:string_concat(['URLGLOBALS':getMainPath(), (erlang:get({AbPath, '$class'})):toString(AbPath)]), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

