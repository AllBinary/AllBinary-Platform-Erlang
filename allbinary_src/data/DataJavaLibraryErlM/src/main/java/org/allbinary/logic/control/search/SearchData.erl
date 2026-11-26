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
% package org.allbinary.logic.control.search

-module('SearchData').
-allbinary_package('org.allbinary.logic.control.search').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'TOTAL_NUMBER_PAGES'}, "SEARCHDATA_TOTALNUMBEROFPAGES"),
    erlang:put({?MODULE, 'TOTAL_NUMBER_ITEMS_ON_THIS_PAGE'}, "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE"),
    erlang:put({?MODULE, 'TOTAL_NUMBER_ITEMS'}, "SEARCHDATA_TOTALNUMBEROFITEMS"),
    erlang:put({?MODULE, 'DEFAULT_PAGE_LENGTH'}, 10),
    erlang:put({?MODULE, 'GENERATESTATICPAGES'}, "Generate Static Pages"),
    erlang:put({?MODULE, 'SEARCHBYSUMMARY'}, "Search By Summary"),
    erlang:put({?MODULE, 'SEARCHBYDESCRIPTION'}, "Search By Description"),
    erlang:put({?MODULE, 'SEARCHBYCATEGORY'}, "Search By Category"),
    erlang:put({?MODULE, 'SEARCHCATEGORIES'}, "Search Categories"),
    erlang:put({?MODULE, 'FILENAME'}, "SEARCHDATA_BASEFILENAME"),
    erlang:put({?MODULE, 'COLUMNNAME'}, "COLUMN_NAME"),
    erlang:put({?MODULE, 'COLUMNVALUE'}, "COLUMN_VALUE"),
    erlang:put({?MODULE, 'PARAMS'}, "SEARCHDATA_PARAMS"),
    erlang:put({?MODULE, 'LENGTH'}, "SEARCHDATA_LENGTH"),
    erlang:put({?MODULE, 'ORDER'}, "SEARCHDATA_ORDER"),
    erlang:put({?MODULE, 'PAGE'}, "SEARCHDATA_PAGE"),
    erlang:put({?MODULE, 'FIELDS'}, "SEARCHDATA_FIELDS"),
    erlang:put({?MODULE, 'FIELD'}, "SEARCHDATA_FIELD"),
    erlang:put({?MODULE, 'SORTBY'}, "SEARCHDATA_SORTBY"),
    erlang:put({?MODULE, 'TYPE'}, "SEARCHDATA_TYPE"),
    erlang:put({?MODULE, 'PAGE_INFO'}, "pageInfo"),
    erlang:put({?MODULE, 'SEARCH'}, "search"),
    erlang:put({?MODULE, 'MAKEPUBLIC'}, "Make Public"),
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
    init_fields(This),
        ok.

