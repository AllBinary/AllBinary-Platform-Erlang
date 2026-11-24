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
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, tagHelperFactoryInterface, undefined),
    allbinary_java:init_field(This, anyType, undefined),
    ok.


new(TagHelperFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TagHelperFactoryInterface),
    This.

'$init'(This, TagHelperFactoryInterface) ->
    'PropertiesTag':'$init'(This),
    init_fields(This),
        case (fun(Target_N65849) -> (get({Target_N65849, '$class'})):contains(Target_N65849, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end,
        put({This, tagHelperFactoryInterface}, TagHelperFactoryInterface).

% throws Exception
setHelper(This) ->
        case (get({This, anyType}) =:= undefined) of
            true ->
            case (fun(Target_N66082) -> (get({Target_N66082, '$class'})):contains(Target_N66082, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Creating TagHelper with: \n", (fun(Target_N66169) -> (get({Target_N66169, '$class'})):toString(Target_N66169) end)((get({This, '$class'})):getPropertiesHashMap(This))]), This, "doStartTag");
                false -> ok
            end,
            put({This, anyType}, (get({get({This, tagHelperFactoryInterface}), '$class'})):getInstance(get({This, tagHelperFactoryInterface}), (get({This, '$class'})):getPropertiesHashMap(This), get({This, pageContext})));
            false -> ok
        end.

getHelper(This) ->
        get({This, anyType}).

doEndTag(This) ->
        case (fun(Target_N66361) -> (get({Target_N66361, '$class'})):contains(Target_N66361, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Tag Ended", This, "doEndTag");
            false -> ok
        end,
        put({This, anyType}, undefined),
        'PropertiesTag':doEndTag(This).

