<!DOCTYPE qgis PUBLIC 'http://mrcc.com/qgis.dtd' 'SYSTEM'>
<qgis simplifyLocal="1" version="3.10.12-A Coruña" simplifyDrawingHints="0" hasScaleBasedVisibilityFlag="1" labelsEnabled="1" readOnly="0" simplifyAlgorithm="0" simplifyMaxScale="1" simplifyDrawingTol="1" styleCategories="AllStyleCategories" maxScale="0" minScale="30001">
  <flags>
    <Identifiable>1</Identifiable>
    <Removable>1</Removable>
    <Searchable>1</Searchable>
  </flags>
  <renderer-v2 forceraster="0" enableorderby="0" symbollevels="1" type="RuleRenderer">
    <rules key="{830263cf-7114-4dac-a652-94fe57383b18}">
      <rule symbol="0" filter=" &quot;type&quot;  is   NULL " key="{f8d4b592-ce63-4551-afa4-a8f2ec2bdb37}"/>
      <rule symbol="1" filter=" &quot;type&quot;  = 0" label="&lt;н/з>" key="{59634bda-ea99-4056-a33a-31876df8e55b}"/>
      <rule symbol="2" filter=" &quot;type&quot;  =  1 or  &quot;type&quot;  =  9 " label="Железнобетонная" key="{84289ab7-6310-4b2a-9e18-3ee5eb6ea321}"/>
      <rule symbol="3" filter=" &quot;type&quot;  =  2 " label="металлическая" key="{a4698f2c-c295-4b41-a5ee-ebfc64e64c46}"/>
      <rule symbol="4" filter=" &quot;type&quot;  =  3 " label="торшерная" key="{1cae6c71-8853-403c-af6e-52b6c2cd9161}"/>
      <rule symbol="5" filter=" &quot;type&quot;  =  4" label="шестигранная" key="{2ddc0e3c-5961-404c-bd7c-2db5b5d7f917}"/>
      <rule symbol="6" filter=" &quot;type&quot;  =  5" label="ж/б мачта" key="{996b4047-81a0-4033-adfe-2dd3e63ac245}"/>
      <rule symbol="7" filter=" &quot;type&quot;  =  6" label="деревянная" key="{9b52316c-533c-496b-84ce-5d43ce4a8bbc}"/>
      <rule symbol="8" filter=" &quot;type&quot;  =  7" label="по фасаду" key="{ea5a76b2-1f4d-4d93-bfe1-643d9cfe7b4b}"/>
      <rule symbol="9" filter=" &quot;type&quot;  =  8 " label="невидимая" key="{5b10198f-7a09-4ca7-8a1e-19c19326d046}"/>
      <rule symbol="10" filter="light_a>0" label="Светильники А" key="{9e9ec11e-1fa7-432a-a735-0fa73c449000}"/>
      <rule symbol="11" filter="light_b>0" label="Светильники B" key="{e314c6bc-c247-4a10-a2b7-190e1b2d0a28}"/>
      <rule symbol="12" filter="light_c>0" label="Светильники C" key="{e314c6bc-c247-4a10-a2b7-190e1b2d0a28}"/>
      <rule symbol="13" filter=" &quot;broken&quot; = 1 " label="Сбитая опора" key="{3090f5d0-313e-4c32-af0a-6f7b998a14b5}"/>
    </rules>
    <symbols>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="0">
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="255,255,255,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="cross2" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="0,0,0,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0.6" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="area" k="scale_method"/>
          <prop v="2.4" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="1">
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="255,0,0,0" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="3" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="246,244,111,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="star" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="3" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="10">
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="300" k="angle"/>
          <prop v="254,0,42,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a1+CASE&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=6 THEN 300&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_a>5" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="240" k="angle"/>
          <prop v="255,0,0,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a1+CASE&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=5 THEN 288&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=6 THEN 240&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_a>4" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="180" k="angle"/>
          <prop v="255,0,0,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a1+CASE&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=4 THEN 270&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=5 THEN 216&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=6 THEN 180&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_a>3" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="120" k="angle"/>
          <prop v="255,0,0,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a1+CASE&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=3 THEN 240&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=4 THEN 180&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=5 THEN 144&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=6 THEN 120&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_a>2" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="60" k="angle"/>
          <prop v="255,0,0,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a1+CASE&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=2 THEN 180 &#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=3 THEN 120&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=4 THEN 90&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=5 THEN 72&#xd;&#xa;&#x9;WHEN &quot;light_a&quot;=6 THEN 60&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_a>1" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="254,0,42,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a1" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_a>0" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="11">
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="300" k="angle"/>
          <prop v="246,53,110,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a2+CASE&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=6 THEN 300&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_b>5" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="240" k="angle"/>
          <prop v="246,53,110,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a2+CASE&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=5 THEN 288&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=6 THEN 240&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_b>4" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="180" k="angle"/>
          <prop v="246,53,110,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a2+CASE&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=4 THEN 270&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=5 THEN 216&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=6 THEN 180&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_b>3" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="120" k="angle"/>
          <prop v="246,53,110,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a2+CASE&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=3 THEN 240&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=4 THEN 180&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=5 THEN 144&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=6 THEN 120&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_b>2" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="60" k="angle"/>
          <prop v="246,53,110,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a2+CASE&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=2 THEN 180 &#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=3 THEN 120&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=4 THEN 90&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=5 THEN 72&#xd;&#xa;&#x9;WHEN &quot;light_b&quot;=6 THEN 60&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_b>1" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="246,53,110,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a2" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_b>0" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="12">
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="300" k="angle"/>
          <prop v="222,91,98,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a3+CASE&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=6 THEN 300&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_c>5" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="240" k="angle"/>
          <prop v="222,91,98,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a3+CASE&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=5 THEN 288&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=6 THEN 240&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_c>4" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="180" k="angle"/>
          <prop v="222,91,98,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a3+CASE&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=4 THEN 270&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=5 THEN 216&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=6 THEN 180&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_c>3" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="120" k="angle"/>
          <prop v="222,91,98,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a3+CASE&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=3 THEN 240&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=4 THEN 180&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=5 THEN 144&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=6 THEN 120&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_c>2" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="60" k="angle"/>
          <prop v="222,91,98,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a3+CASE&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=2 THEN 180 &#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=3 THEN 120&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=4 THEN 90&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=5 THEN 72&#xd;&#xa;&#x9;WHEN &quot;light_c&quot;=6 THEN 60&#xd;&#xa;END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_c>1" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="222,91,98,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,-1.5" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="angle">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="a3" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
                <Option type="Map" name="enabled">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="light_c>0" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="13">
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="231,113,72,0" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="94,0,0,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="1" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="3" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="2">
        <layer locked="0" class="SvgMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="232,113,141,255" k="color"/>
          <prop v="0" k="fixedAspectRatio"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="base64:PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0iVVRGLTgiIHN0YW5kYWxvbmU9Im5vIj8+DQo8IS0tIENyZWF0ZWQgd2l0aCBJbmtzY2FwZSAoaHR0cDovL3d3dy5pbmtzY2FwZS5vcmcvKSAtLT4NCg0KPHN2Zw0KICAgeG1sbnM6ZGM9Imh0dHA6Ly9wdXJsLm9yZy9kYy9lbGVtZW50cy8xLjEvIg0KICAgeG1sbnM6Y2M9Imh0dHA6Ly9jcmVhdGl2ZWNvbW1vbnMub3JnL25zIyINCiAgIHhtbG5zOnJkZj0iaHR0cDovL3d3dy53My5vcmcvMTk5OS8wMi8yMi1yZGYtc3ludGF4LW5zIyINCiAgIHhtbG5zOnN2Zz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciDQogICB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciDQogICB4bWxuczpzb2RpcG9kaT0iaHR0cDovL3NvZGlwb2RpLnNvdXJjZWZvcmdlLm5ldC9EVEQvc29kaXBvZGktMC5kdGQiDQogICB4bWxuczppbmtzY2FwZT0iaHR0cDovL3d3dy5pbmtzY2FwZS5vcmcvbmFtZXNwYWNlcy9pbmtzY2FwZSINCiAgIHdpZHRoPSIyNSINCiAgIGhlaWdodD0iMjUiDQogICBpZD0ic3ZnMiINCiAgIHZlcnNpb249IjEuMSINCiAgIGlua3NjYXBlOnZlcnNpb249IjAuNDguMy4xIHI5ODg2Ig0KICAgc29kaXBvZGk6ZG9jbmFtZT0icGlsbGFyMS5zdmciPg0KICA8ZGVmcw0KICAgICBpZD0iZGVmczQiIC8+DQogIDxzb2RpcG9kaTpuYW1lZHZpZXcNCiAgICAgaWQ9ImJhc2UiDQogICAgIHBhZ2Vjb2xvcj0iI2ZmZmZmZiINCiAgICAgYm9yZGVyY29sb3I9IiM2NjY2NjYiDQogICAgIGJvcmRlcm9wYWNpdHk9IjEuMCINCiAgICAgaW5rc2NhcGU6cGFnZW9wYWNpdHk9IjAuMCINCiAgICAgaW5rc2NhcGU6cGFnZXNoYWRvdz0iMiINCiAgICAgaW5rc2NhcGU6em9vbT0iMTYiDQogICAgIGlua3NjYXBlOmN4PSIxNC40ODgxMDEiDQogICAgIGlua3NjYXBlOmN5PSIxMS44MTcxNDMiDQogICAgIGlua3NjYXBlOmRvY3VtZW50LXVuaXRzPSJweCINCiAgICAgaW5rc2NhcGU6Y3VycmVudC1sYXllcj0ibGF5ZXIxIg0KICAgICBzaG93Z3JpZD0iZmFsc2UiDQogICAgIGlua3NjYXBlOndpbmRvdy13aWR0aD0iOTQwIg0KICAgICBpbmtzY2FwZTp3aW5kb3ctaGVpZ2h0PSI4MjMiDQogICAgIGlua3NjYXBlOndpbmRvdy14PSIzNDEiDQogICAgIGlua3NjYXBlOndpbmRvdy15PSIyMSINCiAgICAgaW5rc2NhcGU6d2luZG93LW1heGltaXplZD0iMCIgLz4NCiAgPG1ldGFkYXRhDQogICAgIGlkPSJtZXRhZGF0YTciPg0KICAgIDxyZGY6UkRGPg0KICAgICAgPGNjOldvcmsNCiAgICAgICAgIHJkZjphYm91dD0iIj4NCiAgICAgICAgPGRjOmZvcm1hdD5pbWFnZS9zdmcreG1sPC9kYzpmb3JtYXQ+DQogICAgICAgIDxkYzp0eXBlDQogICAgICAgICAgIHJkZjpyZXNvdXJjZT0iaHR0cDovL3B1cmwub3JnL2RjL2RjbWl0eXBlL1N0aWxsSW1hZ2UiIC8+DQogICAgICAgIDxkYzp0aXRsZT48L2RjOnRpdGxlPg0KICAgICAgPC9jYzpXb3JrPg0KICAgIDwvcmRmOlJERj4NCiAgPC9tZXRhZGF0YT4NCiAgPGcNCiAgICAgaW5rc2NhcGU6bGFiZWw9IkxheWVyIDEiDQogICAgIGlua3NjYXBlOmdyb3VwbW9kZT0ibGF5ZXIiDQogICAgIGlkPSJsYXllcjEiDQogICAgIHRyYW5zZm9ybT0idHJhbnNsYXRlKDAsLTEwMjcuMzYyMikiPg0KICAgIDxwYXRoDQogICAgICAgc29kaXBvZGk6dHlwZT0iYXJjIg0KICAgICAgIHN0eWxlPSJmaWxsOiNmZmZmZmYiDQogICAgICAgaWQ9InBhdGgyOTkxIg0KICAgICAgIHNvZGlwb2RpOmN4PSIxNS45NzMwMzciDQogICAgICAgc29kaXBvZGk6Y3k9IjIwLjUxNzQ0OCINCiAgICAgICBzb2RpcG9kaTpyeD0iMC41MDUwNzYyOSINCiAgICAgICBzb2RpcG9kaTpyeT0iMS4xOTk1NTYxIg0KICAgICAgIGQ9Im0gMTYuNDc4MTEzLDIwLjUxNzQ0OCBjIDAsMC42NjI0OTcgLTAuMjI2MTMsMS4xOTk1NTcgLTAuNTA1MDc2LDEuMTk5NTU3IC0wLjI3ODk0NiwwIC0wLjUwNTA3NywtMC41MzcwNiAtMC41MDUwNzcsLTEuMTk5NTU3IDAsLTAuNjYyNDk2IDAuMjI2MTMxLC0xLjE5OTU1NiAwLjUwNTA3NywtMS4xOTk1NTYgMC4yNzg5NDYsMCAwLjUwNTA3NiwwLjUzNzA2IDAuNTA1MDc2LDEuMTk5NTU2IHoiDQogICAgICAgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoMCwxMDI3LjM2MjIpIiAvPg0KICAgIDxyZWN0DQogICAgICAgc3R5bGU9ImZpbGw6I2ZmZmZlZDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MS45NTY1NDA1ODtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjpiZXZlbDtzdHJva2UtbWl0ZXJsaW1pdDo0O3N0cm9rZS1vcGFjaXR5OjE7c3Ryb2tlLWRhc2hhcnJheTpub25lIg0KICAgICAgIGlkPSJyZWN0NDg2NSINCiAgICAgICB3aWR0aD0iMjIuNzY5NzA5Ig0KICAgICAgIGhlaWdodD0iMjIuNzY1MjY2Ig0KICAgICAgIHg9IjEuMTM1MDQyMSINCiAgICAgICB5PSIxMDI4LjQ5MzIiIC8+DQogICAgPHBhdGgNCiAgICAgICBzdHlsZT0ib3BhY2l0eTowLjUzMjM3NDE7ZmlsbDojZTZlNmU2O2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjEyMjMxMjUwMDAwMDAwMDAwO3N0cm9rZS1taXRlcmxpbWl0OjQ7c3Ryb2tlLW9wYWNpdHk6MTtzdHJva2UtZGFzaGFycmF5Om5vbmUiDQogICAgICAgZD0ibSAyLjEzODEwMSwxMi41MDc4NTcgMCwtMTAuMzc1IDEwLjM3NSwwIDEwLjM3NSwwIDAsMTAuMzc1IDAsMTAuMzc1IC0xMC4zNzUsMCAtMTAuMzc1LDAgMCwtMTAuMzc1IHoiDQogICAgICAgaWQ9InBhdGgyOTg0Ig0KICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci1jdXJ2YXR1cmU9IjAiDQogICAgICAgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoMCwxMDI3LjM2MjIpIiAvPg0KICA8L2c+DQo8L3N2Zz4NCg==" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="2" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="3">
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="125,139,143,0" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="2" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="4">
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="145,82,45,0" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="equilateral_triangle" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="2" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="5">
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="190,178,151,0" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="hexagon" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="2" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="6">
        <layer locked="0" class="SvgMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="35,35,35,255" k="color"/>
          <prop v="0" k="fixedAspectRatio"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="base64:PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0iVVRGLTgiIHN0YW5kYWxvbmU9Im5vIj8+DQo8IS0tIENyZWF0ZWQgd2l0aCBJbmtzY2FwZSAoaHR0cDovL3d3dy5pbmtzY2FwZS5vcmcvKSAtLT4NCg0KPHN2Zw0KICAgeG1sbnM6ZGM9Imh0dHA6Ly9wdXJsLm9yZy9kYy9lbGVtZW50cy8xLjEvIg0KICAgeG1sbnM6Y2M9Imh0dHA6Ly9jcmVhdGl2ZWNvbW1vbnMub3JnL25zIyINCiAgIHhtbG5zOnJkZj0iaHR0cDovL3d3dy53My5vcmcvMTk5OS8wMi8yMi1yZGYtc3ludGF4LW5zIyINCiAgIHhtbG5zOnN2Zz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciDQogICB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciDQogICB4bWxuczpzb2RpcG9kaT0iaHR0cDovL3NvZGlwb2RpLnNvdXJjZWZvcmdlLm5ldC9EVEQvc29kaXBvZGktMC5kdGQiDQogICB4bWxuczppbmtzY2FwZT0iaHR0cDovL3d3dy5pbmtzY2FwZS5vcmcvbmFtZXNwYWNlcy9pbmtzY2FwZSINCiAgIHdpZHRoPSIyNSINCiAgIGhlaWdodD0iMjUiDQogICBpZD0ic3ZnMiINCiAgIHZlcnNpb249IjEuMSINCiAgIGlua3NjYXBlOnZlcnNpb249IjAuNDguMy4xIHI5ODg2Ig0KICAgc29kaXBvZGk6ZG9jbmFtZT0icGlsbGFyMi5zdmciPg0KICA8ZGVmcw0KICAgICBpZD0iZGVmczQiIC8+DQogIDxzb2RpcG9kaTpuYW1lZHZpZXcNCiAgICAgaWQ9ImJhc2UiDQogICAgIHBhZ2Vjb2xvcj0iI2ZmZmZmZiINCiAgICAgYm9yZGVyY29sb3I9IiM2NjY2NjYiDQogICAgIGJvcmRlcm9wYWNpdHk9IjEuMCINCiAgICAgaW5rc2NhcGU6cGFnZW9wYWNpdHk9IjAuMCINCiAgICAgaW5rc2NhcGU6cGFnZXNoYWRvdz0iMiINCiAgICAgaW5rc2NhcGU6em9vbT0iNS42NTY4NTQzIg0KICAgICBpbmtzY2FwZTpjeD0iMzAuMTk4NzA0Ig0KICAgICBpbmtzY2FwZTpjeT0iMjguMjAyNjE3Ig0KICAgICBpbmtzY2FwZTpkb2N1bWVudC11bml0cz0icHgiDQogICAgIGlua3NjYXBlOmN1cnJlbnQtbGF5ZXI9ImxheWVyMSINCiAgICAgc2hvd2dyaWQ9ImZhbHNlIg0KICAgICBpbmtzY2FwZTp3aW5kb3ctd2lkdGg9Ijk0OCINCiAgICAgaW5rc2NhcGU6d2luZG93LWhlaWdodD0iODIzIg0KICAgICBpbmtzY2FwZTp3aW5kb3cteD0iMzMwIg0KICAgICBpbmtzY2FwZTp3aW5kb3cteT0iMTQ5Ig0KICAgICBpbmtzY2FwZTp3aW5kb3ctbWF4aW1pemVkPSIwIiAvPg0KICA8bWV0YWRhdGENCiAgICAgaWQ9Im1ldGFkYXRhNyI+DQogICAgPHJkZjpSREY+DQogICAgICA8Y2M6V29yaw0KICAgICAgICAgcmRmOmFib3V0PSIiPg0KICAgICAgICA8ZGM6Zm9ybWF0PmltYWdlL3N2Zyt4bWw8L2RjOmZvcm1hdD4NCiAgICAgICAgPGRjOnR5cGUNCiAgICAgICAgICAgcmRmOnJlc291cmNlPSJodHRwOi8vcHVybC5vcmcvZGMvZGNtaXR5cGUvU3RpbGxJbWFnZSIgLz4NCiAgICAgICAgPGRjOnRpdGxlPjwvZGM6dGl0bGU+DQogICAgICA8L2NjOldvcms+DQogICAgPC9yZGY6UkRGPg0KICA8L21ldGFkYXRhPg0KICA8Zw0KICAgICBpbmtzY2FwZTpsYWJlbD0iTGF5ZXIgMSINCiAgICAgaW5rc2NhcGU6Z3JvdXBtb2RlPSJsYXllciINCiAgICAgaWQ9ImxheWVyMSINCiAgICAgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoMCwtMTAyNy4zNjIyKSI+DQogICAgPHBhdGgNCiAgICAgICBzdHlsZT0iZmlsbDojZmZmZmZmO3N0cm9rZS13aWR0aDoyO3N0cm9rZS1taXRlcmxpbWl0OjQ7c3Ryb2tlLWRhc2hhcnJheTpub25lIg0KICAgICAgIGQ9Ik0gMTIuMDMyNjE5LDIyLjg0MDQyNCBDIDExLjA5MTg2NSwyMi44MDYyODcgOS44MzM3NzY3LDIyLjU1MDc4OSA4Ljg4NjM4NDgsMjIuMjAxNDc1IDUuNzgyMDUyMywyMS4wNTY4NzEgMy4zMTExMDg1LDE4LjMzNzQzIDIuNDk0MjgxMSwxNS4xNjY1MzIgMi4xNzY0MzI4LDEzLjkzMjY1NSAyLjA3MzQzMjksMTIuMjQ1OTA0IDIuMjQ2MjA4MywxMS4xMDQwMzIgMi41OTExMDEyLDguODI0NjMzNiAzLjU3MTA1MDUsNi44Nzg2MzM2IDUuMTg4ODY4Niw1LjI2MDQ0NTkgNi4wMDYzOTEyLDQuNDQyNzM2NSA2LjgwMDQ3NywzLjg1NDk1MTMgNy43NTEzNjg2LDMuMzYzNjczOCAxMC4yNjIwNywyLjA2NjUyMTcgMTMuMDc3NjkxLDEuODU4MTY3MSAxNS43Nzk2MDEsMi43Njk1ODg1IGMgMy4yODU1OTcsMS4xMDgzMTM3IDUuODQ4NjU0LDMuODgwMjk0MyA2LjY5MzEsNy4yMzg2NzY1IDAuMzIzMzI5LDEuMjg1ODg1IDAuMzg2NzM4LDIuOTY0MDU0IDAuMTYwODUzLDQuMjU3MDY1IC0wLjU2NDcxLDMuMjMyNTEgLTIuNjM4ODEsNi4wMjEzMzYgLTUuNTc2Nzg0LDcuNDk4NTIgLTEuNTAyMjI2LDAuNzU1MzA1IC0zLjI5NDQ0LDEuMTM5MzQgLTUuMDI0MTUxLDEuMDc2NTc0IHoiDQogICAgICAgaWQ9InBhdGgzODQ0Ig0KICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci1jdXJ2YXR1cmU9IjAiDQogICAgICAgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoMCwxMDI3LjM2MjIpIiAvPg0KICAgIDxwYXRoDQogICAgICAgc29kaXBvZGk6dHlwZT0ic3BpcmFsIg0KICAgICAgIHN0eWxlPSJmaWxsOm5vbmU7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjFweDtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjptaXRlcjtzdHJva2Utb3BhY2l0eToxIg0KICAgICAgIGlkPSJwYXRoNDE4OSINCiAgICAgICBzb2RpcG9kaTpjeD0iMTIuMzc1Ig0KICAgICAgIHNvZGlwb2RpOmN5PSIxMiINCiAgICAgICBzb2RpcG9kaTpleHBhbnNpb249IjEiDQogICAgICAgc29kaXBvZGk6cmV2b2x1dGlvbj0iMyINCiAgICAgICBzb2RpcG9kaTpyYWRpdXM9IjEwLjUzOTM2MSINCiAgICAgICBzb2RpcG9kaTphcmd1bWVudD0iLTE3Ljg3MDA1MiINCiAgICAgICBzb2RpcG9kaTp0MD0iMCINCiAgICAgICBkPSJtIDEyLjM3NSwxMiBjIDAuMjk0NTYzLDAuNDM4NzExIC0wLjQ0NjA0NiwwLjYxMzUxIC0wLjcyOTE2NiwwLjQ4OTU4NCAtMC43NjcyMzgsLTAuMzM1ODMzIC0wLjY5NDIwMiwtMS4zODg3NzIgLTAuMjUwMDAyLC0xLjk0NzkxNyAwLjc5NDU3LC0xLjAwMDE3NzkgMi4zMTUxOTcsLTAuODM2NzIxNSAzLjE2NjY2NywtMC4wMTA0MiAxLjI0OTU2NywxLjIxMjYzMyAwLjk4NjE5OSwzLjI1NTE3NyAtMC4yMjkxNjQsNC4zODU0MTcgQyAxMi43MTM0NDgsMTYuNDIzMDk4IDEwLjEzMzIzOCwxNi4wNTU0NyA4LjcyOTE2ODIsMTQuNDQ3OTE5IDYuOTYyMjksMTIuNDI0OTggNy40MzYxMDYzLDkuMzAwNTEzOCA5LjQzNzQ5Nyw3LjYyNTAwMTkgMTEuODYxNDQ5LDUuNTk1NzMyNSAxNS41MzM1NjEsNi4xNzY3MjA0IDE3LjQ3OTE2NCw4LjU3MjkxMzEgMTkuNzcxOTkxLDExLjM5Njc0MyAxOS4wODMyNzEsMTUuNjE4NDc4IDE2LjI5MTY3MSwxNy44MzMzMzEgMTMuMDY4NjU4LDIwLjM5MDQ2NiA4LjI5NjA0MTIsMTkuNTkzNjY2IDUuODEyNTAyOCwxNi40MDYyNTUgMi45OTA1NDg3LDEyLjc4NDUxNSAzLjg5NTY1NzEsNy40NjAxNjYgNy40NzkxNjE2LDQuNzA4MzM2NSAxMS40OTkzMTIsMS42MjExOTk2IDE3LjM3NTk5NywyLjYzNDc3NTQgMjAuMzk1ODMsNi42MTQ1Nzc4IDIzLjc0ODQxNywxMS4wMzI5MTMgMjIuNjI2MjU5LDE3LjQ2MjM3NyAxOC4yNTAwMDYsMjAuNzQ5OTk2Ig0KICAgICAgIHRyYW5zZm9ybT0idHJhbnNsYXRlKDAsMTAyNy4zNjIyKSIgLz4NCiAgICA8cGF0aA0KICAgICAgIHNvZGlwb2RpOnR5cGU9ImFyYyINCiAgICAgICBzdHlsZT0iZmlsbDojZmZmZmZmIg0KICAgICAgIGlkPSJwYXRoMjk5MSINCiAgICAgICBzb2RpcG9kaTpjeD0iMTUuOTczMDM3Ig0KICAgICAgIHNvZGlwb2RpOmN5PSIyMC41MTc0NDgiDQogICAgICAgc29kaXBvZGk6cng9IjAuNTA1MDc2MjkiDQogICAgICAgc29kaXBvZGk6cnk9IjEuMTk5NTU2MSINCiAgICAgICBkPSJtIDE2LjQ3ODExMywyMC41MTc0NDggYyAwLDAuNjYyNDk3IC0wLjIyNjEzLDEuMTk5NTU3IC0wLjUwNTA3NiwxLjE5OTU1NyAtMC4yNzg5NDYsMCAtMC41MDUwNzcsLTAuNTM3MDYgLTAuNTA1MDc3LC0xLjE5OTU1NyAwLC0wLjY2MjQ5NiAwLjIyNjEzMSwtMS4xOTk1NTYgMC41MDUwNzcsLTEuMTk5NTU2IDAuMjc4OTQ2LDAgMC41MDUwNzYsMC41MzcwNiAwLjUwNTA3NiwxLjE5OTU1NiB6Ig0KICAgICAgIHRyYW5zZm9ybT0idHJhbnNsYXRlKDAsMTAyNy4zNjIyKSIgLz4NCiAgICA8cGF0aA0KICAgICAgIHNvZGlwb2RpOnR5cGU9ImFyYyINCiAgICAgICBzdHlsZT0iY29sb3I6IzAwMDAwMDtmaWxsOiNmZmZmZmY7ZmlsbC1vcGFjaXR5OjE7ZmlsbC1ydWxlOm5vbnplcm87c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjIuMTc3MjUxMTtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjptaXRlcjtzdHJva2UtbWl0ZXJsaW1pdDo0O3N0cm9rZS1vcGFjaXR5OjE7c3Ryb2tlLWRhc2hhcnJheTpub25lO3N0cm9rZS1kYXNob2Zmc2V0OjA7bWFya2VyOm5vbmU7dmlzaWJpbGl0eTp2aXNpYmxlO2Rpc3BsYXk6aW5saW5lO292ZXJmbG93OnZpc2libGU7ZW5hYmxlLWJhY2tncm91bmQ6YWNjdW11bGF0ZSINCiAgICAgICBpZD0icGF0aDMwMTciDQogICAgICAgc29kaXBvZGk6Y3g9IjEyLjQ2OTA3Ig0KICAgICAgIHNvZGlwb2RpOmN5PSIxMi40MDQ2NiINCiAgICAgICBzb2RpcG9kaTpyeD0iMTEuOTYzOTk0Ig0KICAgICAgIHNvZGlwb2RpOnJ5PSIxMi4wMjcxMjkiDQogICAgICAgZD0ibSAyNC40MzMwNjQsMTIuNDA0NjYgYyAwLDYuNjQyNCAtNS4zNTY0NjIsMTIuMDI3MTI5IC0xMS45NjM5OTQsMTIuMDI3MTI5IC02LjYwNzUzMSwwIC0xMS45NjM5OTM1OSwtNS4zODQ3MjkgLTExLjk2Mzk5MzU5LC0xMi4wMjcxMjkgMCwtNi42NDIzOTk4IDUuMzU2NDYyNTksLTEyLjAyNzEyODk1IDExLjk2Mzk5MzU5LC0xMi4wMjcxMjg5NSA2LjYwNzUzMiwwIDExLjk2Mzk5NCw1LjM4NDcyOTE1IDExLjk2Mzk5NCwxMi4wMjcxMjg5NSB6Ig0KICAgICAgIHRyYW5zZm9ybT0ibWF0cml4KDAuOTUyMjkxNjYsMCwwLDAuOTQ3NTcyMDYsMC41OTM2NDcyOCwxMDI4LjEzNzEpIiAvPg0KICAgIDxwYXRoDQogICAgICAgc3R5bGU9ImZpbGw6bm9uZTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MXB4O3N0cm9rZS1saW5lY2FwOmJ1dHQ7c3Ryb2tlLWxpbmVqb2luOm1pdGVyO3N0cm9rZS1vcGFjaXR5OjEiDQogICAgICAgZD0ibSAxLjcyMzU3MjgsMTIuNzU4MjE0IDIxLjUyMjU2MjIsMCINCiAgICAgICBpZD0icGF0aDUwNDEiDQogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLWN1cnZhdHVyZT0iMCINCiAgICAgICB0cmFuc2Zvcm09InRyYW5zbGF0ZSgwLDEwMjcuMzYyMikiIC8+DQogICAgPHBhdGgNCiAgICAgICBzdHlsZT0iZmlsbDpub25lO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDoxcHg7c3Ryb2tlLWxpbmVjYXA6YnV0dDtzdHJva2UtbGluZWpvaW46bWl0ZXI7c3Ryb2tlLW9wYWNpdHk6MSINCiAgICAgICBkPSJtIDEyLjQxODU2MywxLjY2NTQ3NjIgMCwyMS42MTA5NTA4Ig0KICAgICAgIGlkPSJwYXRoNTA0MyINCiAgICAgICBpbmtzY2FwZTpjb25uZWN0b3ItY3VydmF0dXJlPSIwIg0KICAgICAgIHRyYW5zZm9ybT0idHJhbnNsYXRlKDAsMTAyNy4zNjIyKSIgLz4NCiAgICA8cGF0aA0KICAgICAgIHN0eWxlPSJmaWxsOiMwMDAwMDA7ZmlsbC1vcGFjaXR5OjAuNjg1MDM5MzI5OTk5OTk5OTU7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMTc2Nzc2Njg5OTk5OTk5OTk7c3Ryb2tlLWxpbmVjYXA6cm91bmQ7c3Ryb2tlLWxpbmVqb2luOmJldmVsO3N0cm9rZS1taXRlcmxpbWl0OjQ7c3Ryb2tlLW9wYWNpdHk6MTtzdHJva2UtZGFzaGFycmF5Om5vbmUiDQogICAgICAgZD0iTSAyLjE2MDMxNzIsMTEuOTQwOTA5IEMgMi4xNjA0NzI2LDExLjgwNzIyMSAyLjIyMjMzNTgsMTEuMzQ0ODk3IDIuMjk3NzkxMSwxMC45MTM1MjIgMi45MDI0MjA3LDcuNDU2ODc0MiA1LjA0MTc2MDIsNC42NDUyNDAxIDguMTg5Njk0MiwzLjE3MDA2ODUgOS4wOTAyOTg4LDIuNzQ4MDMwOSAxMC4zNjQzMTYsMi4zOTA4NjYgMTEuMjQxOTM4LDIuMzE0Mzg2IGwgMC42NDA4MTUsLTAuMDU1ODQ0IDAsNC45NjI3MTczIDAsNC45NjI3MTc3IC00Ljg2MTM1OSwwIC00Ljg2MTM1OTEsMCAyLjgxOWUtNCwtMC4yNDMwNjggNGUtNywwIHoiDQogICAgICAgaWQ9InBhdGg1MDYxIg0KICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci1jdXJ2YXR1cmU9IjAiDQogICAgICAgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoMCwxMDI3LjM2MjIpIiAvPg0KICAgIDxwYXRoDQogICAgICAgc3R5bGU9ImZpbGw6IzAwMDAwMDtmaWxsLW9wYWNpdHk6MC42ODUwMzkzMztzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4xNzY3NzY2OTtzdHJva2UtbGluZWNhcDpyb3VuZDtzdHJva2UtbGluZWpvaW46YmV2ZWw7c3Ryb2tlLW1pdGVybGltaXQ6NDtzdHJva2Utb3BhY2l0eToxO3N0cm9rZS1kYXNoYXJyYXk6bm9uZSINCiAgICAgICBkPSJtIDEyLjk0MzQxMywxOC4wNjE4MDIgMCwtNC43Mjg3NzcgNC45MTA5NjksMCA0LjkxMDk3LDAgLTAuMDU4MzQsMC40MTk4NDUgYyAtMC41NDMyMjgsMy45MDk2NzYgLTMuMDY3MDY2LDcuMDg3MjAzIC02LjcyMTg2LDguNDYyODY0IC0wLjY5MTI0LDAuMjYwMTgyIC0yLjE1ODIyNCwwLjU3NDg0NCAtMi42Nzk5NzcsMC41NzQ4NDQgbCAtMC4zNjE3NjYsMCAwLC00LjcyODc3NiB6Ig0KICAgICAgIGlkPSJwYXRoNTA2MyINCiAgICAgICBpbmtzY2FwZTpjb25uZWN0b3ItY3VydmF0dXJlPSIwIg0KICAgICAgIHRyYW5zZm9ybT0idHJhbnNsYXRlKDAsMTAyNy4zNjIyKSIgLz4NCiAgPC9nPg0KPC9zdmc+DQo=" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="0.2" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="3" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="7">
        <layer locked="0" class="SvgMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="229,182,54,255" k="color"/>
          <prop v="0" k="fixedAspectRatio"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="base64:PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0iVVRGLTgiIHN0YW5kYWxvbmU9Im5vIj8+DQo8IS0tIENyZWF0ZWQgd2l0aCBJbmtzY2FwZSAoaHR0cDovL3d3dy5pbmtzY2FwZS5vcmcvKSAtLT4NCg0KPHN2Zw0KICAgeG1sbnM6ZGM9Imh0dHA6Ly9wdXJsLm9yZy9kYy9lbGVtZW50cy8xLjEvIg0KICAgeG1sbnM6Y2M9Imh0dHA6Ly9jcmVhdGl2ZWNvbW1vbnMub3JnL25zIyINCiAgIHhtbG5zOnJkZj0iaHR0cDovL3d3dy53My5vcmcvMTk5OS8wMi8yMi1yZGYtc3ludGF4LW5zIyINCiAgIHhtbG5zOnN2Zz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciDQogICB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciDQogICB4bWxuczpzb2RpcG9kaT0iaHR0cDovL3NvZGlwb2RpLnNvdXJjZWZvcmdlLm5ldC9EVEQvc29kaXBvZGktMC5kdGQiDQogICB4bWxuczppbmtzY2FwZT0iaHR0cDovL3d3dy5pbmtzY2FwZS5vcmcvbmFtZXNwYWNlcy9pbmtzY2FwZSINCiAgIHdpZHRoPSIyNSINCiAgIGhlaWdodD0iMjUiDQogICBpZD0ic3ZnMiINCiAgIHZlcnNpb249IjEuMSINCiAgIGlua3NjYXBlOnZlcnNpb249IjAuNDguMy4xIHI5ODg2Ig0KICAgc29kaXBvZGk6ZG9jbmFtZT0icGlsbGFyNi5zdmciPg0KICA8ZGVmcw0KICAgICBpZD0iZGVmczQiIC8+DQogIDxzb2RpcG9kaTpuYW1lZHZpZXcNCiAgICAgaWQ9ImJhc2UiDQogICAgIHBhZ2Vjb2xvcj0iI2ZmZmZmZiINCiAgICAgYm9yZGVyY29sb3I9IiM2NjY2NjYiDQogICAgIGJvcmRlcm9wYWNpdHk9IjEuMCINCiAgICAgaW5rc2NhcGU6cGFnZW9wYWNpdHk9IjAuMCINCiAgICAgaW5rc2NhcGU6cGFnZXNoYWRvdz0iMiINCiAgICAgaW5rc2NhcGU6em9vbT0iNS42NTY4NTQzIg0KICAgICBpbmtzY2FwZTpjeD0iMzAuMTk4NzA0Ig0KICAgICBpbmtzY2FwZTpjeT0iMjguMjAyNjE3Ig0KICAgICBpbmtzY2FwZTpkb2N1bWVudC11bml0cz0icHgiDQogICAgIGlua3NjYXBlOmN1cnJlbnQtbGF5ZXI9ImxheWVyMSINCiAgICAgc2hvd2dyaWQ9ImZhbHNlIg0KICAgICBpbmtzY2FwZTp3aW5kb3ctd2lkdGg9Ijk0OCINCiAgICAgaW5rc2NhcGU6d2luZG93LWhlaWdodD0iODIzIg0KICAgICBpbmtzY2FwZTp3aW5kb3cteD0iMzMwIg0KICAgICBpbmtzY2FwZTp3aW5kb3cteT0iMTQ5Ig0KICAgICBpbmtzY2FwZTp3aW5kb3ctbWF4aW1pemVkPSIwIiAvPg0KICA8bWV0YWRhdGENCiAgICAgaWQ9Im1ldGFkYXRhNyI+DQogICAgPHJkZjpSREY+DQogICAgICA8Y2M6V29yaw0KICAgICAgICAgcmRmOmFib3V0PSIiPg0KICAgICAgICA8ZGM6Zm9ybWF0PmltYWdlL3N2Zyt4bWw8L2RjOmZvcm1hdD4NCiAgICAgICAgPGRjOnR5cGUNCiAgICAgICAgICAgcmRmOnJlc291cmNlPSJodHRwOi8vcHVybC5vcmcvZGMvZGNtaXR5cGUvU3RpbGxJbWFnZSIgLz4NCiAgICAgICAgPGRjOnRpdGxlPjwvZGM6dGl0bGU+DQogICAgICA8L2NjOldvcms+DQogICAgPC9yZGY6UkRGPg0KICA8L21ldGFkYXRhPg0KICA8Zw0KICAgICBpbmtzY2FwZTpsYWJlbD0iTGF5ZXIgMSINCiAgICAgaW5rc2NhcGU6Z3JvdXBtb2RlPSJsYXllciINCiAgICAgaWQ9ImxheWVyMSINCiAgICAgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoMCwtMTAyNy4zNjIyKSI+DQogICAgPHBhdGgNCiAgICAgICBzdHlsZT0iZmlsbDojZmZmZmZmO3N0cm9rZS13aWR0aDoyO3N0cm9rZS1taXRlcmxpbWl0OjQ7c3Ryb2tlLWRhc2hhcnJheTpub25lIg0KICAgICAgIGQ9Ik0gMTIuMDMyNjE5LDIyLjg0MDQyNCBDIDExLjA5MTg2NSwyMi44MDYyODcgOS44MzM3NzY3LDIyLjU1MDc4OSA4Ljg4NjM4NDgsMjIuMjAxNDc1IDUuNzgyMDUyMywyMS4wNTY4NzEgMy4zMTExMDg1LDE4LjMzNzQzIDIuNDk0MjgxMSwxNS4xNjY1MzIgMi4xNzY0MzI4LDEzLjkzMjY1NSAyLjA3MzQzMjksMTIuMjQ1OTA0IDIuMjQ2MjA4MywxMS4xMDQwMzIgMi41OTExMDEyLDguODI0NjMzNiAzLjU3MTA1MDUsNi44Nzg2MzM2IDUuMTg4ODY4Niw1LjI2MDQ0NTkgNi4wMDYzOTEyLDQuNDQyNzM2NSA2LjgwMDQ3NywzLjg1NDk1MTMgNy43NTEzNjg2LDMuMzYzNjczOCAxMC4yNjIwNywyLjA2NjUyMTcgMTMuMDc3NjkxLDEuODU4MTY3MSAxNS43Nzk2MDEsMi43Njk1ODg1IGMgMy4yODU1OTcsMS4xMDgzMTM3IDUuODQ4NjU0LDMuODgwMjk0MyA2LjY5MzEsNy4yMzg2NzY1IDAuMzIzMzI5LDEuMjg1ODg1IDAuMzg2NzM4LDIuOTY0MDU0IDAuMTYwODUzLDQuMjU3MDY1IC0wLjU2NDcxLDMuMjMyNTEgLTIuNjM4ODEsNi4wMjEzMzYgLTUuNTc2Nzg0LDcuNDk4NTIgLTEuNTAyMjI2LDAuNzU1MzA1IC0zLjI5NDQ0LDEuMTM5MzQgLTUuMDI0MTUxLDEuMDc2NTc0IHoiDQogICAgICAgaWQ9InBhdGgzODQ0Ig0KICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci1jdXJ2YXR1cmU9IjAiDQogICAgICAgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoMCwxMDI3LjM2MjIpIiAvPg0KICAgIDxwYXRoDQogICAgICAgc29kaXBvZGk6dHlwZT0ic3BpcmFsIg0KICAgICAgIHN0eWxlPSJmaWxsOm5vbmU7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjFweDtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjptaXRlcjtzdHJva2Utb3BhY2l0eToxIg0KICAgICAgIGlkPSJwYXRoNDE4OSINCiAgICAgICBzb2RpcG9kaTpjeD0iMTIuMzc1Ig0KICAgICAgIHNvZGlwb2RpOmN5PSIxMiINCiAgICAgICBzb2RpcG9kaTpleHBhbnNpb249IjEiDQogICAgICAgc29kaXBvZGk6cmV2b2x1dGlvbj0iMyINCiAgICAgICBzb2RpcG9kaTpyYWRpdXM9IjEwLjUzOTM2MSINCiAgICAgICBzb2RpcG9kaTphcmd1bWVudD0iLTE3Ljg3MDA1MiINCiAgICAgICBzb2RpcG9kaTp0MD0iMCINCiAgICAgICBkPSJtIDEyLjM3NSwxMiBjIDAuMjk0NTYzLDAuNDM4NzExIC0wLjQ0NjA0NiwwLjYxMzUxIC0wLjcyOTE2NiwwLjQ4OTU4NCAtMC43NjcyMzgsLTAuMzM1ODMzIC0wLjY5NDIwMiwtMS4zODg3NzIgLTAuMjUwMDAyLC0xLjk0NzkxNyAwLjc5NDU3LC0xLjAwMDE3NzkgMi4zMTUxOTcsLTAuODM2NzIxNSAzLjE2NjY2NywtMC4wMTA0MiAxLjI0OTU2NywxLjIxMjYzMyAwLjk4NjE5OSwzLjI1NTE3NyAtMC4yMjkxNjQsNC4zODU0MTcgQyAxMi43MTM0NDgsMTYuNDIzMDk4IDEwLjEzMzIzOCwxNi4wNTU0NyA4LjcyOTE2ODIsMTQuNDQ3OTE5IDYuOTYyMjksMTIuNDI0OTggNy40MzYxMDYzLDkuMzAwNTEzOCA5LjQzNzQ5Nyw3LjYyNTAwMTkgMTEuODYxNDQ5LDUuNTk1NzMyNSAxNS41MzM1NjEsNi4xNzY3MjA0IDE3LjQ3OTE2NCw4LjU3MjkxMzEgMTkuNzcxOTkxLDExLjM5Njc0MyAxOS4wODMyNzEsMTUuNjE4NDc4IDE2LjI5MTY3MSwxNy44MzMzMzEgMTMuMDY4NjU4LDIwLjM5MDQ2NiA4LjI5NjA0MTIsMTkuNTkzNjY2IDUuODEyNTAyOCwxNi40MDYyNTUgMi45OTA1NDg3LDEyLjc4NDUxNSAzLjg5NTY1NzEsNy40NjAxNjYgNy40NzkxNjE2LDQuNzA4MzM2NSAxMS40OTkzMTIsMS42MjExOTk2IDE3LjM3NTk5NywyLjYzNDc3NTQgMjAuMzk1ODMsNi42MTQ1Nzc4IDIzLjc0ODQxNywxMS4wMzI5MTMgMjIuNjI2MjU5LDE3LjQ2MjM3NyAxOC4yNTAwMDYsMjAuNzQ5OTk2Ig0KICAgICAgIHRyYW5zZm9ybT0idHJhbnNsYXRlKDAsMTAyNy4zNjIyKSIgLz4NCiAgICA8cGF0aA0KICAgICAgIHNvZGlwb2RpOnR5cGU9ImFyYyINCiAgICAgICBzdHlsZT0iZmlsbDojZmZmZmZmIg0KICAgICAgIGlkPSJwYXRoMjk5MSINCiAgICAgICBzb2RpcG9kaTpjeD0iMTUuOTczMDM3Ig0KICAgICAgIHNvZGlwb2RpOmN5PSIyMC41MTc0NDgiDQogICAgICAgc29kaXBvZGk6cng9IjAuNTA1MDc2MjkiDQogICAgICAgc29kaXBvZGk6cnk9IjEuMTk5NTU2MSINCiAgICAgICBkPSJtIDE2LjQ3ODExMywyMC41MTc0NDggYyAwLDAuNjYyNDk3IC0wLjIyNjEzLDEuMTk5NTU3IC0wLjUwNTA3NiwxLjE5OTU1NyAtMC4yNzg5NDYsMCAtMC41MDUwNzcsLTAuNTM3MDYgLTAuNTA1MDc3LC0xLjE5OTU1NyAwLC0wLjY2MjQ5NiAwLjIyNjEzMSwtMS4xOTk1NTYgMC41MDUwNzcsLTEuMTk5NTU2IDAuMjc4OTQ2LDAgMC41MDUwNzYsMC41MzcwNiAwLjUwNTA3NiwxLjE5OTU1NiB6Ig0KICAgICAgIHRyYW5zZm9ybT0idHJhbnNsYXRlKDAsMTAyNy4zNjIyKSIgLz4NCiAgICA8cGF0aA0KICAgICAgIHNvZGlwb2RpOnR5cGU9ImFyYyINCiAgICAgICBzdHlsZT0iY29sb3I6IzAwMDAwMDtmaWxsOiNmZmZmZmY7ZmlsbC1vcGFjaXR5OjE7ZmlsbC1ydWxlOm5vbnplcm87c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjIuMTc3MjUxMTtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjptaXRlcjtzdHJva2UtbWl0ZXJsaW1pdDo0O3N0cm9rZS1vcGFjaXR5OjE7c3Ryb2tlLWRhc2hhcnJheTpub25lO3N0cm9rZS1kYXNob2Zmc2V0OjA7bWFya2VyOm5vbmU7dmlzaWJpbGl0eTp2aXNpYmxlO2Rpc3BsYXk6aW5saW5lO292ZXJmbG93OnZpc2libGU7ZW5hYmxlLWJhY2tncm91bmQ6YWNjdW11bGF0ZSINCiAgICAgICBpZD0icGF0aDMwMTciDQogICAgICAgc29kaXBvZGk6Y3g9IjEyLjQ2OTA3Ig0KICAgICAgIHNvZGlwb2RpOmN5PSIxMi40MDQ2NiINCiAgICAgICBzb2RpcG9kaTpyeD0iMTEuOTYzOTk0Ig0KICAgICAgIHNvZGlwb2RpOnJ5PSIxMi4wMjcxMjkiDQogICAgICAgZD0ibSAyNC40MzMwNjQsMTIuNDA0NjYgYyAwLDYuNjQyNCAtNS4zNTY0NjIsMTIuMDI3MTI5IC0xMS45NjM5OTQsMTIuMDI3MTI5IC02LjYwNzUzMSwwIC0xMS45NjM5OTM1OSwtNS4zODQ3MjkgLTExLjk2Mzk5MzU5LC0xMi4wMjcxMjkgMCwtNi42NDIzOTk4IDUuMzU2NDYyNTksLTEyLjAyNzEyODk1IDExLjk2Mzk5MzU5LC0xMi4wMjcxMjg5NSA2LjYwNzUzMiwwIDExLjk2Mzk5NCw1LjM4NDcyOTE1IDExLjk2Mzk5NCwxMi4wMjcxMjg5NSB6Ig0KICAgICAgIHRyYW5zZm9ybT0ibWF0cml4KDAuOTUyMjkxNjYsMCwwLDAuOTQ3NTcyMDYsMC41OTM2NDcyOCwxMDI4LjEzNzEpIiAvPg0KICAgIDxwYXRoDQogICAgICAgc3R5bGU9ImZpbGw6IzgwODAwMDtmaWxsLW9wYWNpdHk6MC42ODUwMzkzMztzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4zNTM1NTMzODtzdHJva2UtbGluZWNhcDpyb3VuZDtzdHJva2UtbGluZWpvaW46YmV2ZWw7c3Ryb2tlLW1pdGVybGltaXQ6NDtzdHJva2Utb3BhY2l0eToxO3N0cm9rZS1kYXNoYXJyYXk6bm9uZSINCiAgICAgICBkPSJtIDkuOTgzMzk2LDIyLjQ2ODE5IGMgLTQuMzkxOTksLTEuMDYzMTkyIC03LjcxNTQwOTQsLTUuMzA5MjIgLTcuNzE1NDA5NCwtOS44NTcyNjkgMCwtMS43NjE1ODUgMC4yNjAyNDkxLC0yLjk0MjY2NDUgMC45Nzk4NDQ2LC00LjQ0Njc5NjEgQyA0LjYzMjU0NzcsNS4yNjk3MjcgNy4zMDI0NTc3LDMuMTQ4MzQ5MiAxMC4zODIxNzUsMi40OTU1MzA1IDE3LjQzMTU5OSwxLjAwMTIzODcgMjMuOTk1NjM1LDcuNDU2NTk0MiAyMi41Mjc0MywxNC40Mzk2OTggYyAtMC44MTYwMjksMy44ODEyMTYgLTMuODQ1NDY4LDcuMDgwNyAtNy42MTI4NTYsOC4wNDAxNzMgLTEuMjkyODk3LDAuMzI5MjczIC0zLjU0NDc0OSwwLjMyMzkzOCAtNC45MzExNzgsLTAuMDExNjggbCAwLDRlLTYgeiINCiAgICAgICBpZD0icGF0aDUwOTAiDQogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLWN1cnZhdHVyZT0iMCINCiAgICAgICB0cmFuc2Zvcm09InRyYW5zbGF0ZSgwLDEwMjcuMzYyMikiIC8+DQogIDwvZz4NCjwvc3ZnPg0K" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="2" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="8">
        <layer locked="0" class="SvgMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="225,89,137,255" k="color"/>
          <prop v="0" k="fixedAspectRatio"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="base64:PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0iVVRGLTgiIHN0YW5kYWxvbmU9Im5vIj8+DQo8IS0tIENyZWF0ZWQgd2l0aCBJbmtzY2FwZSAoaHR0cDovL3d3dy5pbmtzY2FwZS5vcmcvKSAtLT4NCg0KPHN2Zw0KICAgeG1sbnM6ZGM9Imh0dHA6Ly9wdXJsLm9yZy9kYy9lbGVtZW50cy8xLjEvIg0KICAgeG1sbnM6Y2M9Imh0dHA6Ly9jcmVhdGl2ZWNvbW1vbnMub3JnL25zIyINCiAgIHhtbG5zOnJkZj0iaHR0cDovL3d3dy53My5vcmcvMTk5OS8wMi8yMi1yZGYtc3ludGF4LW5zIyINCiAgIHhtbG5zOnN2Zz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciDQogICB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciDQogICB4bWxuczpzb2RpcG9kaT0iaHR0cDovL3NvZGlwb2RpLnNvdXJjZWZvcmdlLm5ldC9EVEQvc29kaXBvZGktMC5kdGQiDQogICB4bWxuczppbmtzY2FwZT0iaHR0cDovL3d3dy5pbmtzY2FwZS5vcmcvbmFtZXNwYWNlcy9pbmtzY2FwZSINCiAgIHdpZHRoPSIyNSINCiAgIGhlaWdodD0iMjUiDQogICBpZD0ic3ZnMiINCiAgIHZlcnNpb249IjEuMSINCiAgIGlua3NjYXBlOnZlcnNpb249IjAuNDguNCByOTkzOSINCiAgIHNvZGlwb2RpOmRvY25hbWU9InBpbGxhcjQuc3ZnIj4NCiAgPGRlZnMNCiAgICAgaWQ9ImRlZnM0IiAvPg0KICA8c29kaXBvZGk6bmFtZWR2aWV3DQogICAgIGlkPSJiYXNlIg0KICAgICBwYWdlY29sb3I9IiNmZmZmZmYiDQogICAgIGJvcmRlcmNvbG9yPSIjNjY2NjY2Ig0KICAgICBib3JkZXJvcGFjaXR5PSIxLjAiDQogICAgIGlua3NjYXBlOnBhZ2VvcGFjaXR5PSIwLjAiDQogICAgIGlua3NjYXBlOnBhZ2VzaGFkb3c9IjIiDQogICAgIGlua3NjYXBlOnpvb209IjE2Ig0KICAgICBpbmtzY2FwZTpjeD0iMTMuOTA4NCINCiAgICAgaW5rc2NhcGU6Y3k9IjE1LjczMDQ3MiINCiAgICAgaW5rc2NhcGU6ZG9jdW1lbnQtdW5pdHM9InB4Ig0KICAgICBpbmtzY2FwZTpjdXJyZW50LWxheWVyPSJsYXllcjEiDQogICAgIHNob3dncmlkPSJmYWxzZSINCiAgICAgaW5rc2NhcGU6d2luZG93LXdpZHRoPSI5NDAiDQogICAgIGlua3NjYXBlOndpbmRvdy1oZWlnaHQ9IjgyMyINCiAgICAgaW5rc2NhcGU6d2luZG93LXg9IjE0MCINCiAgICAgaW5rc2NhcGU6d2luZG93LXk9IjkwIg0KICAgICBpbmtzY2FwZTp3aW5kb3ctbWF4aW1pemVkPSIwIiAvPg0KICA8bWV0YWRhdGENCiAgICAgaWQ9Im1ldGFkYXRhNyI+DQogICAgPHJkZjpSREY+DQogICAgICA8Y2M6V29yaw0KICAgICAgICAgcmRmOmFib3V0PSIiPg0KICAgICAgICA8ZGM6Zm9ybWF0PmltYWdlL3N2Zyt4bWw8L2RjOmZvcm1hdD4NCiAgICAgICAgPGRjOnR5cGUNCiAgICAgICAgICAgcmRmOnJlc291cmNlPSJodHRwOi8vcHVybC5vcmcvZGMvZGNtaXR5cGUvU3RpbGxJbWFnZSIgLz4NCiAgICAgICAgPGRjOnRpdGxlIC8+DQogICAgICA8L2NjOldvcms+DQogICAgPC9yZGY6UkRGPg0KICA8L21ldGFkYXRhPg0KICA8Zw0KICAgICBpbmtzY2FwZTpsYWJlbD0iTGF5ZXIgMSINCiAgICAgaW5rc2NhcGU6Z3JvdXBtb2RlPSJsYXllciINCiAgICAgaWQ9ImxheWVyMSINCiAgICAgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoMCwtMTAyNy4zNjIyKSI+DQogICAgPHBhdGgNCiAgICAgICBzb2RpcG9kaTp0eXBlPSJhcmMiDQogICAgICAgc3R5bGU9ImZpbGw6I2ZmZmZmZiINCiAgICAgICBpZD0icGF0aDI5OTEiDQogICAgICAgc29kaXBvZGk6Y3g9IjE1Ljk3MzAzNyINCiAgICAgICBzb2RpcG9kaTpjeT0iMjAuNTE3NDQ4Ig0KICAgICAgIHNvZGlwb2RpOnJ4PSIwLjUwNTA3NjI5Ig0KICAgICAgIHNvZGlwb2RpOnJ5PSIxLjE5OTU1NjEiDQogICAgICAgZD0ibSAxNi40NzgxMTMsMjAuNTE3NDQ4IGMgMCwwLjY2MjQ5NyAtMC4yMjYxMywxLjE5OTU1NyAtMC41MDUwNzYsMS4xOTk1NTcgLTAuMjc4OTQ2LDAgLTAuNTA1MDc3LC0wLjUzNzA2IC0wLjUwNTA3NywtMS4xOTk1NTcgMCwtMC42NjI0OTYgMC4yMjYxMzEsLTEuMTk5NTU2IDAuNTA1MDc3LC0xLjE5OTU1NiAwLjI3ODk0NiwwIDAuNTA1MDc2LDAuNTM3MDYgMC41MDUwNzYsMS4xOTk1NTYgeiINCiAgICAgICB0cmFuc2Zvcm09InRyYW5zbGF0ZSgwLDEwMjcuMzYyMikiIC8+DQogICAgPHBhdGgNCiAgICAgICBzb2RpcG9kaTp0eXBlPSJzdGFyIg0KICAgICAgIHN0eWxlPSJmaWxsOiNmZmZmZjk7ZmlsbC1vcGFjaXR5OjAuNjg1MDM5MzM7ZmlsbC1ydWxlOm5vbnplcm87c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuOTY2NjAzMzQ7c3Ryb2tlLWxpbmVjYXA6YnV0dDtzdHJva2UtbGluZWpvaW46YmV2ZWw7c3Ryb2tlLW1pdGVybGltaXQ6NDtzdHJva2Utb3BhY2l0eToxO3N0cm9rZS1kYXNoYXJyYXk6bm9uZSINCiAgICAgICBpZD0icGF0aDQ5NTYiDQogICAgICAgc29kaXBvZGk6c2lkZXM9IjUiDQogICAgICAgc29kaXBvZGk6Y3g9IjExLjkzNzUiDQogICAgICAgc29kaXBvZGk6Y3k9IjEyLjMxMjUiDQogICAgICAgc29kaXBvZGk6cjE9IjcuMjMyNzY3NiINCiAgICAgICBzb2RpcG9kaTpyMj0iMi44NDU5NjQzIg0KICAgICAgIHNvZGlwb2RpOmFyZzE9IjAuOTQ0NjA0NDYiDQogICAgICAgc29kaXBvZGk6YXJnMj0iMi44MDYyNTUxIg0KICAgICAgIGlua3NjYXBlOmZsYXRzaWRlZD0iZmFsc2UiDQogICAgICAgaW5rc2NhcGU6cm91bmRlZD0iMCINCiAgICAgICBpbmtzY2FwZTpyYW5kb21pemVkPSIwIg0KICAgICAgIGQ9Im0gMTYuMTc2MzYsMTguMTcyOTYgLTYuOTI2MzAxOSwtNC45MjM4ODggLTEuNTc2MzA2Niw0LjkwNTgwNiAyLjU0MjU0OTUsLTguMTA4ODcgLTUuMTUyODAzLDAuMDE2ODIgOC40OTc2ODUsLTAuMDg3NjcgLTEuNjA4MzAxLC00Ljg5NTQwOTQgMi43MDkzMDgsOC4wNTQ2ODcyIDQuMTU4ODE4LC0zLjA0MjM1IC02LjgyMzI0LDUuMDY1NzQgeiINCiAgICAgICB0cmFuc2Zvcm09Im1hdHJpeCgxLjY5NzQ1NDYsMCwwLDEuNjk3NDU0NiwtNy41NTIzNDY4LDEwMTkuNzcwMikiDQogICAgICAgaW5rc2NhcGU6dHJhbnNmb3JtLWNlbnRlci14PSIwLjQ3MjUwMDUiDQogICAgICAgaW5rc2NhcGU6dHJhbnNmb3JtLWNlbnRlci15PSItMS4xNTkzMDAzIiAvPg0KICA8L2c+DQo8L3N2Zz4NCg==" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="3" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
      <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="9">
        <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
          <prop v="0" k="angle"/>
          <prop v="48,128,230,255" k="color"/>
          <prop v="1" k="horizontal_anchor_point"/>
          <prop v="bevel" k="joinstyle"/>
          <prop v="circle" k="name"/>
          <prop v="0,0" k="offset"/>
          <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
          <prop v="MM" k="offset_unit"/>
          <prop v="35,35,35,255" k="outline_color"/>
          <prop v="solid" k="outline_style"/>
          <prop v="0" k="outline_width"/>
          <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
          <prop v="MM" k="outline_width_unit"/>
          <prop v="diameter" k="scale_method"/>
          <prop v="1" k="size"/>
          <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
          <prop v="MM" k="size_unit"/>
          <prop v="1" k="vertical_anchor_point"/>
          <data_defined_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
    </symbols>
    <effect type="effectStack" enabled="1">
      <effect type="dropShadow">
        <prop v="13" k="blend_mode"/>
        <prop v="2.645" k="blur_level"/>
        <prop v="MM" k="blur_unit"/>
        <prop v="3x:0,0,0,0,0,0" k="blur_unit_scale"/>
        <prop v="0,0,0,255" k="color"/>
        <prop v="2" k="draw_mode"/>
        <prop v="1" k="enabled"/>
        <prop v="135" k="offset_angle"/>
        <prop v="2" k="offset_distance"/>
        <prop v="MM" k="offset_unit"/>
        <prop v="3x:0,0,0,0,0,0" k="offset_unit_scale"/>
        <prop v="1" k="opacity"/>
      </effect>
      <effect type="outerGlow">
        <prop v="0" k="blend_mode"/>
        <prop v="2.645" k="blur_level"/>
        <prop v="MM" k="blur_unit"/>
        <prop v="3x:0,0,0,0,0,0" k="blur_unit_scale"/>
        <prop v="0,0,255,255" k="color1"/>
        <prop v="0,255,0,255" k="color2"/>
        <prop v="0" k="color_type"/>
        <prop v="0" k="discrete"/>
        <prop v="2" k="draw_mode"/>
        <prop v="1" k="enabled"/>
        <prop v="0.5" k="opacity"/>
        <prop v="gradient" k="rampType"/>
        <prop v="255,255,255,255" k="single_color"/>
        <prop v="2" k="spread"/>
        <prop v="MM" k="spread_unit"/>
        <prop v="3x:0,0,0,0,0,0" k="spread_unit_scale"/>
      </effect>
      <effect type="drawSource">
        <prop v="0" k="blend_mode"/>
        <prop v="2" k="draw_mode"/>
        <prop v="1" k="enabled"/>
        <prop v="1" k="opacity"/>
      </effect>
      <effect type="innerShadow">
        <prop v="13" k="blend_mode"/>
        <prop v="2.645" k="blur_level"/>
        <prop v="MM" k="blur_unit"/>
        <prop v="3x:0,0,0,0,0,0" k="blur_unit_scale"/>
        <prop v="208,132,0,255" k="color"/>
        <prop v="2" k="draw_mode"/>
        <prop v="1" k="enabled"/>
        <prop v="135" k="offset_angle"/>
        <prop v="2" k="offset_distance"/>
        <prop v="MM" k="offset_unit"/>
        <prop v="3x:0,0,0,0,0,0" k="offset_unit_scale"/>
        <prop v="1" k="opacity"/>
      </effect>
      <effect type="innerGlow">
        <prop v="0" k="blend_mode"/>
        <prop v="2.645" k="blur_level"/>
        <prop v="MM" k="blur_unit"/>
        <prop v="3x:0,0,0,0,0,0" k="blur_unit_scale"/>
        <prop v="0,0,255,255" k="color1"/>
        <prop v="0,255,0,255" k="color2"/>
        <prop v="0" k="color_type"/>
        <prop v="0" k="discrete"/>
        <prop v="2" k="draw_mode"/>
        <prop v="0" k="enabled"/>
        <prop v="0.5" k="opacity"/>
        <prop v="gradient" k="rampType"/>
        <prop v="255,255,255,255" k="single_color"/>
        <prop v="2" k="spread"/>
        <prop v="MM" k="spread_unit"/>
        <prop v="3x:0,0,0,0,0,0" k="spread_unit_scale"/>
      </effect>
    </effect>
  </renderer-v2>
  <labeling type="simple">
    <settings calloutType="simple">
      <text-style fieldName="number" fontSize="10" blendMode="0" textColor="0,0,0,255" fontFamily="MS Shell Dlg 2" textOpacity="1" fontItalic="0" fontLetterSpacing="0" textOrientation="horizontal" fontWordSpacing="0" fontWeight="50" fontSizeUnit="Point" fontCapitals="0" previewBkgrdColor="255,255,255,255" multilineHeight="1" fontKerning="1" fontUnderline="0" namedStyle="Normal" fontSizeMapUnitScale="3x:0,0,0,0,0,0" useSubstitutions="0" isExpression="0" fontStrikeout="0">
        <text-buffer bufferBlendMode="0" bufferDraw="0" bufferOpacity="1" bufferSize="1" bufferColor="255,255,255,255" bufferSizeMapUnitScale="3x:0,0,0,0,0,0" bufferSizeUnits="MM" bufferNoFill="1" bufferJoinStyle="128"/>
        <background shapeOffsetMapUnitScale="3x:0,0,0,0,0,0" shapeSizeType="0" shapeSizeMapUnitScale="3x:0,0,0,0,0,0" shapeRotation="0" shapeSizeX="0" shapeDraw="0" shapeRadiiMapUnitScale="3x:0,0,0,0,0,0" shapeBorderWidthUnit="MM" shapeSVGFile="" shapeOffsetX="0" shapeBlendMode="0" shapeRadiiY="0" shapeType="0" shapeBorderColor="128,128,128,255" shapeRadiiUnit="MM" shapeBorderWidthMapUnitScale="3x:0,0,0,0,0,0" shapeJoinStyle="64" shapeBorderWidth="0" shapeRadiiX="0" shapeSizeUnit="MM" shapeOpacity="1" shapeOffsetUnit="MM" shapeFillColor="255,255,255,255" shapeRotationType="0" shapeSizeY="0" shapeOffsetY="0">
          <symbol clip_to_extent="1" alpha="1" type="marker" force_rhr="0" name="markerSymbol">
            <layer locked="0" class="SimpleMarker" pass="0" enabled="1">
              <prop v="0" k="angle"/>
              <prop v="213,180,60,255" k="color"/>
              <prop v="1" k="horizontal_anchor_point"/>
              <prop v="bevel" k="joinstyle"/>
              <prop v="circle" k="name"/>
              <prop v="0,0" k="offset"/>
              <prop v="3x:0,0,0,0,0,0" k="offset_map_unit_scale"/>
              <prop v="MM" k="offset_unit"/>
              <prop v="35,35,35,255" k="outline_color"/>
              <prop v="solid" k="outline_style"/>
              <prop v="0" k="outline_width"/>
              <prop v="3x:0,0,0,0,0,0" k="outline_width_map_unit_scale"/>
              <prop v="MM" k="outline_width_unit"/>
              <prop v="diameter" k="scale_method"/>
              <prop v="2" k="size"/>
              <prop v="3x:0,0,0,0,0,0" k="size_map_unit_scale"/>
              <prop v="MM" k="size_unit"/>
              <prop v="1" k="vertical_anchor_point"/>
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
            </layer>
          </symbol>
        </background>
        <shadow shadowRadiusUnit="MM" shadowBlendMode="6" shadowRadiusMapUnitScale="3x:0,0,0,0,0,0" shadowScale="100" shadowOffsetUnit="MM" shadowDraw="0" shadowOffsetAngle="135" shadowOffsetGlobal="1" shadowOffsetDist="1" shadowOpacity="0.7" shadowRadius="1.5" shadowRadiusAlphaOnly="0" shadowColor="0,0,0,255" shadowOffsetMapUnitScale="3x:0,0,0,0,0,0" shadowUnder="0"/>
        <dd_properties>
          <Option type="Map">
            <Option value="" type="QString" name="name"/>
            <Option name="properties"/>
            <Option value="collection" type="QString" name="type"/>
          </Option>
        </dd_properties>
        <substitutions/>
      </text-style>
      <text-format autoWrapLength="0" wrapChar="" plussign="0" multilineAlign="3" leftDirectionSymbol="&lt;" placeDirectionSymbol="0" useMaxLineLengthForAutoWrap="1" addDirectionSymbol="0" reverseDirectionSymbol="0" formatNumbers="0" decimals="3" rightDirectionSymbol=">"/>
      <placement offsetUnits="MM" overrunDistanceMapUnitScale="3x:0,0,0,0,0,0" maxCurvedCharAngleOut="-25" repeatDistanceMapUnitScale="3x:0,0,0,0,0,0" offsetType="0" repeatDistance="0" yOffset="0" priority="5" predefinedPositionOrder="TR,TL,BR,BL,R,L,TSR,BSR" centroidWhole="0" distUnits="MM" placement="0" overrunDistanceUnit="MM" centroidInside="0" overrunDistance="0" geometryGeneratorEnabled="0" geometryGeneratorType="PointGeometry" distMapUnitScale="3x:0,0,0,0,0,0" rotationAngle="0" repeatDistanceUnits="MM" dist="0" fitInPolygonOnly="0" maxCurvedCharAngleIn="25" xOffset="0" placementFlags="10" preserveRotation="1" quadOffset="4" layerType="PointGeometry" geometryGenerator="" labelOffsetMapUnitScale="3x:0,0,0,0,0,0"/>
      <rendering scaleVisibility="1" scaleMin="0" displayAll="0" fontMinPixelSize="3" fontLimitPixelSize="0" upsidedownLabels="0" labelPerPart="0" minFeatureSize="0" maxNumLabels="2000" fontMaxPixelSize="10000" scaleMax="8000" obstacleType="0" drawLabels="1" obstacle="1" limitNumLabels="0" obstacleFactor="1" zIndex="0" mergeLines="0"/>
      <dd_properties>
        <Option type="Map">
          <Option value="" type="QString" name="name"/>
          <Option name="properties"/>
          <Option value="collection" type="QString" name="type"/>
        </Option>
      </dd_properties>
      <callout type="simple">
        <Option type="Map">
          <Option value="pole_of_inaccessibility" type="QString" name="anchorPoint"/>
          <Option type="Map" name="ddProperties">
            <Option value="" type="QString" name="name"/>
            <Option name="properties"/>
            <Option value="collection" type="QString" name="type"/>
          </Option>
          <Option value="false" type="bool" name="drawToAllParts"/>
          <Option value="0" type="QString" name="enabled"/>
          <Option value="&lt;symbol clip_to_extent=&quot;1&quot; alpha=&quot;1&quot; type=&quot;line&quot; force_rhr=&quot;0&quot; name=&quot;symbol&quot;>&lt;layer locked=&quot;0&quot; class=&quot;SimpleLine&quot; pass=&quot;0&quot; enabled=&quot;1&quot;>&lt;prop v=&quot;square&quot; k=&quot;capstyle&quot;/>&lt;prop v=&quot;5;2&quot; k=&quot;customdash&quot;/>&lt;prop v=&quot;3x:0,0,0,0,0,0&quot; k=&quot;customdash_map_unit_scale&quot;/>&lt;prop v=&quot;MM&quot; k=&quot;customdash_unit&quot;/>&lt;prop v=&quot;0&quot; k=&quot;draw_inside_polygon&quot;/>&lt;prop v=&quot;bevel&quot; k=&quot;joinstyle&quot;/>&lt;prop v=&quot;60,60,60,255&quot; k=&quot;line_color&quot;/>&lt;prop v=&quot;solid&quot; k=&quot;line_style&quot;/>&lt;prop v=&quot;0.3&quot; k=&quot;line_width&quot;/>&lt;prop v=&quot;MM&quot; k=&quot;line_width_unit&quot;/>&lt;prop v=&quot;0&quot; k=&quot;offset&quot;/>&lt;prop v=&quot;3x:0,0,0,0,0,0&quot; k=&quot;offset_map_unit_scale&quot;/>&lt;prop v=&quot;MM&quot; k=&quot;offset_unit&quot;/>&lt;prop v=&quot;0&quot; k=&quot;ring_filter&quot;/>&lt;prop v=&quot;0&quot; k=&quot;use_custom_dash&quot;/>&lt;prop v=&quot;3x:0,0,0,0,0,0&quot; k=&quot;width_map_unit_scale&quot;/>&lt;data_defined_properties>&lt;Option type=&quot;Map&quot;>&lt;Option value=&quot;&quot; type=&quot;QString&quot; name=&quot;name&quot;/>&lt;Option name=&quot;properties&quot;/>&lt;Option value=&quot;collection&quot; type=&quot;QString&quot; name=&quot;type&quot;/>&lt;/Option>&lt;/data_defined_properties>&lt;/layer>&lt;/symbol>" type="QString" name="lineSymbol"/>
          <Option value="0" type="double" name="minLength"/>
          <Option value="3x:0,0,0,0,0,0" type="QString" name="minLengthMapUnitScale"/>
          <Option value="MM" type="QString" name="minLengthUnit"/>
          <Option value="0" type="double" name="offsetFromAnchor"/>
          <Option value="3x:0,0,0,0,0,0" type="QString" name="offsetFromAnchorMapUnitScale"/>
          <Option value="MM" type="QString" name="offsetFromAnchorUnit"/>
          <Option value="0" type="double" name="offsetFromLabel"/>
          <Option value="3x:0,0,0,0,0,0" type="QString" name="offsetFromLabelMapUnitScale"/>
          <Option value="MM" type="QString" name="offsetFromLabelUnit"/>
        </Option>
      </callout>
    </settings>
  </labeling>
  <customproperties>
    <property value="&quot;id&quot;" key="dualview/previewExpressions"/>
    <property value="0" key="embeddedWidgets/count"/>
    <property key="variableNames"/>
    <property key="variableValues"/>
  </customproperties>
  <blendMode>0</blendMode>
  <featureBlendMode>0</featureBlendMode>
  <layerOpacity>1</layerOpacity>
  <SingleCategoryDiagramRenderer diagramType="Histogram" attributeLegend="1">
    <DiagramCategory penAlpha="255" penWidth="0" penColor="#000000" lineSizeScale="3x:0,0,0,0,0,0" scaleBasedVisibility="0" maxScaleDenominator="1e+08" rotationOffset="270" height="15" minScaleDenominator="0" labelPlacementMethod="XHeight" width="15" diagramOrientation="Up" opacity="1" barWidth="5" sizeType="MM" lineSizeType="MM" enabled="0" backgroundAlpha="255" minimumSize="0" scaleDependency="Area" backgroundColor="#ffffff" sizeScale="3x:0,0,0,0,0,0">
      <fontProperties description="MS Shell Dlg 2,8.25,-1,5,50,0,0,0,0,0" style=""/>
      <attribute color="#000000" label="" field=""/>
    </DiagramCategory>
  </SingleCategoryDiagramRenderer>
  <DiagramLayerSettings showAll="1" linePlacementFlags="18" priority="0" zIndex="0" dist="0" placement="0" obstacle="0">
    <properties>
      <Option type="Map">
        <Option value="" type="QString" name="name"/>
        <Option name="properties"/>
        <Option value="collection" type="QString" name="type"/>
      </Option>
    </properties>
  </DiagramLayerSettings>
  <geometryOptions removeDuplicateNodes="0" geometryPrecision="0">
    <activeChecks/>
    <checkConfiguration/>
  </geometryOptions>
  <fieldConfiguration>
    <field name="id">
      <editWidget type="TextEdit">
        <config>
          <Option type="Map">
            <Option value="false" type="bool" name="IsMultiline"/>
            <Option value="false" type="bool" name="UseHtml"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="idCaddy">
      <editWidget type="TextEdit">
        <config>
          <Option type="Map">
            <Option value="false" type="bool" name="IsMultiline"/>
            <Option value="false" type="bool" name="UseHtml"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="width">
      <editWidget type="Hidden">
        <config>
          <Option/>
        </config>
      </editWidget>
    </field>
    <field name="height">
      <editWidget type="Hidden">
        <config>
          <Option/>
        </config>
      </editWidget>
    </field>
    <field name="area">
      <editWidget type="ValueRelation">
        <config>
          <Option type="Map">
            <Option value="false" type="bool" name="AllowMulti"/>
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="" type="QString" name="FilterExpression"/>
            <Option value="idItem" type="QString" name="Key"/>
            <Option value="vRaion_6e655a3b_ba2c_4487_9907_220ec67453f8" type="QString" name="Layer"/>
            <Option value="vRaion" type="QString" name="LayerName"/>
            <Option value="postgres" type="QString" name="LayerProviderName"/>
            <Option value="dbname='U10' host=192.168.1.33 port=5432 user='postgres' key='id' checkPrimaryKeyUnicity='1' table=&quot;Classifier&quot;.&quot;vRaion&quot; sql=" type="QString" name="LayerSource"/>
            <Option value="1" type="int" name="NofColumns"/>
            <Option value="false" type="bool" name="OrderByValue"/>
            <Option value="false" type="bool" name="UseCompleter"/>
            <Option value="Name" type="QString" name="Value"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="build">
      <editWidget type="ValueRelation">
        <config>
          <Option type="Map">
            <Option value="false" type="bool" name="AllowMulti"/>
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="" type="QString" name="FilterExpression"/>
            <Option value="id" type="QString" name="Key"/>
            <Option value="SubStationUO_59cd884e_51b7_4b63_916d_8b061b78ef10" type="QString" name="Layer"/>
            <Option value="Пункты питания наружного освещения - ППНО" type="QString" name="LayerName"/>
            <Option value="postgres" type="QString" name="LayerProviderName"/>
            <Option value="dbname='U10' host=192.168.1.33 port=5432 user='postgres' key='id' type=Point checkPrimaryKeyUnicity='1' table=&quot;NetworkStreetLighting&quot;.&quot;SubStationUO&quot; (geom) sql=" type="QString" name="LayerSource"/>
            <Option value="1" type="int" name="NofColumns"/>
            <Option value="false" type="bool" name="OrderByValue"/>
            <Option value="false" type="bool" name="UseCompleter"/>
            <Option value="name" type="QString" name="Value"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="master">
      <editWidget type="ValueRelation">
        <config>
          <Option type="Map">
            <Option value="false" type="bool" name="AllowMulti"/>
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="" type="QString" name="FilterExpression"/>
            <Option value="idItem" type="QString" name="Key"/>
            <Option value="vMaster_3bcc7b9d_26b6_4d45_b00e_9baade2a3edd" type="QString" name="Layer"/>
            <Option value="vMaster" type="QString" name="LayerName"/>
            <Option value="postgres" type="QString" name="LayerProviderName"/>
            <Option value="dbname='U10' host=192.168.1.33 port=5432 user='postgres' key='id' checkPrimaryKeyUnicity='1' table=&quot;Classifier&quot;.&quot;vMaster&quot; sql=" type="QString" name="LayerSource"/>
            <Option value="1" type="int" name="NofColumns"/>
            <Option value="false" type="bool" name="OrderByValue"/>
            <Option value="false" type="bool" name="UseCompleter"/>
            <Option value="Name" type="QString" name="Value"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="number">
      <editWidget type="Range">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="2147483647" type="int" name="Max"/>
            <Option value="-2147483648" type="int" name="Min"/>
            <Option value="0" type="int" name="Precision"/>
            <Option value="1" type="int" name="Step"/>
            <Option value="SpinBox" type="QString" name="Style"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="type">
      <editWidget type="ValueRelation">
        <config>
          <Option type="Map">
            <Option value="false" type="bool" name="AllowMulti"/>
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="" type="QString" name="FilterExpression"/>
            <Option value="idItem" type="QString" name="Key"/>
            <Option value="vType_Pillar_ac69a1f0_dd2a_4a59_a849_6be804f716a0" type="QString" name="Layer"/>
            <Option value="vType_Pillar" type="QString" name="LayerName"/>
            <Option value="postgres" type="QString" name="LayerProviderName"/>
            <Option value="dbname='U10' host=192.168.1.33 port=5432 user='postgres' key='id' checkPrimaryKeyUnicity='1' table=&quot;Classifier&quot;.&quot;vType_Pillar&quot; sql=" type="QString" name="LayerSource"/>
            <Option value="1" type="int" name="NofColumns"/>
            <Option value="false" type="bool" name="OrderByValue"/>
            <Option value="false" type="bool" name="UseCompleter"/>
            <Option value="Name" type="QString" name="Value"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="more">
      <editWidget type="TextEdit">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="IsMultiline"/>
            <Option value="false" type="bool" name="UseHtml"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="light_type">
      <editWidget type="ValueRelation">
        <config>
          <Option type="Map">
            <Option value="false" type="bool" name="AllowMulti"/>
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="" type="QString" name="FilterExpression"/>
            <Option value="idItem" type="QString" name="Key"/>
            <Option value="vLight_Type_7ea39e73_9a54_4113_895c_b75f5013813d" type="QString" name="Layer"/>
            <Option value="vLight_Type" type="QString" name="LayerName"/>
            <Option value="postgres" type="QString" name="LayerProviderName"/>
            <Option value="dbname='U10' host=192.168.1.33 port=5432 user='postgres' key='id' checkPrimaryKeyUnicity='1' table=&quot;Classifier&quot;.&quot;vLight_Type&quot; sql=" type="QString" name="LayerSource"/>
            <Option value="1" type="int" name="NofColumns"/>
            <Option value="false" type="bool" name="OrderByValue"/>
            <Option value="false" type="bool" name="UseCompleter"/>
            <Option value="Name" type="QString" name="Value"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="light_lamp">
      <editWidget type="ValueRelation">
        <config>
          <Option type="Map">
            <Option value="false" type="bool" name="AllowMulti"/>
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="" type="QString" name="FilterExpression"/>
            <Option value="idItem" type="QString" name="Key"/>
            <Option value="vLight_Lamp_7d6efb2a_5aee_48da_9607_6595eda9db16" type="QString" name="Layer"/>
            <Option value="vLight_Lamp" type="QString" name="LayerName"/>
            <Option value="postgres" type="QString" name="LayerProviderName"/>
            <Option value="dbname='U10' host=192.168.1.33 port=5432 user='postgres' key='id' checkPrimaryKeyUnicity='1' table=&quot;Classifier&quot;.&quot;vLight_Lamp&quot; sql=" type="QString" name="LayerSource"/>
            <Option value="1" type="int" name="NofColumns"/>
            <Option value="false" type="bool" name="OrderByValue"/>
            <Option value="false" type="bool" name="UseCompleter"/>
            <Option value="Name" type="QString" name="Value"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="light_a">
      <editWidget type="Range">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="6" type="int" name="Max"/>
            <Option value="0" type="int" name="Min"/>
            <Option value="0" type="int" name="Precision"/>
            <Option value="1" type="int" name="Step"/>
            <Option value="Slider" type="QString" name="Style"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="light_b">
      <editWidget type="Range">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="6" type="int" name="Max"/>
            <Option value="0" type="int" name="Min"/>
            <Option value="0" type="int" name="Precision"/>
            <Option value="1" type="int" name="Step"/>
            <Option value="Slider" type="QString" name="Style"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="light_c">
      <editWidget type="Range">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="6" type="int" name="Max"/>
            <Option value="0" type="int" name="Min"/>
            <Option value="0" type="int" name="Precision"/>
            <Option value="1" type="int" name="Step"/>
            <Option value="Slider" type="QString" name="Style"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="light2_type">
      <editWidget type="ValueRelation">
        <config>
          <Option type="Map">
            <Option value="false" type="bool" name="AllowMulti"/>
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="" type="QString" name="FilterExpression"/>
            <Option value="idItem" type="QString" name="Key"/>
            <Option value="vLight_Type_7ea39e73_9a54_4113_895c_b75f5013813d" type="QString" name="Layer"/>
            <Option value="vLight_Type" type="QString" name="LayerName"/>
            <Option value="postgres" type="QString" name="LayerProviderName"/>
            <Option value="dbname='U10' host=192.168.1.33 port=5432 user='postgres' key='id' checkPrimaryKeyUnicity='1' table=&quot;Classifier&quot;.&quot;vLight_Type&quot; sql=" type="QString" name="LayerSource"/>
            <Option value="1" type="int" name="NofColumns"/>
            <Option value="false" type="bool" name="OrderByValue"/>
            <Option value="false" type="bool" name="UseCompleter"/>
            <Option value="Name" type="QString" name="Value"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="light2_lamp">
      <editWidget type="ValueRelation">
        <config>
          <Option type="Map">
            <Option value="false" type="bool" name="AllowMulti"/>
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="" type="QString" name="FilterExpression"/>
            <Option value="idItem" type="QString" name="Key"/>
            <Option value="vLight_Lamp_7d6efb2a_5aee_48da_9607_6595eda9db16" type="QString" name="Layer"/>
            <Option value="vLight_Lamp" type="QString" name="LayerName"/>
            <Option value="postgres" type="QString" name="LayerProviderName"/>
            <Option value="dbname='U10' host=192.168.1.33 port=5432 user='postgres' key='id' checkPrimaryKeyUnicity='1' table=&quot;Classifier&quot;.&quot;vLight_Lamp&quot; sql=" type="QString" name="LayerSource"/>
            <Option value="1" type="int" name="NofColumns"/>
            <Option value="false" type="bool" name="OrderByValue"/>
            <Option value="false" type="bool" name="UseCompleter"/>
            <Option value="Name" type="QString" name="Value"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="light2_a">
      <editWidget type="Range">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="6" type="int" name="Max"/>
            <Option value="0" type="int" name="Min"/>
            <Option value="0" type="int" name="Precision"/>
            <Option value="1" type="int" name="Step"/>
            <Option value="Slider" type="QString" name="Style"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="light2_b">
      <editWidget type="Range">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="6" type="int" name="Max"/>
            <Option value="0" type="int" name="Min"/>
            <Option value="0" type="int" name="Precision"/>
            <Option value="1" type="int" name="Step"/>
            <Option value="Slider" type="QString" name="Style"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="light2_c">
      <editWidget type="Range">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="6" type="int" name="Max"/>
            <Option value="0" type="int" name="Min"/>
            <Option value="0" type="int" name="Precision"/>
            <Option value="1" type="int" name="Step"/>
            <Option value="Slider" type="QString" name="Style"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="a1">
      <editWidget type="Range">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="360" type="int" name="Max"/>
            <Option value="0" type="int" name="Min"/>
            <Option value="0" type="int" name="Precision"/>
            <Option value="1" type="int" name="Step"/>
            <Option value="Slider" type="QString" name="Style"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="a2">
      <editWidget type="Range">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="360" type="int" name="Max"/>
            <Option value="0" type="int" name="Min"/>
            <Option value="0" type="int" name="Precision"/>
            <Option value="1" type="int" name="Step"/>
            <Option value="Slider" type="QString" name="Style"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="a3">
      <editWidget type="Range">
        <config>
          <Option type="Map">
            <Option value="false" type="bool" name="AllowNull"/>
            <Option value="360" type="int" name="Max"/>
            <Option value="0" type="int" name="Min"/>
            <Option value="0" type="int" name="Precision"/>
            <Option value="1" type="int" name="Step"/>
            <Option value="Slider" type="QString" name="Style"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="broken">
      <editWidget type="CheckBox">
        <config>
          <Option type="Map">
            <Option value="1" type="QString" name="CheckedState"/>
            <Option value="0" type="QString" name="UncheckedState"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="date_breaking">
      <editWidget type="DateTime">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="allow_null"/>
            <Option value="true" type="bool" name="calendar_popup"/>
            <Option value="yyyy-MM-dd" type="QString" name="display_format"/>
            <Option value="yyyy-MM-dd" type="QString" name="field_format"/>
            <Option value="false" type="bool" name="field_iso_format"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="comment_breaking">
      <editWidget type="TextEdit">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="IsMultiline"/>
            <Option value="false" type="bool" name="UseHtml"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="Picture">
      <editWidget type="ExternalResource">
        <config>
          <Option type="Map">
            <Option value="C:/GIS/U10/media/upload/u10/PillarsAirCableUON/Picture" type="QString" name="DefaultRoot"/>
            <Option value="1" type="int" name="DocumentViewer"/>
            <Option value="0" type="int" name="DocumentViewerHeight"/>
            <Option value="0" type="int" name="DocumentViewerWidth"/>
            <Option value="true" type="bool" name="FileWidget"/>
            <Option value="true" type="bool" name="FileWidgetButton"/>
            <Option value="" type="QString" name="FileWidgetFilter"/>
            <Option type="Map" name="PropertyCollection">
              <Option value="" type="QString" name="name"/>
              <Option type="invalid" name="properties"/>
              <Option value="collection" type="QString" name="type"/>
            </Option>
            <Option value="1" type="int" name="RelativeStorage"/>
            <Option value="0" type="int" name="StorageMode"/>
            <Option value="true" type="bool" name="UseLink"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="HeightPillar">
      <editWidget type="Range">
        <config>
          <Option type="Map">
            <Option value="true" type="bool" name="AllowNull"/>
            <Option value="50" type="double" name="Max"/>
            <Option value="0" type="double" name="Min"/>
            <Option value="1" type="int" name="Precision"/>
            <Option value="0.1" type="double" name="Step"/>
            <Option value="SpinBox" type="QString" name="Style"/>
          </Option>
        </config>
      </editWidget>
    </field>
  </fieldConfiguration>
  <aliases>
    <alias index="0" name="Идентификатор базы" field="id"/>
    <alias index="1" name="Идентификатор базы Caddy" field="idCaddy"/>
    <alias index="2" name="" field="width"/>
    <alias index="3" name="" field="height"/>
    <alias index="4" name="Район" field="area"/>
    <alias index="5" name="Подстанция" field="build"/>
    <alias index="6" name="Владелец" field="master"/>
    <alias index="7" name="Номер опоры" field="number"/>
    <alias index="8" name="Тип опоры" field="type"/>
    <alias index="9" name="Особые отметки" field="more"/>
    <alias index="10" name="Тип светильника" field="light_type"/>
    <alias index="11" name="Тип лампы" field="light_lamp"/>
    <alias index="12" name="на фазе A, шт" field="light_a"/>
    <alias index="13" name="на фазе B, шт" field="light_b"/>
    <alias index="14" name="на фазе C, шт" field="light_c"/>
    <alias index="15" name="Тип светильника" field="light2_type"/>
    <alias index="16" name="Тип лампы" field="light2_lamp"/>
    <alias index="17" name="на фазе A, шт" field="light2_a"/>
    <alias index="18" name="на фазе B, шт" field="light2_b"/>
    <alias index="19" name="на фазе C, шт" field="light2_c"/>
    <alias index="20" name="угол 1" field="a1"/>
    <alias index="21" name="угол 2" field="a2"/>
    <alias index="22" name="угол 2" field="a3"/>
    <alias index="23" name="Опора сбита" field="broken"/>
    <alias index="24" name="Дата сбития" field="date_breaking"/>
    <alias index="25" name="Заметка о сбитии" field="comment_breaking"/>
    <alias index="26" name="Изображение" field="Picture"/>
    <alias index="27" name="Высота опоры, м" field="HeightPillar"/>
  </aliases>
  <excludeAttributesWMS>
    <attribute>width</attribute>
    <attribute>height</attribute>
  </excludeAttributesWMS>
  <excludeAttributesWFS/>
  <defaults>
    <default applyOnUpdate="0" expression="" field="id"/>
    <default applyOnUpdate="0" expression="" field="idCaddy"/>
    <default applyOnUpdate="0" expression="" field="width"/>
    <default applyOnUpdate="0" expression="" field="height"/>
    <default applyOnUpdate="0" expression="" field="area"/>
    <default applyOnUpdate="0" expression="" field="build"/>
    <default applyOnUpdate="0" expression="" field="master"/>
    <default applyOnUpdate="0" expression="" field="number"/>
    <default applyOnUpdate="0" expression="" field="type"/>
    <default applyOnUpdate="0" expression="" field="more"/>
    <default applyOnUpdate="0" expression="" field="light_type"/>
    <default applyOnUpdate="0" expression="" field="light_lamp"/>
    <default applyOnUpdate="0" expression="0" field="light_a"/>
    <default applyOnUpdate="0" expression="0" field="light_b"/>
    <default applyOnUpdate="0" expression="0" field="light_c"/>
    <default applyOnUpdate="0" expression="" field="light2_type"/>
    <default applyOnUpdate="0" expression="" field="light2_lamp"/>
    <default applyOnUpdate="0" expression="0" field="light2_a"/>
    <default applyOnUpdate="0" expression="0" field="light2_b"/>
    <default applyOnUpdate="0" expression="0" field="light2_c"/>
    <default applyOnUpdate="0" expression="0" field="a1"/>
    <default applyOnUpdate="0" expression="0" field="a2"/>
    <default applyOnUpdate="0" expression="0" field="a3"/>
    <default applyOnUpdate="0" expression="0" field="broken"/>
    <default applyOnUpdate="0" expression="" field="date_breaking"/>
    <default applyOnUpdate="0" expression="" field="comment_breaking"/>
    <default applyOnUpdate="0" expression="" field="Picture"/>
    <default applyOnUpdate="0" expression="" field="HeightPillar"/>
  </defaults>
  <constraints>
    <constraint constraints="3" exp_strength="0" notnull_strength="1" field="id" unique_strength="1"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="idCaddy" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="width" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="height" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="area" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="build" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="master" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="number" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="type" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="more" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="light_type" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="light_lamp" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="light_a" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="light_b" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="light_c" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="light2_type" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="light2_lamp" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="light2_a" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="light2_b" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="light2_c" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="a1" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="a2" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="a3" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="broken" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="date_breaking" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="comment_breaking" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="Picture" unique_strength="0"/>
    <constraint constraints="0" exp_strength="0" notnull_strength="0" field="HeightPillar" unique_strength="0"/>
  </constraints>
  <constraintExpressions>
    <constraint desc="" exp="" field="id"/>
    <constraint desc="" exp="" field="idCaddy"/>
    <constraint desc="" exp="" field="width"/>
    <constraint desc="" exp="" field="height"/>
    <constraint desc="" exp="" field="area"/>
    <constraint desc="" exp="" field="build"/>
    <constraint desc="" exp="" field="master"/>
    <constraint desc="" exp="" field="number"/>
    <constraint desc="" exp="" field="type"/>
    <constraint desc="" exp="" field="more"/>
    <constraint desc="" exp="" field="light_type"/>
    <constraint desc="" exp="" field="light_lamp"/>
    <constraint desc="" exp="" field="light_a"/>
    <constraint desc="" exp="" field="light_b"/>
    <constraint desc="" exp="" field="light_c"/>
    <constraint desc="" exp="" field="light2_type"/>
    <constraint desc="" exp="" field="light2_lamp"/>
    <constraint desc="" exp="" field="light2_a"/>
    <constraint desc="" exp="" field="light2_b"/>
    <constraint desc="" exp="" field="light2_c"/>
    <constraint desc="" exp="" field="a1"/>
    <constraint desc="" exp="" field="a2"/>
    <constraint desc="" exp="" field="a3"/>
    <constraint desc="" exp="" field="broken"/>
    <constraint desc="" exp="" field="date_breaking"/>
    <constraint desc="" exp="" field="comment_breaking"/>
    <constraint desc="" exp="" field="Picture"/>
    <constraint desc="" exp="" field="HeightPillar"/>
  </constraintExpressions>
  <expressionfields/>
  <attributeactions>
    <defaultAction value="{00000000-0000-0000-0000-000000000000}" key="Canvas"/>
  </attributeactions>
  <attributetableconfig actionWidgetStyle="dropDown" sortExpression="&quot;Picture&quot;" sortOrder="1">
    <columns>
      <column width="-1" hidden="0" type="field" name="id"/>
      <column width="-1" hidden="0" type="field" name="idCaddy"/>
      <column width="-1" hidden="0" type="field" name="width"/>
      <column width="-1" hidden="0" type="field" name="height"/>
      <column width="-1" hidden="0" type="field" name="area"/>
      <column width="-1" hidden="0" type="field" name="build"/>
      <column width="-1" hidden="0" type="field" name="master"/>
      <column width="-1" hidden="0" type="field" name="number"/>
      <column width="-1" hidden="0" type="field" name="type"/>
      <column width="-1" hidden="0" type="field" name="more"/>
      <column width="-1" hidden="0" type="field" name="light_type"/>
      <column width="-1" hidden="0" type="field" name="light_lamp"/>
      <column width="-1" hidden="0" type="field" name="light_a"/>
      <column width="-1" hidden="0" type="field" name="light_b"/>
      <column width="-1" hidden="0" type="field" name="light_c"/>
      <column width="-1" hidden="0" type="field" name="light2_type"/>
      <column width="-1" hidden="0" type="field" name="light2_lamp"/>
      <column width="-1" hidden="0" type="field" name="light2_a"/>
      <column width="-1" hidden="0" type="field" name="light2_b"/>
      <column width="-1" hidden="0" type="field" name="light2_c"/>
      <column width="-1" hidden="0" type="field" name="a1"/>
      <column width="-1" hidden="0" type="field" name="a2"/>
      <column width="-1" hidden="0" type="field" name="a3"/>
      <column width="-1" hidden="0" type="field" name="broken"/>
      <column width="-1" hidden="0" type="field" name="date_breaking"/>
      <column width="124" hidden="0" type="field" name="comment_breaking"/>
      <column width="-1" hidden="1" type="actions"/>
      <column width="-1" hidden="0" type="field" name="Picture"/>
      <column width="-1" hidden="0" type="field" name="HeightPillar"/>
    </columns>
  </attributetableconfig>
  <conditionalstyles>
    <rowstyles/>
    <fieldstyles/>
  </conditionalstyles>
  <storedexpressions/>
  <editform tolerant="1"></editform>
  <editforminit/>
  <editforminitcodesource>0</editforminitcodesource>
  <editforminitfilepath></editforminitfilepath>
  <editforminitcode><![CDATA[# -*- coding: utf-8 -*-
"""
QGIS forms can have a Python function that is called when the form is
opened.

Use this function to add extra logic to your forms.

Enter the name of the function in the "Python Init function"
field.
An example follows:
"""
from qgis.PyQt.QtWidgets import QWidget

def my_form_open(dialog, layer, feature):
	geom = feature.geometry()
	control = dialog.findChild(QWidget, "MyLineEdit")
]]></editforminitcode>
  <featformsuppress>0</featformsuppress>
  <editorlayout>tablayout</editorlayout>
  <attributeEditorForm>
    <attributeEditorContainer visibilityExpression="" groupBox="0" columnCount="1" visibilityExpressionEnabled="0" showLabel="1" name="Основные сведения">
      <attributeEditorField index="4" showLabel="1" name="area"/>
      <attributeEditorField index="6" showLabel="1" name="master"/>
      <attributeEditorField index="5" showLabel="1" name="build"/>
      <attributeEditorField index="8" showLabel="1" name="type"/>
      <attributeEditorField index="7" showLabel="1" name="number"/>
      <attributeEditorField index="27" showLabel="1" name="HeightPillar"/>
    </attributeEditorContainer>
    <attributeEditorContainer visibilityExpression="" groupBox="0" columnCount="1" visibilityExpressionEnabled="0" showLabel="1" name="Осветительный прибор">
      <attributeEditorContainer visibilityExpression="" groupBox="1" columnCount="1" visibilityExpressionEnabled="0" showLabel="1" name="Светильник основной">
        <attributeEditorField index="10" showLabel="1" name="light_type"/>
        <attributeEditorField index="11" showLabel="1" name="light_lamp"/>
        <attributeEditorField index="12" showLabel="1" name="light_a"/>
        <attributeEditorField index="13" showLabel="1" name="light_b"/>
        <attributeEditorField index="14" showLabel="1" name="light_c"/>
      </attributeEditorContainer>
      <attributeEditorContainer visibilityExpression="" groupBox="1" columnCount="1" visibilityExpressionEnabled="0" showLabel="1" name="Светильник второстепенный">
        <attributeEditorField index="15" showLabel="1" name="light2_type"/>
        <attributeEditorField index="16" showLabel="1" name="light2_lamp"/>
        <attributeEditorField index="17" showLabel="1" name="light2_a"/>
        <attributeEditorField index="18" showLabel="1" name="light2_b"/>
        <attributeEditorField index="19" showLabel="1" name="light2_c"/>
      </attributeEditorContainer>
      <attributeEditorContainer visibilityExpression="" groupBox="1" columnCount="1" visibilityExpressionEnabled="0" showLabel="1" name="Расположение светильников">
        <attributeEditorField index="20" showLabel="1" name="a1"/>
        <attributeEditorField index="21" showLabel="1" name="a2"/>
        <attributeEditorField index="22" showLabel="1" name="a3"/>
      </attributeEditorContainer>
    </attributeEditorContainer>
    <attributeEditorContainer visibilityExpression="" groupBox="0" columnCount="1" visibilityExpressionEnabled="0" showLabel="1" name="Особые отметки">
      <attributeEditorField index="9" showLabel="1" name="more"/>
      <attributeEditorField index="23" showLabel="1" name="broken"/>
      <attributeEditorField index="24" showLabel="1" name="date_breaking"/>
      <attributeEditorField index="25" showLabel="1" name="comment_breaking"/>
      <attributeEditorContainer visibilityExpression="" groupBox="1" columnCount="1" visibilityExpressionEnabled="0" showLabel="1" name="Техническая информация">
        <attributeEditorField index="0" showLabel="1" name="id"/>
        <attributeEditorField index="1" showLabel="1" name="idCaddy"/>
      </attributeEditorContainer>
    </attributeEditorContainer>
    <attributeEditorContainer visibilityExpression="" groupBox="0" columnCount="1" visibilityExpressionEnabled="0" showLabel="1" name="Изображение">
      <attributeEditorField index="26" showLabel="0" name="Picture"/>
    </attributeEditorContainer>
    <attributeEditorField index="2" showLabel="0" name="width"/>
    <attributeEditorField index="3" showLabel="0" name="height"/>
  </attributeEditorForm>
  <editable>
    <field editable="1" name="HeightPillar"/>
    <field editable="1" name="Picture"/>
    <field editable="1" name="a1"/>
    <field editable="1" name="a2"/>
    <field editable="1" name="a3"/>
    <field editable="1" name="area"/>
    <field editable="1" name="broken"/>
    <field editable="1" name="build"/>
    <field editable="1" name="comment_breaking"/>
    <field editable="1" name="date_breaking"/>
    <field editable="1" name="height"/>
    <field editable="0" name="id"/>
    <field editable="0" name="idCaddy"/>
    <field editable="1" name="light2_a"/>
    <field editable="1" name="light2_b"/>
    <field editable="1" name="light2_c"/>
    <field editable="1" name="light2_lamp"/>
    <field editable="1" name="light2_type"/>
    <field editable="1" name="light_a"/>
    <field editable="1" name="light_b"/>
    <field editable="1" name="light_c"/>
    <field editable="1" name="light_lamp"/>
    <field editable="1" name="light_type"/>
    <field editable="1" name="master"/>
    <field editable="1" name="more"/>
    <field editable="1" name="number"/>
    <field editable="1" name="type"/>
    <field editable="1" name="width"/>
  </editable>
  <labelOnTop>
    <field labelOnTop="0" name="HeightPillar"/>
    <field labelOnTop="0" name="Picture"/>
    <field labelOnTop="0" name="a1"/>
    <field labelOnTop="0" name="a2"/>
    <field labelOnTop="0" name="a3"/>
    <field labelOnTop="0" name="area"/>
    <field labelOnTop="0" name="broken"/>
    <field labelOnTop="0" name="build"/>
    <field labelOnTop="0" name="comment_breaking"/>
    <field labelOnTop="0" name="date_breaking"/>
    <field labelOnTop="0" name="height"/>
    <field labelOnTop="0" name="id"/>
    <field labelOnTop="0" name="idCaddy"/>
    <field labelOnTop="0" name="light2_a"/>
    <field labelOnTop="0" name="light2_b"/>
    <field labelOnTop="0" name="light2_c"/>
    <field labelOnTop="0" name="light2_lamp"/>
    <field labelOnTop="0" name="light2_type"/>
    <field labelOnTop="0" name="light_a"/>
    <field labelOnTop="0" name="light_b"/>
    <field labelOnTop="0" name="light_c"/>
    <field labelOnTop="0" name="light_lamp"/>
    <field labelOnTop="0" name="light_type"/>
    <field labelOnTop="0" name="master"/>
    <field labelOnTop="0" name="more"/>
    <field labelOnTop="0" name="number"/>
    <field labelOnTop="0" name="type"/>
    <field labelOnTop="0" name="width"/>
  </labelOnTop>
  <widgets/>
  <previewExpression>"id"</previewExpression>
  <mapTip>&lt;div class="container popup_lizmap_dd" style="width:100%;">
    &lt;ul class="nav nav-tabs">

  &lt;li class="active">&lt;a href="#popup_dd_[% $id %]__________________" data-toggle="tab">Основные сведения&lt;/a>&lt;/li>

  &lt;li class="">&lt;a href="#popup_dd_[% $id %]_____________________" data-toggle="tab">Осветительный прибор&lt;/a>&lt;/li>

  &lt;li class="">&lt;a href="#popup_dd_[% $id %]_______________" data-toggle="tab">Особые отметки&lt;/a>&lt;/li>

  &lt;li class="">&lt;a href="#popup_dd_[% $id %]____________" data-toggle="tab">Изображение&lt;/a>&lt;/li>
