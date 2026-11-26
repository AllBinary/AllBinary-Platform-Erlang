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

-module('TransformInfoData').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TransformInfoData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'PARENT'}, "TRANSFORM_INFO_PARENT"),
    erlang:put({This, 'MAPPED'}, "TRANSFORM_INFO_MAPPED"),
    erlang:put({This, 'NAME'}, "TRANSFORM_INFO_NAME"),
    erlang:put({This, 'DESCRIPTION'}, "TRANSFORM_INFO_DESCRIPTION"),
    erlang:put({This, 'CATEGORY'}, "TRANSFORM_INFO_CATEGORY"),
    erlang:put({This, 'OBJECTFILENAME'}, "TRANSFORM_INFO_OBJECTFILENAME"),
    erlang:put({This, 'OBJECT'}, "TRANSFORM_INFO_OBJECT"),
    erlang:put({This, 'OBJECTCONFIGFILENAME'}, "TRANSFORM_INFO_OBJECTCONFIGFILENAME"),
    erlang:put({This, 'OBJECTCONFIG'}, "TRANSFORM_INFO_OBJECTCONFIG"),
    erlang:put({This, 'TEMPLATEFILENAME'}, "TRANSFORM_INFO_TEMPLATEFILENAME"),
    erlang:put({This, 'TEMPLATE'}, "TRANSFORM_INFO_TEMPLATE"),
    erlang:put({This, 'DATAFILENAME'}, "TRANSFORM_INFO_DATAFILENAME"),
    erlang:put({This, 'DATA'}, "TRANSFORM_INFO_DATA"),
    erlang:put({This, 'LABEL'}, "TRANSFORM_INFO_LABEL"),
    erlang:put({This, 'OWNER'}, allbinary_java:string_concat(["OWNER_", erlang:get({This, 'NAME'})])),
    erlang:put({This, 'PARTIAL'}, allbinary_java:string_concat(["PARTIAL_", erlang:get({This, 'NAME'})])),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TransformInfoData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

