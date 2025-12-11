# com.practice.karatedsl
A practices Karate's project

1.- Para iniciar un proyecto de 0, se necesita tener instalados java y maven
2.- Luego usar comando mvn archetype:generate \
 -DarchetypeGroupId.com.intuit.karate \
 -DarchetypeArtifactId=karate-archetype \
 -DarchetypeVersion=1.5.0 \
 -DgroupId=com.example \
 -DartifactId=karate-demo \
 -Dversion=1.0.0
----
1.- Para la ejecución de los casos se debe tener en cuenta los comentarios en features bajo el inicio de ##
2.- Luego ubicarnos en TestRunner.java y por Tags vamos ejecutando los features. 