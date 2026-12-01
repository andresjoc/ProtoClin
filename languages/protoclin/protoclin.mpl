<?xml version='1.0' encoding='utf-8'?>
<language namespace="protoclin" uuid="45fe6292-6f5c-5be1-ba94-0038c2856d7f" moduleVersion="0" languageVersion="0">
  <models>
    <modelRoot type="default" contentPath="${module}">
      <sourceRoot location="languageModels" />
    </modelRoot>
  </models>
  <facets>
    <facet type="java" compile="mps" classes="mps" ext="yes">
      <classes generated="true" path="${module}/classes_gen" />
    </facet>
  </facets>
  <dependencies>
    <dependency reexport="false">e32b65ea-f2b5-56db-85df-95c1956ae24c(protoclin.runtime)</dependency>
    <dependency reexport="false">8865b7a8-5271-43d3-884c-6fd1d9cfdd34(MPS.OpenAPI)</dependency>
    <dependency reexport="false">6ed54515-acc8-4d1e-a16c-9fd6cfe951ea(MPS.Core)</dependency>
    <dependency reexport="false">6354ebe7-c22a-4a0f-ac54-50b52ab9b065(JDK)</dependency>
  </dependencies>
  <runtime>
    <dependency reexport="false">e32b65ea-f2b5-56db-85df-95c1956ae24c(protoclin.runtime)</dependency>
  </runtime>
  <extendedLanguages>
    <extendedLanguage>ceab5195-25ea-4f22-9b92-103b95ca8c0c(jetbrains.mps.lang.core)</extendedLanguage>
  </extendedLanguages>
</language>