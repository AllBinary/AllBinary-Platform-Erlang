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
% import java.util.HashMap
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PropertiesTag').
-allbinary_package('tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CommandTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CommandTag', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, propertiesHashMap, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'CommandTag':'$init'(This),
    init_fields(This),
        case (fun(Target_N65840) -> (get({Target_N65840, '$class'})):contains(Target_N65840, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end,
        put({This, propertiesHashMap}, (fun(Target_N65984) -> (get({Target_N65984, '$class'})):createHashMap(Target_N65984) end)('StdUtil':getInstance())).

getPropertiesHashMap(This) ->
        get({This, propertiesHashMap}).

doEndTag(This) ->
        case (fun(Target_N66080) -> (get({Target_N66080, '$class'})):contains(Target_N66080, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Tag Ended", This, "doEndTag");
            false -> ok
        end,
        put({This, propertiesHashMap}, (fun(Target_N66194) -> (get({Target_N66194, '$class'})):createHashMap(Target_N66194) end)('StdUtil':getInstance())),
        get(allbinary_java:static_key('CommandTag', 'EVAL_PAGE')).

