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

-module('TransformInfoHttpStoreFactory').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformInfoFactoryInterface
-allbinary_implements(['TransformInfoFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, instance}, 'TransformInfoHttpStoreFactory':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TransformInfoHttpStoreFactory', instance)).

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
getInstance(This, DatabaseHashMap, PropertiesHashMap, PageContext) ->
        'TransformInfoHttpStore':new(DatabaseHashMap, PropertiesHashMap, PageContext).

