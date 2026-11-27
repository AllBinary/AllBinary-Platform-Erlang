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
% package org.allbinary.business.category.properties
% import java.util.HashMap
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CategoryPropertiesFactory').
-allbinary_package('org.allbinary.business.category.properties').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CategoryPropertiesFactoryInterface
-allbinary_implements(['CategoryPropertiesFactoryInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, categoryPropertiesInterface, undefined),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This;
new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, categoryPropertiesInterface}, 'CategoryProperties':new(Name));
'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'HashMap')), '$ctor_N66068'}, {false, undefined}]) of
        {true, AllBinaryCtor_N65971} -> apply(?MODULE, AllBinaryCtor_N65971, [This, Node]);
        false ->
    init_fields(This),
        erlang:put({This, categoryPropertiesInterface}, 'CategoryProperties':new(Node))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66068'(This, CategoryPropertiesHashMap) ->
    init_fields(This),
        erlang:put({This, categoryPropertiesInterface}, 'CategoryProperties':new(CategoryPropertiesHashMap)).



getInstance(This) ->
        try
        try
            throw({'$return', erlang:get({This, categoryPropertiesInterface})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            case (fun(Target_N66273) -> (erlang:get({Target_N66273, '$class'})):contains(Target_N66273, erlang:get({'LogConfigTypeFactory':getInstance(), 'ENTITYFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66332) -> (erlang:get({Target_N66332, '$class'})):put(Target_N66332, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

