#!/usr/bin/env sh
mvnw_home="$0"
# Minimal mvnw script — expects .mvn/wrapper/maven-wrapper.jar to exist
# Delegates to the wrapper jar which downloads the requested Maven distribution.
PRG="$0"
# resolve links - $0 may be a link
while [ -h "$PRG" ] ; do
  ls=$(ls -ld "$PRG")
  link=$(expr "$ls" : '.*-> \(.*\)$')
  if expr "$link" : '/.*' > /dev/null; then
    PRG="$link"
  else
    PRG=$(dirname "$PRG")"/"$link"
  fi
done
# Get standard environment variables
PRGDIR=$(dirname "$PRG")
java -cp "$PRGDIR/.mvn/wrapper/maven-wrapper.jar" org.apache.maven.wrapper.MavenWrapperMain "$@"