&lt;/ul>
&lt;div class="tab-content">
  &lt;div id="popup_dd_[% $id %]__________________" class="tab-pane active">
    
                    [% CASE
                        WHEN "area" IS NOT NULL OR trim("area") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Район&lt;/b>',
                            '&lt;div class="field">', 
                    aggregate(
                        layer:='vRaion_6e655a3b_ba2c_4487_9907_220ec67453f8',
                        aggregate:='concatenate',
                        expression:="Name",
                        filter:="idItem" = attribute(@parent, 'area')
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
    
                    [% CASE
                        WHEN "master" IS NOT NULL OR trim("master") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Владелец&lt;/b>',
                            '&lt;div class="field">', 
                    aggregate(
                        layer:='vMaster_3bcc7b9d_26b6_4d45_b00e_9baade2a3edd',
                        aggregate:='concatenate',
                        expression:="Name",
                        filter:="idItem" = attribute(@parent, 'master')
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
    
                    [% CASE
                        WHEN "build" IS NOT NULL OR trim("build") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Подстанция&lt;/b>',
                            '&lt;div class="field">', 
                    aggregate(
                        layer:='SubStationUO_59cd884e_51b7_4b63_916d_8b061b78ef10',
                        aggregate:='concatenate',
                        expression:="name",
                        filter:="id" = attribute(@parent, 'build')
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
    
                    [% CASE
                        WHEN "type" IS NOT NULL OR trim("type") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Тип опоры&lt;/b>',
                            '&lt;div class="field">', 
                    aggregate(
                        layer:='vType_Pillar_ac69a1f0_dd2a_4a59_a849_6be804f716a0',
                        aggregate:='concatenate',
                        expression:="Name",
                        filter:="idItem" = attribute(@parent, 'type')
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
    
                    [% CASE
                        WHEN "number" IS NOT NULL OR trim("number") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Номер опоры&lt;/b>',
                            '&lt;div class="field">', "number", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
    
                    [% CASE
                        WHEN "HeightPillar" IS NOT NULL OR trim("HeightPillar") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Высота опоры&lt;/b>',
                            '&lt;div class="field">', "HeightPillar", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
  &lt;/div>

  &lt;div id="popup_dd_[% $id %]_____________________" class="tab-pane ">
    &lt;fieldset>
    &lt;legend>Светильник основной&lt;/legend>
    &lt;div>
      
                    [% CASE
                        WHEN "light_type" IS NOT NULL OR trim("light_type") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Тип светильника&lt;/b>',
                            '&lt;div class="field">', 
                    aggregate(
                        layer:='vLight_Type_7ea39e73_9a54_4113_895c_b75f5013813d',
                        aggregate:='concatenate',
                        expression:="Name",
                        filter:="idItem" = attribute(@parent, 'light_type')
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
      
                    [% CASE
                        WHEN "light_lamp" IS NOT NULL OR trim("light_lamp") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Тип лампы&lt;/b>',
                            '&lt;div class="field">', 
                    aggregate(
                        layer:='vLight_Lamp_7d6efb2a_5aee_48da_9607_6595eda9db16',
                        aggregate:='concatenate',
                        expression:="Name",
                        filter:="idItem" = attribute(@parent, 'light_lamp')
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
      
                    [% CASE
                        WHEN "light_a" IS NOT NULL OR trim("light_a") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>на фазе A, шт&lt;/b>',
                            '&lt;div class="field">', "light_a", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
      
                    [% CASE
                        WHEN "light_b" IS NOT NULL OR trim("light_b") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>на фазе B, шт&lt;/b>',
                            '&lt;div class="field">', "light_b", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
      
                    [% CASE
                        WHEN "light_c" IS NOT NULL OR trim("light_c") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>на фазе C, шт&lt;/b>',
                            '&lt;div class="field">', "light_c", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
    &lt;/div>
    &lt;/fieldset>
    &lt;fieldset>
    &lt;legend>Светильник второстепенный&lt;/legend>
    &lt;div>
      
                    [% CASE
                        WHEN "light2_type" IS NOT NULL OR trim("light2_type") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Тип светильника&lt;/b>',
                            '&lt;div class="field">', 
                    aggregate(
                        layer:='vLight_Type_7ea39e73_9a54_4113_895c_b75f5013813d',
                        aggregate:='concatenate',
                        expression:="Name",
                        filter:="idItem" = attribute(@parent, 'light2_type')
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
      
                    [% CASE
                        WHEN "light2_lamp" IS NOT NULL OR trim("light2_lamp") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Тип лампы&lt;/b>',
                            '&lt;div class="field">', 
                    aggregate(
                        layer:='vLight_Lamp_7d6efb2a_5aee_48da_9607_6595eda9db16',
                        aggregate:='concatenate',
                        expression:="Name",
                        filter:="idItem" = attribute(@parent, 'light2_lamp')
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
      
                    [% CASE
                        WHEN "light2_a" IS NOT NULL OR trim("light2_a") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>на фазе A, шт&lt;/b>',
                            '&lt;div class="field">', "light2_a", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
      
                    [% CASE
                        WHEN "light2_b" IS NOT NULL OR trim("light2_b") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>на фазе B, шт&lt;/b>',
                            '&lt;div class="field">', "light2_b", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
      
                    [% CASE
                        WHEN "light2_c" IS NOT NULL OR trim("light2_c") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>на фазе C, шт&lt;/b>',
                            '&lt;div class="field">', "light2_c", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
    &lt;/div>
    &lt;/fieldset>
    &lt;fieldset>
    &lt;legend>Расположение светильников&lt;/legend>
    &lt;div>
      
                    [% CASE
                        WHEN "a1" IS NOT NULL OR trim("a1") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>угол 1&lt;/b>',
                            '&lt;div class="field">', "a1", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
      
                    [% CASE
                        WHEN "a2" IS NOT NULL OR trim("a2") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>угол 2&lt;/b>',
                            '&lt;div class="field">', "a2", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
      
                    [% CASE
                        WHEN "a3" IS NOT NULL OR trim("a3") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>угол 2&lt;/b>',
                            '&lt;div class="field">', "a3", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
    &lt;/div>
    &lt;/fieldset>
  &lt;/div>

  &lt;div id="popup_dd_[% $id %]_______________" class="tab-pane ">
    
                    [% CASE
                        WHEN "more" IS NOT NULL OR trim("more") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Особые отметки&lt;/b>',
                            '&lt;div class="field">', "more", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
    
                    [% CASE
                        WHEN "broken" IS NOT NULL OR trim("broken") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Опора сбита&lt;/b>',
                            '&lt;div class="field">', "broken", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
    
                    [% CASE
                        WHEN "date_breaking" IS NOT NULL OR trim("date_breaking") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Дата сбития&lt;/b>',
                            '&lt;div class="field">', 
                    format_date(
                        "date_breaking",
                        'yyyy-MM-dd'
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
    
                    [% CASE
                        WHEN "comment_breaking" IS NOT NULL OR trim("comment_breaking") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Заметка о сбитии&lt;/b>',
                            '&lt;div class="field">', "comment_breaking", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
  &lt;/div>

  &lt;div id="popup_dd_[% $id %]____________" class="tab-pane ">
    
                    [% CASE
                        WHEN "Picture" IS NOT NULL OR trim("Picture") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Изображение&lt;/b>',
                            '&lt;div class="field">', 
                    concat(
                       '&lt;a href="',
                       "Picture",
                       '" target="_blank">',
                       '
                       &lt;img src="',
                       "Picture",
                       '" width="100%" title="Изображение">',
                       '
                       &lt;/a>'
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]
  &lt;/div>
&lt;/div>
&lt;div class="after-tabs">



&lt;/div>
&lt;/div>
&lt;style>
    div.popup_lizmap_dd {
        margin: 2px;
    }
    div.popup_lizmap_dd div {
        padding: 5px;
    }
    div.popup_lizmap_dd div.tab-content{
        border: 1px solid rgba(150,150,150,0.5);
    }
    div.popup_lizmap_dd ul.nav.nav-tabs li a {
        border: 1px solid rgba(150,150,150,0.5);
        border-bottom: none;
        color: grey;
    }
    div.popup_lizmap_dd ul.nav.nav-tabs li.active a {
        color: #333333;
    }
    div.popup_lizmap_dd div.tab-content div.tab-pane div {
        border: 1px solid rgba(150,150,150,0.5);
        border-radius: 5px;
        background-color: rgba(150,150,150,0.5);
    }
    div.popup_lizmap_dd div.tab-content div.tab-pane div.field,
    div.popup_lizmap_dd div.field,
    div.popup_lizmap_dd div.tab-content div.field {
        background-color: white;
        border: 1px solid white;
    }
    div.popup_lizmap_dd div.tab-content legend {
        font-weight: bold;
        font-size: 1em !important;
        color: #333333;
        border-bottom: none;
        margin-top: 15px !important;
    }

&lt;/style>
</mapTip>
  <layerGeometryType>0</layerGeometryType>
</qgis>
