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
% package tags
% import admin.taghelpers.TagHelperFactoryInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('HelperTag').
-allbinary_package('tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PropertiesTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PropertiesTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, tagHelperFactoryInterface, undefined),
    allbinary_java:init_field(This, anyType, undefined),
    ok.


new(TagHelperFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TagHelperFactoryInterface),
    This.

'$init'(This, TagHelperFactoryInterface) ->
    'PropertiesTag':'$init'(This),
    init_fields(This),
        case (fun(Target_N65849) -> (erlang:get({Target_N65849, '$class'})):contains(Target_N65849, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N65908) -> (erlang:get({Target_N65908, '$class'})):putF(Target_N65908, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, tagHelperFactoryInterface}, TagHelperFactoryInterface).

% throws Exception
setHelper(This) ->
        case (erlang:get({This, anyType}) =:= undefined) of
            true ->
            case (fun(Target_N66082) -> (erlang:get({Target_N66082, '$class'})):contains(Target_N66082, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66141) -> (erlang:get({Target_N66141, '$class'})):putF(Target_N66141, allbinary_java:string_concat(["Creating TagHelper with: \n", (fun(Target_N66169) -> (erlang:get({Target_N66169, '$class'})):toString(Target_N66169) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This))]), This, "doStartTag") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({This, anyType}, (fun(Target_N66220) -> (erlang:get({Target_N66220, '$class'})):getInstance(Target_N66220, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)(erlang:get({This, tagHelperFactoryInterface})));
            false -> ok
        end.

getHelper(This) ->
        erlang:get({This, anyType}).

doEndTag(This) ->
        case (fun(Target_N66361) -> (erlang:get({Target_N66361, '$class'})):contains(Target_N66361, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66420) -> (erlang:get({Target_N66420, '$class'})):putF(Target_N66420, "Tag Ended", This, "doEndTag") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, anyType}, undefined),
        'PropertiesTag':doEndTag(This).

