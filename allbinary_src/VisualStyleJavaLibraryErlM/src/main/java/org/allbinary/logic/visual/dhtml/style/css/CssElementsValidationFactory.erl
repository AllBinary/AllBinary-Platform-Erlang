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
% package org.allbinary.logic.visual.dhtml.style.css
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.control.validate.ValidationInterface
% import org.w3c.dom.Node

-module('CssElementsValidationFactory').
-allbinary_package('org.allbinary.logic.visual.dhtml.style.css').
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
getInstance(CssElementStyleNodeList) ->
        Styles = 'BasicArrayListD':new(),
        Size = (erlang:get({CssElementStyleNodeList, '$class'})):size(CssElementStyleNodeList),
        erlang:put({local, ?MODULE, 'N65771', cssElementStyleNode}, undefined),
        erlang:put({local, ?MODULE, 'N65771', cssValidationInterface}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65771', cssElementStyleNode}, (erlang:get({CssElementStyleNodeList, '$class'})):get(CssElementStyleNodeList, Index)),
            erlang:put({local, ?MODULE, 'N65771', cssValidationInterface}, 'CssElementValidationFactory':getInstance(erlang:get({local, ?MODULE, 'N65771', cssElementStyleNode}))),
            (erlang:get({Styles, '$class'})):add(Styles, erlang:get({local, ?MODULE, 'N65771', cssValidationInterface}))
        end, lists:seq(0, Size - 1)),
        Styles
% unreachable Java overload getInstance(HashMap hashMap) has the same guards as an earlier clause
.

% throws Exception
getInstance__LBasicArrayList_2(CssElementStyleNodeList) ->
        Styles = 'BasicArrayListD':new(),
        Size = (erlang:get({CssElementStyleNodeList, '$class'})):size(CssElementStyleNodeList),
        erlang:put({local, ?MODULE, 'N65771', cssElementStyleNode}, undefined),
        erlang:put({local, ?MODULE, 'N65771', cssValidationInterface}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65771', cssElementStyleNode}, (erlang:get({CssElementStyleNodeList, '$class'})):get(CssElementStyleNodeList, Index)),
            erlang:put({local, ?MODULE, 'N65771', cssValidationInterface}, 'CssElementValidationFactory':getInstance(erlang:get({local, ?MODULE, 'N65771', cssElementStyleNode}))),
            (erlang:get({Styles, '$class'})):add(Styles, erlang:get({local, ?MODULE, 'N65771', cssValidationInterface}))
        end, lists:seq(0, Size - 1)),
        Styles.

getInstance__LHashMap_2(HashMap) ->
        Styles = 'BasicArrayListD':new(),
        Styles.


