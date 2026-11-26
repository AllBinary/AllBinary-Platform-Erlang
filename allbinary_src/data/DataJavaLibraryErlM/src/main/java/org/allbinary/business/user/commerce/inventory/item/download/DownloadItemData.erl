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
% package org.allbinary.business.user.commerce.inventory.item.download

-module('DownloadItemData').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item.download').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "DOWNLOADITEM_NAME"),
    erlang:put({?MODULE, 'ID'}, "DOWNLOADITEM_ID"),
    erlang:put({?MODULE, 'SYSTEM'}, "DOWNLOADITEM_SYSTEM"),
    erlang:put({?MODULE, 'PLATFORM'}, "DOWNLOADITEM_PLATFORM"),
    erlang:put({?MODULE, 'SPECIAL_NAME'}, "DOWNLOADITEM_SPECIAL_NAME"),
    erlang:put({?MODULE, 'VERSION'}, "DOWNLOADITEM_VERSION"),
    erlang:put({?MODULE, 'CHANGES'}, "DOWNLOADITEM_CHANGES"),
    erlang:put({?MODULE, 'LICENSE_FILE'}, "DOWNLOADITEM_LICENSE_FILE"),
    erlang:put({?MODULE, 'FILE'}, "DOWNLOADITEM_FILE"),
    erlang:put({?MODULE, 'EXTRA_FILES'}, "DOWNLOADITEM_EXTRA_FILES"),
    erlang:put({?MODULE, 'SIZE'}, "DOWNLOADITEM_SIZE"),
    erlang:put({?MODULE, 'VALID_TIME'}, "DOWNLOADITEM_VALID_TIME"),
    erlang:put({?MODULE, 'VALID_TIME_YEARS'}, "DOWNLOADITEM_VALID_TIME_YEAR"),
    erlang:put({?MODULE, 'VALID_TIME_MONTHS'}, "DOWNLOADITEM_VALID_TIME_MONTH"),
    erlang:put({?MODULE, 'VALID_TIME_DAYS'}, "DOWNLOADITEM_VALID_TIME_DAY"),
    erlang:put({?MODULE, 'VALID_TIME_HOURS'}, "DOWNLOADITEM_VALID_TIME_HOUR"),
    erlang:put({?MODULE, 'VALID_TIME_MINUTES'}, "DOWNLOADITEM_VALID_TIME_MINUTES"),
    erlang:put({?MODULE, 'VALID_TIME_SECONDS'}, "DOWNLOADITEM_VALID_TIME_SECONDS"),
    erlang:put({?MODULE, 'RETRIES'}, "DOWNLOADITEM_RETRIES"),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


