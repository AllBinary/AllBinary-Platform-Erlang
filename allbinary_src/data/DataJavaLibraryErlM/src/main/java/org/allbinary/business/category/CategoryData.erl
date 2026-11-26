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
% package org.allbinary.business.category
% import org.allbinary.logic.io.file.CommonDataFileStrings

-module('CategoryData').
-allbinary_package('org.allbinary.business.category').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CategoryData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'PARENT'}, "CATEGORY_PARENT"),
    erlang:put({This, 'NAME'}, "CATEGORY_NAME"),
    erlang:put({This, 'PATH'}, "CATEGORY_PATH"),
    erlang:put({This, 'LABEL'}, "CATEGORY_LABEL"),
    erlang:put({This, 'VIEW'}, "CATEGORY_VIEW_CATEGORY"),
    erlang:put({This, 'LEVEL'}, "CATEGORY_LEVEL"),
    erlang:put({This, 'REQUEST'}, "request"),
    erlang:put({This, 'ROOTCATEGORY'}, "Category"),
    erlang:put({This, 'UNCRYPTED_EXTENSION'}, erlang:get({'CommonDataFileStrings':getInstance(), 'UNCRYPTED_EXTENSION'})),
    erlang:put({This, 'ENCRYPTED_EXTENSION'}, erlang:get({'CommonDataFileStrings':getInstance(), 'ENCRYPTED_EXTENSION'})),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('CategoryData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

