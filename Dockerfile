ARG JENKINS_IMAGE=docker.io/jenkins/jenkins:2.580.3-jdk25
ARG PLUGINS='kubernetes:4568.v451eb_61b_83ea_ workflow-aggregator:608.v67378e9d3db_1 git:5.12.0 configuration-as-code:2166.v72b_0b_61a_8482'

FROM $JENKINS_IMAGE
ARG PLUGINS
# Install plugins, then delete plugin cache (20MB+, that need to be updated at runtime anyway) and temp files
RUN jenkins-plugin-cli --verbose --plugins "$PLUGINS" \
    && rm -r /var/jenkins_home/.cache && rm -r /tmp/*
