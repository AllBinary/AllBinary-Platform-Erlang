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
% package admin.taghelpers
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFront
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.string.CommonSeps

-module('StoreFrontHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    allbinary_java:init_field(This, currentLocation, undefined),
    allbinary_java:init_field(This, currentHomeLocation, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        StoreName = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'})),
        case (StoreName =/= undefined) of
            true ->
            erlang:put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance(StoreName)),
            erlang:put({This, currentLocation}, (fun(Target_N66326) -> (erlang:get({Target_N66326, '$class'})):all(Target_N66326, ((fun(Target_N66382) -> (erlang:get({Target_N66382, '$class'})):getCurrentHostName(Target_N66382) end)(erlang:get({This, storeFrontInterface})) + (fun(Target_N66401) -> (erlang:get({Target_N66401, '$class'})):getCurrentHostNamePath(Target_N66401) end)(erlang:get({This, storeFrontInterface})))) end)('Replace':new(erlang:get({'CommonSeps':getInstance(), 'SPACE'}), "%20"))),
            erlang:put({This, currentHomeLocation}, (fun(Target_N66443) -> (erlang:get({Target_N66443, '$class'})):all(Target_N66443, ((fun(Target_N66499) -> (erlang:get({Target_N66499, '$class'})):getCurrentHomeHostName(Target_N66499) end)(erlang:get({This, storeFrontInterface})) + (fun(Target_N66518) -> (erlang:get({Target_N66518, '$class'})):getCurrentHomeHostNamePath(Target_N66518) end)(erlang:get({This, storeFrontInterface})))) end)('Replace':new(erlang:get({'CommonSeps':getInstance(), 'SPACE'}), "%20")));
            false ->
            StringUtil = 'StringUtil':getInstance(),
            erlang:put({This, storeFrontInterface}, 'StoreFront':new()),
            erlang:put({This, currentLocation}, erlang:get({StringUtil, 'EMPTY_STRING'})),
            erlang:put({This, currentHomeLocation}, erlang:get({StringUtil, 'EMPTY_STRING'}))
        end.

getCurrentLocation(This) ->
        erlang:get({This, currentLocation}).

getCurrentHomeLocation(This) ->
        erlang:get({This, currentHomeLocation}).

