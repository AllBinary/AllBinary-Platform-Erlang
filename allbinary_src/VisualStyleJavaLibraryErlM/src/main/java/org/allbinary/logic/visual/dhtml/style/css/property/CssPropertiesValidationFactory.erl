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
% package org.allbinary.logic.visual.dhtml.style.css.property
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.control.validate.ValidationInterface
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('CssPropertiesValidationFactory').
-allbinary_package('org.allbinary.logic.visual.dhtml.style.css.property').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getInstance(NodeList) ->
        PropertiesVector = 'BasicArrayListD':new(),
        lists:foreach(fun(Index) ->
            Node = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            case ((fun(Target_N65917) -> (erlang:get({Target_N65917, '$class'})):compareTo(Target_N65917, erlang:get({'CssPropertyData':getInstance(), 'NAME'})) end)((erlang:get({Node, '$class'})):getNodeName(Node)) =:= 0) of
                true ->
                CssPropertyValidationInterface = 'CssPropertyValidationFactory':getInstance(Node),
                (erlang:get({PropertiesVector, '$class'})):add(PropertiesVector, CssPropertyValidationInterface);
                false -> ok
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)),
        PropertiesVector
% unreachable Java overload getInstance(HashMap hashMap) has the same guards as an earlier clause
.

% throws Exception
getInstance__LNodeList_2(NodeList) ->
        PropertiesVector = 'BasicArrayListD':new(),
        lists:foreach(fun(Index) ->
            Node = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            case ((fun(Target_N65917) -> (erlang:get({Target_N65917, '$class'})):compareTo(Target_N65917, erlang:get({'CssPropertyData':getInstance(), 'NAME'})) end)((erlang:get({Node, '$class'})):getNodeName(Node)) =:= 0) of
                true ->
                CssPropertyValidationInterface = 'CssPropertyValidationFactory':getInstance(Node),
                (erlang:get({PropertiesVector, '$class'})):add(PropertiesVector, CssPropertyValidationInterface);
                false -> ok
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)),
        PropertiesVector.

getInstance__LHashMap_2(HashMap) ->
        Styles = 'BasicArrayListD':new(),
        Styles.


