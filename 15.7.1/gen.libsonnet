{
  admin: {
    withExistingSecret(existingSecret): { admin+: { existingSecret: existingSecret } },
    withPasswordKey(passwordKey): { admin+: { passwordKey: passwordKey } },
    withUserKey(userKey): { admin+: { userKey: userKey } },
  },
  autoscaling: {
    withBehavior(behavior): { autoscaling+: { behavior: behavior } },
    // **Note:** This function merges passed data with existing values
    withBehaviorMixin(behavior): { autoscaling+: { behavior+: behavior } },
    withEnabled(enabled): { autoscaling+: { enabled: enabled } },
    withMaxReplicas(maxReplicas): { autoscaling+: { maxReplicas: maxReplicas } },
    withMinReplicas(minReplicas): { autoscaling+: { minReplicas: minReplicas } },
    withTargetCPU(targetCPU): { autoscaling+: { targetCPU: targetCPU } },
    withTargetMemory(targetMemory): { autoscaling+: { targetMemory: targetMemory } },
  },
  downloadDashboards: {
    withEnv(env): { downloadDashboards+: { env: env } },
    withEnvFromSecret(envFromSecret): { downloadDashboards+: { envFromSecret: envFromSecret } },
    // **Note:** This function merges passed data with existing values
    withEnvMixin(env): { downloadDashboards+: { env+: env } },
    withEnvValueFrom(envValueFrom): { downloadDashboards+: { envValueFrom: envValueFrom } },
    // **Note:** This function merges passed data with existing values
    withEnvValueFromMixin(envValueFrom): { downloadDashboards+: { envValueFrom+: envValueFrom } },
    withResources(resources): { downloadDashboards+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { downloadDashboards+: { resources+: resources } },
    withSecurityContext(securityContext): { downloadDashboards+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { downloadDashboards+: { securityContext+: securityContext } },
  },
  downloadDashboardsImage: {
    withPullPolicy(pullPolicy): { downloadDashboardsImage+: { pullPolicy: pullPolicy } },
    // The Docker registry
    withRegistry(registry): { downloadDashboardsImage+: { registry: registry } },
    withRepository(repository): { downloadDashboardsImage+: { repository: repository } },
    withSha(sha): { downloadDashboardsImage+: { sha: sha } },
    withTag(tag): { downloadDashboardsImage+: { tag: tag } },
  },
  global: {
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Overrides the Docker registry globally for all images
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
  },
  goMemLimit: {
    // Enable automatic GOMEMLIMIT injection.
    withEnabled(enabled): { goMemLimit+: { enabled: enabled } },
    // Fraction of resources.limits.memory to use as GOMEMLIMIT (e.g. 0.9 = 90 %).
    withFactor(factor): { goMemLimit+: { factor: factor } },
  },
  image: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { image+: { pullSecrets: std.map(f, super.pullSecrets) } },
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    withPullSecrets(pullSecrets): { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // The Docker registry
    withRegistry(registry): { image+: { registry: registry } },
    // Docker image repository
    withRepository(repository): { image+: { repository: repository } },
    withSha(sha): { image+: { sha: sha } },
    withTag(tag): { image+: { tag: tag } },
  },
  imageRenderer: {
    autoscaling: {
      withBehavior(behavior): { imageRenderer+: { autoscaling+: { behavior: behavior } } },
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { imageRenderer+: { autoscaling+: { behavior+: behavior } } },
      withEnabled(enabled): { imageRenderer+: { autoscaling+: { enabled: enabled } } },
      withMaxReplicas(maxReplicas): { imageRenderer+: { autoscaling+: { maxReplicas: maxReplicas } } },
      withMinReplicas(minReplicas): { imageRenderer+: { autoscaling+: { minReplicas: minReplicas } } },
      withTargetCPU(targetCPU): { imageRenderer+: { autoscaling+: { targetCPU: targetCPU } } },
      withTargetMemory(targetMemory): { imageRenderer+: { autoscaling+: { targetMemory: targetMemory } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { imageRenderer+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      withPullPolicy(pullPolicy): { imageRenderer+: { image+: { pullPolicy: pullPolicy } } },
      withPullSecrets(pullSecrets): { imageRenderer+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { imageRenderer+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // The Docker registry
      withRegistry(registry): { imageRenderer+: { image+: { registry: registry } } },
      withRepository(repository): { imageRenderer+: { image+: { repository: repository } } },
      withSha(sha): { imageRenderer+: { image+: { sha: sha } } },
      withTag(tag): { imageRenderer+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraConfigmapMounts(f): { imageRenderer+: { extraConfigmapMounts: std.map(f, super.extraConfigmapMounts) } },
    // Transforms each element using the function f.
    mapExtraSecretMounts(f): { imageRenderer+: { extraSecretMounts: std.map(f, super.extraSecretMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { imageRenderer+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { imageRenderer+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { imageRenderer+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapTolerations(f): { imageRenderer+: { tolerations: std.map(f, super.tolerations) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapExtraIngressSelectors(f): { imageRenderer+: { networkPolicy+: { extraIngressSelectors: std.map(f, super.extraIngressSelectors) } } },
      withExtraIngressSelectors(extraIngressSelectors): { imageRenderer+: { networkPolicy+: { extraIngressSelectors: if std.isArray(v=extraIngressSelectors) then extraIngressSelectors else [extraIngressSelectors] } } },
      // **Note:** This function appends passed data to existing values
      withExtraIngressSelectorsMixin(extraIngressSelectors): { imageRenderer+: { networkPolicy+: { extraIngressSelectors+: if std.isArray(v=extraIngressSelectors) then extraIngressSelectors else [extraIngressSelectors] } } },
      withLimitEgress(limitEgress): { imageRenderer+: { networkPolicy+: { limitEgress: limitEgress } } },
      withLimitIngress(limitIngress): { imageRenderer+: { networkPolicy+: { limitIngress: limitIngress } } },
    },
    service: {
      withAppProtocol(appProtocol): { imageRenderer+: { service+: { appProtocol: appProtocol } } },
      withEnabled(enabled): { imageRenderer+: { service+: { enabled: enabled } } },
      withPort(port): { imageRenderer+: { service+: { port: port } } },
      withPortName(portName): { imageRenderer+: { service+: { portName: portName } } },
      withTargetPort(targetPort): { imageRenderer+: { service+: { targetPort: targetPort } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapRelabelings(f): { imageRenderer+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Transforms each element using the function f.
      mapTargetLabels(f): { imageRenderer+: { serviceMonitor+: { targetLabels: std.map(f, super.targetLabels) } } },
      withEnabled(enabled): { imageRenderer+: { serviceMonitor+: { enabled: enabled } } },
      withLabels(labels): { imageRenderer+: { serviceMonitor+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { imageRenderer+: { serviceMonitor+: { labels+: labels } } },
      withPath(path): { imageRenderer+: { serviceMonitor+: { path: path } } },
      withRelabelings(relabelings): { imageRenderer+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { imageRenderer+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      withScheme(scheme): { imageRenderer+: { serviceMonitor+: { scheme: scheme } } },
      withTargetLabels(targetLabels): { imageRenderer+: { serviceMonitor+: { targetLabels: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } } },
      // **Note:** This function appends passed data to existing values
      withTargetLabelsMixin(targetLabels): { imageRenderer+: { serviceMonitor+: { targetLabels+: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } } },
      withTlsConfig(tlsConfig): { imageRenderer+: { serviceMonitor+: { tlsConfig: tlsConfig } } },
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { imageRenderer+: { serviceMonitor+: { tlsConfig+: tlsConfig } } },
    },
    withAffinity(affinity): { imageRenderer+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { imageRenderer+: { affinity+: affinity } },
    withAutomountServiceAccountToken(automountServiceAccountToken): { imageRenderer+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { imageRenderer+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { imageRenderer+: { autoscaling+: autoscaling } },
    withContainerSecurityContext(containerSecurityContext): { imageRenderer+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { imageRenderer+: { containerSecurityContext+: containerSecurityContext } },
    withDeploymentStrategy(deploymentStrategy): { imageRenderer+: { deploymentStrategy: deploymentStrategy } },
    // **Note:** This function merges passed data with existing values
    withDeploymentStrategyMixin(deploymentStrategy): { imageRenderer+: { deploymentStrategy+: deploymentStrategy } },
    withDnsConfig(dnsConfig): { imageRenderer+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { imageRenderer+: { dnsConfig+: dnsConfig } },
    withDnsPolicy(dnsPolicy): { imageRenderer+: { dnsPolicy: dnsPolicy } },
    withEnabled(enabled): { imageRenderer+: { enabled: enabled } },
    withEnv(env): { imageRenderer+: { env: env } },
    // **Note:** This function merges passed data with existing values
    withEnvMixin(env): { imageRenderer+: { env+: env } },
    withEnvValueFrom(envValueFrom): { imageRenderer+: { envValueFrom: envValueFrom } },
    // **Note:** This function merges passed data with existing values
    withEnvValueFromMixin(envValueFrom): { imageRenderer+: { envValueFrom+: envValueFrom } },
    withExistingSecret(existingSecret): { imageRenderer+: { existingSecret: existingSecret } },
    withExtraConfigmapMounts(extraConfigmapMounts): { imageRenderer+: { extraConfigmapMounts: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraConfigmapMountsMixin(extraConfigmapMounts): { imageRenderer+: { extraConfigmapMounts+: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] } },
    withExtraSecretMounts(extraSecretMounts): { imageRenderer+: { extraSecretMounts: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraSecretMountsMixin(extraSecretMounts): { imageRenderer+: { extraSecretMounts+: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] } },
    withExtraVolumeMounts(extraVolumeMounts): { imageRenderer+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { imageRenderer+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { imageRenderer+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { imageRenderer+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withGrafanaProtocol(grafanaProtocol): { imageRenderer+: { grafanaProtocol: grafanaProtocol } },
    withGrafanaSubPath(grafanaSubPath): { imageRenderer+: { grafanaSubPath: grafanaSubPath } },
    withHealthcheckPath(healthcheckPath): { imageRenderer+: { healthcheckPath: healthcheckPath } },
    withHostAliases(hostAliases): { imageRenderer+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { imageRenderer+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withHostUsers(hostUsers): { imageRenderer+: { hostUsers: hostUsers } },
    withImage(image): { imageRenderer+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { imageRenderer+: { image+: image } },
    withNetworkPolicy(networkPolicy): { imageRenderer+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { imageRenderer+: { networkPolicy+: networkPolicy } },
    withNodeSelector(nodeSelector): { imageRenderer+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { imageRenderer+: { nodeSelector+: nodeSelector } },
    withPodAnnotations(podAnnotations): { imageRenderer+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { imageRenderer+: { podAnnotations+: podAnnotations } },
    withPodPortName(podPortName): { imageRenderer+: { podPortName: podPortName } },
    withPriorityClassName(priorityClassName): { imageRenderer+: { priorityClassName: priorityClassName } },
    withProgressDeadlineSeconds(progressDeadlineSeconds): { imageRenderer+: { progressDeadlineSeconds: progressDeadlineSeconds } },
    withReadinessProbe(readinessProbe): { imageRenderer+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { imageRenderer+: { readinessProbe+: readinessProbe } },
    withRenderingCallbackURL(renderingCallbackURL): { imageRenderer+: { renderingCallbackURL: renderingCallbackURL } },
    withReplicas(replicas): { imageRenderer+: { replicas: replicas } },
    withResources(resources): { imageRenderer+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { imageRenderer+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { imageRenderer+: { revisionHistoryLimit: revisionHistoryLimit } },
    withSecurityContext(securityContext): { imageRenderer+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { imageRenderer+: { securityContext+: securityContext } },
    withServerURL(serverURL): { imageRenderer+: { serverURL: serverURL } },
    withService(service): { imageRenderer+: { service: service } },
    withServiceAccountName(serviceAccountName): { imageRenderer+: { serviceAccountName: serviceAccountName } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { imageRenderer+: { service+: service } },
    withServiceMonitor(serviceMonitor): { imageRenderer+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { imageRenderer+: { serviceMonitor+: serviceMonitor } },
    withToken(token): { imageRenderer+: { token: token } },
    withTolerations(tolerations): { imageRenderer+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { imageRenderer+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  ingress: {
    // Transforms each element using the function f.
    mapExtraPaths(f): { ingress+: { extraPaths: std.map(f, super.extraPaths) } },
    // Transforms each element using the function f.
    mapHosts(f): { ingress+: { hosts: std.map(f, super.hosts) } },
    // Transforms each element using the function f.
    mapTls(f): { ingress+: { tls: std.map(f, super.tls) } },
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    withExtraPaths(extraPaths): { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // **Note:** This function appends passed data to existing values
    withExtraPathsMixin(extraPaths): { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    withHosts(hosts): { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } },
    // **Note:** This function appends passed data to existing values
    withHostsMixin(hosts): { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } },
    withLabels(labels): { ingress+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { ingress+: { labels+: labels } },
    withPath(path): { ingress+: { path: path } },
    withPathType(pathType): { ingress+: { pathType: pathType } },
    withTls(tls): { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } },
    // **Note:** This function appends passed data to existing values
    withTlsMixin(tls): { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } },
  },
  initChownData: {
    image: {
      withPullPolicy(pullPolicy): { initChownData+: { image+: { pullPolicy: pullPolicy } } },
      // The Docker registry
      withRegistry(registry): { initChownData+: { image+: { registry: registry } } },
      withRepository(repository): { initChownData+: { image+: { repository: repository } } },
      withSha(sha): { initChownData+: { image+: { sha: sha } } },
      withTag(tag): { initChownData+: { image+: { tag: tag } } },
    },
    withEnabled(enabled): { initChownData+: { enabled: enabled } },
    withImage(image): { initChownData+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { initChownData+: { image+: image } },
    withResources(resources): { initChownData+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { initChownData+: { resources+: resources } },
    withSecurityContext(securityContext): { initChownData+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { initChownData+: { securityContext+: securityContext } },
  },
  ldap: {
    withConfig(config): { ldap+: { config: config } },
    withEnabled(enabled): { ldap+: { enabled: enabled } },
    withExistingSecret(existingSecret): { ldap+: { existingSecret: existingSecret } },
  },
  // Configure Gateway API ListenerSet resources for the chart. ListenerSet allows attaching additional listeners to an existing Gateway. More listener sets can be added by adding a dictionary key like the 'main' entry. The default apiVersion requires Gateway API v1.5.0 or later with ListenerSet support. The parent Gateway must permit attachment through allowedListeners. See the [Gateway API ListenerSet documentation](https://gateway-api.sigs.k8s.io/reference/api-types/listenerset/).
  listenerSet: {
    main: {
      // Transforms each element using the function f.
      mapListeners(f): { listenerSet+: { main+: { listeners: std.map(f, super.listeners) } } },
      withAnnotations(annotations): { listenerSet+: { main+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { listenerSet+: { main+: { annotations+: annotations } } },
      // Set the ListenerSet apiVersion, e.g. gateway.networking.k8s.io/v1
      withApiVersion(apiVersion): { listenerSet+: { main+: { apiVersion: apiVersion } } },
      // Enables or disables the listener set
      withEnabled(enabled): { listenerSet+: { main+: { enabled: enabled } } },
      withLabels(labels): { listenerSet+: { main+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { listenerSet+: { main+: { labels+: labels } } },
      // List of listeners to attach to the parent Gateway. String values such as hostname can use Helm templates.
      withListeners(listeners): { listenerSet+: { main+: { listeners: if std.isArray(v=listeners) then listeners else [listeners] } } },
      // List of listeners to attach to the parent Gateway. String values such as hostname can use Helm templates.
      //
      // **Note:** This function appends passed data to existing values
      withListenersMixin(listeners): { listenerSet+: { main+: { listeners+: if std.isArray(v=listeners) then listeners else [listeners] } } },
      // Reference to the parent Gateway this ListenerSet attaches to. String values can use Helm templates.
      withParentRef(parentRef): { listenerSet+: { main+: { parentRef: parentRef } } },
      // Reference to the parent Gateway this ListenerSet attaches to. String values can use Helm templates.
      //
      // **Note:** This function merges passed data with existing values
      withParentRefMixin(parentRef): { listenerSet+: { main+: { parentRef+: parentRef } } },
    },
    withMain(main): { listenerSet+: { main: main } },
    // **Note:** This function merges passed data with existing values
    withMainMixin(main): { listenerSet+: { main+: main } },
  },
  // Transforms each element using the function f.
  mapEnvFromConfigMaps(f): { envFromConfigMaps: std.map(f, super.envFromConfigMaps) },
  // Transforms each element using the function f.
  mapEnvFromSecrets(f): { envFromSecrets: std.map(f, super.envFromSecrets) },
  // Transforms each element using the function f.
  mapExtraConfigmapMounts(f): { extraConfigmapMounts: std.map(f, super.extraConfigmapMounts) },
  // Transforms each element using the function f.
  mapExtraContainerVolumes(f): { extraContainerVolumes: std.map(f, super.extraContainerVolumes) },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms each element using the function f.
  mapExtraEmptyDirMounts(f): { extraEmptyDirMounts: std.map(f, super.extraEmptyDirMounts) },
  // Transforms each element using the function f.
  mapExtraExposePorts(f): { extraExposePorts: std.map(f, super.extraExposePorts) },
  // Transforms each element using the function f.
  mapExtraInitContainers(f): { extraInitContainers: std.map(f, super.extraInitContainers) },
  // Transforms each element using the function f.
  mapExtraObjects(f): { extraObjects: std.map(f, super.extraObjects) },
  // Transforms each element using the function f.
  mapExtraSecretMounts(f): { extraSecretMounts: std.map(f, super.extraSecretMounts) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapPlugins(f): { plugins: std.map(f, super.plugins) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  networkPolicy: {
    egress: {
      // Transforms each element using the function f.
      mapPorts(f): { networkPolicy+: { egress+: { ports: std.map(f, super.ports) } } },
      // Transforms each element using the function f.
      mapTo(f): { networkPolicy+: { egress+: { to: std.map(f, super.to) } } },
      // When enabled, DNS resolution will be blocked for all pods in the grafana namespace.
      withBlockDNSResolution(blockDNSResolution): { networkPolicy+: { egress+: { blockDNSResolution: blockDNSResolution } } },
      // When enabled, an egress network policy will be created allowing grafana to connect to external data sources from kubernetes cluster.
      withEnabled(enabled): { networkPolicy+: { egress+: { enabled: enabled } } },
      // Add individual ports to be allowed by the egress
      withPorts(ports): { networkPolicy+: { egress+: { ports: if std.isArray(v=ports) then ports else [ports] } } },
      // Add individual ports to be allowed by the egress
      //
      // **Note:** This function appends passed data to existing values
      withPortsMixin(ports): { networkPolicy+: { egress+: { ports+: if std.isArray(v=ports) then ports else [ports] } } },
      // Allow egress traffic to specific destinations
      withTo(to): { networkPolicy+: { egress+: { to: if std.isArray(v=to) then to else [to] } } },
      // Allow egress traffic to specific destinations
      //
      // **Note:** This function appends passed data to existing values
      withToMixin(to): { networkPolicy+: { egress+: { to+: if std.isArray(v=to) then to else [to] } } },
    },
    // Transforms each element using the function f.
    mapExplicitIpBlocks(f): { networkPolicy+: { explicitIpBlocks: std.map(f, super.explicitIpBlocks) } },
    natsCluster: {
      // Allow the embedded NATS cluster traffic between the Grafana pods of this release. Grafana 13.4+ runs an embedded NATS server in each pod when `[nats] enabled = true` is set in `grafana.ini`. The pods discover each other through the shared database and connect to each other's pod IP on the cluster port, so this is only useful with more than one replica and an external MySQL or PostgreSQL database. When true, an ingress rule (and an egress rule if `networkPolicy.egress.enabled` is true) allows the Grafana pods to reach each other on the NATS cluster port. Without NATS nothing listens there.
      withEnabled(enabled): { networkPolicy+: { natsCluster+: { enabled: enabled } } },
      // NATS cluster port. Set it to `[nats] cluster_port` from `grafana.ini` when that is changed.
      withPort(port): { networkPolicy+: { natsCluster+: { port: port } } },
    },
    // Don't require client label for connections. The Policy model to apply. When set to false, only pods with the correct client label will have network access to grafana port defined. When true, grafana will accept connections from any source (with the correct destination port).
    withAllowExternal(allowExternal): { networkPolicy+: { allowExternal: allowExternal } },
    withEgress(egress): { networkPolicy+: { egress: egress } },
    // **Note:** This function merges passed data with existing values
    withEgressMixin(egress): { networkPolicy+: { egress+: egress } },
    // Enable creation of NetworkPolicy resources. Only Ingress traffic is filtered for now.
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // List of CIDR blocks allowed as ingress sources. Each entry must be a valid CIDR notation string (e.g. 10.0.0.0/8). When defined, the specified CIDR ranges are added to the ingress `from` rules using `ipBlock` entries and complement the other configured ingress sources. </br>  Example:  ``` explicitIpBlocks: - 35.191.0.0/16 - 130.211.0.0/22 ```
    withExplicitIpBlocks(explicitIpBlocks): { networkPolicy+: { explicitIpBlocks: if std.isArray(v=explicitIpBlocks) then explicitIpBlocks else [explicitIpBlocks] } },
    // List of CIDR blocks allowed as ingress sources. Each entry must be a valid CIDR notation string (e.g. 10.0.0.0/8). When defined, the specified CIDR ranges are added to the ingress `from` rules using `ipBlock` entries and complement the other configured ingress sources. </br>  Example:  ``` explicitIpBlocks: - 35.191.0.0/16 - 130.211.0.0/22 ```
    //
    // **Note:** This function appends passed data to existing values
    withExplicitIpBlocksMixin(explicitIpBlocks): { networkPolicy+: { explicitIpBlocks+: if std.isArray(v=explicitIpBlocks) then explicitIpBlocks else [explicitIpBlocks] } },
    // A Kubernetes LabelSelector to explicitly select namespaces from which traffic could be allowed If explicitNamespacesSelector is missing or set to {}, only client Pods that are in the networkPolicy's namespace and that match other criteria, the ones that have the good label, can reach the grafana. But sometimes, we want the grafana to be accessible to clients from other namespaces, in this case, we can use this LabelSelector to select these namespaces, note that the networkPolicy's namespace should also be explicitly added. </br>  Example:  ``` explicitNamespacesSelector: matchLabels: role: frontend matchExpressions: - {key: role, operator: In, values: [frontend]} ```
    withExplicitNamespacesSelector(explicitNamespacesSelector): { networkPolicy+: { explicitNamespacesSelector: explicitNamespacesSelector } },
    // A Kubernetes LabelSelector to explicitly select namespaces from which traffic could be allowed If explicitNamespacesSelector is missing or set to {}, only client Pods that are in the networkPolicy's namespace and that match other criteria, the ones that have the good label, can reach the grafana. But sometimes, we want the grafana to be accessible to clients from other namespaces, in this case, we can use this LabelSelector to select these namespaces, note that the networkPolicy's namespace should also be explicitly added. </br>  Example:  ``` explicitNamespacesSelector: matchLabels: role: frontend matchExpressions: - {key: role, operator: In, values: [frontend]} ```
    //
    // **Note:** This function merges passed data with existing values
    withExplicitNamespacesSelectorMixin(explicitNamespacesSelector): { networkPolicy+: { explicitNamespacesSelector+: explicitNamespacesSelector } },
    // When true enables the creation of an ingress network policy
    withIngress(ingress): { networkPolicy+: { ingress: ingress } },
    withNatsCluster(natsCluster): { networkPolicy+: { natsCluster: natsCluster } },
    // **Note:** This function merges passed data with existing values
    withNatsClusterMixin(natsCluster): { networkPolicy+: { natsCluster+: natsCluster } },
  },
  persistence: {
    inMemory: {
      withEnabled(enabled): { persistence+: { inMemory+: { enabled: enabled } } },
    },
    // Transforms each element using the function f.
    mapAccessModes(f): { persistence+: { accessModes: std.map(f, super.accessModes) } },
    // Transforms each element using the function f.
    mapFinalizers(f): { persistence+: { finalizers: std.map(f, super.finalizers) } },
    withAccessModes(accessModes): { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // **Note:** This function appends passed data to existing values
    withAccessModesMixin(accessModes): { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    withDisableWarning(disableWarning): { persistence+: { disableWarning: disableWarning } },
    withEnabled(enabled): { persistence+: { enabled: enabled } },
    withExtraPvcLabels(extraPvcLabels): { persistence+: { extraPvcLabels: extraPvcLabels } },
    // **Note:** This function merges passed data with existing values
    withExtraPvcLabelsMixin(extraPvcLabels): { persistence+: { extraPvcLabels+: extraPvcLabels } },
    withFinalizers(finalizers): { persistence+: { finalizers: if std.isArray(v=finalizers) then finalizers else [finalizers] } },
    // **Note:** This function appends passed data to existing values
    withFinalizersMixin(finalizers): { persistence+: { finalizers+: if std.isArray(v=finalizers) then finalizers else [finalizers] } },
    withInMemory(inMemory): { persistence+: { inMemory: inMemory } },
    // **Note:** This function merges passed data with existing values
    withInMemoryMixin(inMemory): { persistence+: { inMemory+: inMemory } },
    withLookupVolumeName(lookupVolumeName): { persistence+: { lookupVolumeName: lookupVolumeName } },
    withPersistentVolumeClaimRetentionPolicy(persistentVolumeClaimRetentionPolicy): { persistence+: { persistentVolumeClaimRetentionPolicy: persistentVolumeClaimRetentionPolicy } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeClaimRetentionPolicyMixin(persistentVolumeClaimRetentionPolicy): { persistence+: { persistentVolumeClaimRetentionPolicy+: persistentVolumeClaimRetentionPolicy } },
    withSize(size): { persistence+: { size: size } },
    withType(type): { persistence+: { type: type } },
    withVolumeName(volumeName): { persistence+: { volumeName: volumeName } },
  },
  rbac: {
    // Transforms each element using the function f.
    mapExtraClusterRoleRules(f): { rbac+: { extraClusterRoleRules: std.map(f, super.extraClusterRoleRules) } },
    // Transforms each element using the function f.
    mapExtraRoleRules(f): { rbac+: { extraRoleRules: std.map(f, super.extraRoleRules) } },
    // Transforms each element using the function f.
    mapNamespaces(f): { rbac+: { namespaces: std.map(f, super.namespaces) } },
    withCreate(create): { rbac+: { create: create } },
    withExtraClusterRoleRules(extraClusterRoleRules): { rbac+: { extraClusterRoleRules: if std.isArray(v=extraClusterRoleRules) then extraClusterRoleRules else [extraClusterRoleRules] } },
    // **Note:** This function appends passed data to existing values
    withExtraClusterRoleRulesMixin(extraClusterRoleRules): { rbac+: { extraClusterRoleRules+: if std.isArray(v=extraClusterRoleRules) then extraClusterRoleRules else [extraClusterRoleRules] } },
    withExtraRoleRules(extraRoleRules): { rbac+: { extraRoleRules: if std.isArray(v=extraRoleRules) then extraRoleRules else [extraRoleRules] } },
    // **Note:** This function appends passed data to existing values
    withExtraRoleRulesMixin(extraRoleRules): { rbac+: { extraRoleRules+: if std.isArray(v=extraRoleRules) then extraRoleRules else [extraRoleRules] } },
    withNamespaced(namespaced): { rbac+: { namespaced: namespaced } },
    withNamespaces(namespaces): { rbac+: { namespaces: if std.isArray(v=namespaces) then namespaces else [namespaces] } },
    // **Note:** This function appends passed data to existing values
    withNamespacesMixin(namespaces): { rbac+: { namespaces+: if std.isArray(v=namespaces) then namespaces else [namespaces] } },
    withPspEnabled(pspEnabled): { rbac+: { pspEnabled: pspEnabled } },
    withPspUseAppArmor(pspUseAppArmor): { rbac+: { pspUseAppArmor: pspUseAppArmor } },
  },
  // BETA: Configure the gateway routes for the chart here. More routes can be added by adding a dictionary key like the 'main' route. Be aware that this is an early beta of this feature, kube-prometheus-stack does not guarantee this works and is subject to change. Being BETA this can/will change in the future without notice, do not use unless you want to take that risk [[ref]](https://gateway-api.sigs.k8s.io/references/spec/#gateway.networking.k8s.io%2fv1alpha2)
  route: {
    main: {
      // Transforms each element using the function f.
      mapAdditionalRules(f): { route+: { main+: { additionalRules: std.map(f, super.additionalRules) } } },
      // Transforms each element using the function f.
      mapFilters(f): { route+: { main+: { filters: std.map(f, super.filters) } } },
      // Transforms each element using the function f.
      mapHostnames(f): { route+: { main+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapMatches(f): { route+: { main+: { matches: std.map(f, super.matches) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { route+: { main+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Helpers to construct a single item of `matches`.
      matches: {
        path: {
          withType(type): { path+: { type: type } },
          withValue(value): { path+: { value: value } },
        },
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      withAdditionalRules(additionalRules): { route+: { main+: { additionalRules: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } } },
      // **Note:** This function appends passed data to existing values
      withAdditionalRulesMixin(additionalRules): { route+: { main+: { additionalRules+: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } } },
      withAnnotations(annotations): { route+: { main+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { route+: { main+: { annotations+: annotations } } },
      // Set the route apiVersion, e.g. gateway.networking.k8s.io/v1 or gateway.networking.k8s.io/v1alpha2
      withApiVersion(apiVersion): { route+: { main+: { apiVersion: apiVersion } } },
      // Enables or disables the route
      withEnabled(enabled): { route+: { main+: { enabled: enabled } } },
      withFilters(filters): { route+: { main+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { route+: { main+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      withHostnames(hostnames): { route+: { main+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { route+: { main+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      withHttpsRedirect(httpsRedirect): { route+: { main+: { httpsRedirect: httpsRedirect } } },
      // Set the route kind Valid options are GRPCRoute, HTTPRoute, TCPRoute, TLSRoute, UDPRoute
      withKind(kind): { route+: { main+: { kind: kind } } },
      withLabels(labels): { route+: { main+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { route+: { main+: { labels+: labels } } },
      withMatches(matches): { route+: { main+: { matches: if std.isArray(v=matches) then matches else [matches] } } },
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { route+: { main+: { matches+: if std.isArray(v=matches) then matches else [matches] } } },
      withParentRefs(parentRefs): { route+: { main+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { route+: { main+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      withSessionPersistence(sessionPersistence): { route+: { main+: { sessionPersistence: sessionPersistence } } },
      // **Note:** This function merges passed data with existing values
      withSessionPersistenceMixin(sessionPersistence): { route+: { main+: { sessionPersistence+: sessionPersistence } } },
      withTimeouts(timeouts): { route+: { main+: { timeouts: timeouts } } },
      // **Note:** This function merges passed data with existing values
      withTimeoutsMixin(timeouts): { route+: { main+: { timeouts+: timeouts } } },
    },
    withMain(main): { route+: { main: main } },
    // **Note:** This function merges passed data with existing values
    withMainMixin(main): { route+: { main+: main } },
  },
  service: {
    // Transforms each element using the function f.
    mapIpFamilies(f): { service+: { ipFamilies: std.map(f, super.ipFamilies) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    withAppProtocol(appProtocol): { service+: { appProtocol: appProtocol } },
    withEnabled(enabled): { service+: { enabled: enabled } },
    withIpFamilies(ipFamilies): { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    withIpFamilyPolicy(ipFamilyPolicy): { service+: { ipFamilyPolicy: ipFamilyPolicy } },
    withLabels(labels): { service+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { service+: { labels+: labels } },
    withLoadBalancerClass(loadBalancerClass): { service+: { loadBalancerClass: loadBalancerClass } },
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    withPort(port): { service+: { port: port } },
    withPortName(portName): { service+: { portName: portName } },
    withSessionAffinity(sessionAffinity): { service+: { sessionAffinity: sessionAffinity } },
    withTargetPort(targetPort): { service+: { targetPort: targetPort } },
    withTrafficDistribution(trafficDistribution): { service+: { trafficDistribution: trafficDistribution } },
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    withCreate(create): { serviceAccount+: { create: create } },
    withLabels(labels): { serviceAccount+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { serviceAccount+: { labels+: labels } },
    withName(name): { serviceAccount+: { name: name } },
    withNameTest(nameTest): { serviceAccount+: { nameTest: nameTest } },
  },
  serviceMonitor: {
    // Transforms each element using the function f.
    mapMetricRelabelings(f): { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } },
    // Transforms each element using the function f.
    mapRelabelings(f): { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } },
    // Transforms each element using the function f.
    mapTargetLabels(f): { serviceMonitor+: { targetLabels: std.map(f, super.targetLabels) } },
    withBasicAuth(basicAuth): { serviceMonitor+: { basicAuth: basicAuth } },
    // **Note:** This function merges passed data with existing values
    withBasicAuthMixin(basicAuth): { serviceMonitor+: { basicAuth+: basicAuth } },
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    withLabels(labels): { serviceMonitor+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { serviceMonitor+: { labels+: labels } },
    withMetricRelabelings(metricRelabelings): { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    // **Note:** This function appends passed data to existing values
    withMetricRelabelingsMixin(metricRelabelings): { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    withPath(path): { serviceMonitor+: { path: path } },
    withRelabelings(relabelings): { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    // **Note:** This function appends passed data to existing values
    withRelabelingsMixin(relabelings): { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    withScheme(scheme): { serviceMonitor+: { scheme: scheme } },
    withTargetLabels(targetLabels): { serviceMonitor+: { targetLabels: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } },
    // **Note:** This function appends passed data to existing values
    withTargetLabelsMixin(targetLabels): { serviceMonitor+: { targetLabels+: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } },
    withTlsConfig(tlsConfig): { serviceMonitor+: { tlsConfig: tlsConfig } },
    // **Note:** This function merges passed data with existing values
    withTlsConfigMixin(tlsConfig): { serviceMonitor+: { tlsConfig+: tlsConfig } },
  },
  sidecar: {
    alerts: {
      // Transforms each element using the function f.
      mapExtraMounts(f): { sidecar+: { alerts+: { extraMounts: std.map(f, super.extraMounts) } } },
      // Transforms each element using the function f.
      mapSearchNamespace(f): { sidecar+: { alerts+: { searchNamespace: std.map(f, super.searchNamespace) } } },
      withEnabled(enabled): { sidecar+: { alerts+: { enabled: enabled } } },
      withEnv(env): { sidecar+: { alerts+: { env: env } } },
      // **Note:** This function merges passed data with existing values
      withEnvMixin(env): { sidecar+: { alerts+: { env+: env } } },
      withEnvValueFrom(envValueFrom): { sidecar+: { alerts+: { envValueFrom: envValueFrom } } },
      // **Note:** This function merges passed data with existing values
      withEnvValueFromMixin(envValueFrom): { sidecar+: { alerts+: { envValueFrom+: envValueFrom } } },
      withExtraMounts(extraMounts): { sidecar+: { alerts+: { extraMounts: if std.isArray(v=extraMounts) then extraMounts else [extraMounts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraMountsMixin(extraMounts): { sidecar+: { alerts+: { extraMounts+: if std.isArray(v=extraMounts) then extraMounts else [extraMounts] } } },
      withInitAlerts(initAlerts): { sidecar+: { alerts+: { initAlerts: initAlerts } } },
      withLabel(label): { sidecar+: { alerts+: { label: label } } },
      withLabelValue(labelValue): { sidecar+: { alerts+: { labelValue: labelValue } } },
      withReloadURL(reloadURL): { sidecar+: { alerts+: { reloadURL: reloadURL } } },
      // Allowed values: `"configmap"`, `"secret"`, `"both"`, `null`
      withResource(resource): { sidecar+: { alerts+: { resource: resource } } },
      withResourceName(resourceName): { sidecar+: { alerts+: { resourceName: resourceName } } },
      withScript(script): { sidecar+: { alerts+: { script: script } } },
      withSearchNamespace(searchNamespace): { sidecar+: { alerts+: { searchNamespace: if std.isArray(v=searchNamespace) then searchNamespace else [searchNamespace] } } },
      // **Note:** This function appends passed data to existing values
      withSearchNamespaceMixin(searchNamespace): { sidecar+: { alerts+: { searchNamespace+: if std.isArray(v=searchNamespace) then searchNamespace else [searchNamespace] } } },
      withSizeLimit(sizeLimit): { sidecar+: { alerts+: { sizeLimit: sizeLimit } } },
      withSkipReload(skipReload): { sidecar+: { alerts+: { skipReload: skipReload } } },
      withWatchMethod(watchMethod): { sidecar+: { alerts+: { watchMethod: watchMethod } } },
    },
    dashboards: {
      // Transforms each element using the function f.
      mapExtraMounts(f): { sidecar+: { dashboards+: { extraMounts: std.map(f, super.extraMounts) } } },
      // Transforms each element using the function f.
      mapSearchNamespace(f): { sidecar+: { dashboards+: { searchNamespace: std.map(f, super.searchNamespace) } } },
      provider: {
        withAllowUiUpdates(allowUiUpdates): { sidecar+: { dashboards+: { provider+: { allowUiUpdates: allowUiUpdates } } } },
        withDisableDelete(disableDelete): { sidecar+: { dashboards+: { provider+: { disableDelete: disableDelete } } } },
        withFolder(folder): { sidecar+: { dashboards+: { provider+: { folder: folder } } } },
        withFolderUid(folderUid): { sidecar+: { dashboards+: { provider+: { folderUid: folderUid } } } },
        withFoldersFromFilesStructure(foldersFromFilesStructure): { sidecar+: { dashboards+: { provider+: { foldersFromFilesStructure: foldersFromFilesStructure } } } },
        withName(name): { sidecar+: { dashboards+: { provider+: { name: name } } } },
        withOrgid(orgid): { sidecar+: { dashboards+: { provider+: { orgid: orgid } } } },
        withType(type): { sidecar+: { dashboards+: { provider+: { type: type } } } },
      },
      withDefaultFolderName(defaultFolderName): { sidecar+: { dashboards+: { defaultFolderName: defaultFolderName } } },
      withEnabled(enabled): { sidecar+: { dashboards+: { enabled: enabled } } },
      withEnv(env): { sidecar+: { dashboards+: { env: env } } },
      // **Note:** This function merges passed data with existing values
      withEnvMixin(env): { sidecar+: { dashboards+: { env+: env } } },
      withEnvValueFrom(envValueFrom): { sidecar+: { dashboards+: { envValueFrom: envValueFrom } } },
      // **Note:** This function merges passed data with existing values
      withEnvValueFromMixin(envValueFrom): { sidecar+: { dashboards+: { envValueFrom+: envValueFrom } } },
      withExtraMounts(extraMounts): { sidecar+: { dashboards+: { extraMounts: if std.isArray(v=extraMounts) then extraMounts else [extraMounts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraMountsMixin(extraMounts): { sidecar+: { dashboards+: { extraMounts+: if std.isArray(v=extraMounts) then extraMounts else [extraMounts] } } },
      withFolder(folder): { sidecar+: { dashboards+: { folder: folder } } },
      withFolderAnnotation(folderAnnotation): { sidecar+: { dashboards+: { folderAnnotation: folderAnnotation } } },
      withInitDashboards(initDashboards): { sidecar+: { dashboards+: { initDashboards: initDashboards } } },
      withLabel(label): { sidecar+: { dashboards+: { label: label } } },
      withLabelValue(labelValue): { sidecar+: { dashboards+: { labelValue: labelValue } } },
      withProvider(provider): { sidecar+: { dashboards+: { provider: provider } } },
      // **Note:** This function merges passed data with existing values
      withProviderMixin(provider): { sidecar+: { dashboards+: { provider+: provider } } },
      withReloadURL(reloadURL): { sidecar+: { dashboards+: { reloadURL: reloadURL } } },
      // Allowed values: `"configmap"`, `"secret"`, `"both"`, `null`
      withResource(resource): { sidecar+: { dashboards+: { resource: resource } } },
      withResourceName(resourceName): { sidecar+: { dashboards+: { resourceName: resourceName } } },
      withSCProvider(scProvider): { sidecar+: { dashboards+: { SCProvider: scProvider } } },
      withScript(script): { sidecar+: { dashboards+: { script: script } } },
      withSearchNamespace(searchNamespace): { sidecar+: { dashboards+: { searchNamespace: if std.isArray(v=searchNamespace) then searchNamespace else [searchNamespace] } } },
      // **Note:** This function appends passed data to existing values
      withSearchNamespaceMixin(searchNamespace): { sidecar+: { dashboards+: { searchNamespace+: if std.isArray(v=searchNamespace) then searchNamespace else [searchNamespace] } } },
      withSizeLimit(sizeLimit): { sidecar+: { dashboards+: { sizeLimit: sizeLimit } } },
      withSkipReload(skipReload): { sidecar+: { dashboards+: { skipReload: skipReload } } },
      withWatchMethod(watchMethod): { sidecar+: { dashboards+: { watchMethod: watchMethod } } },
    },
    datasources: {
      // Transforms each element using the function f.
      mapExtraMounts(f): { sidecar+: { datasources+: { extraMounts: std.map(f, super.extraMounts) } } },
      // Transforms each element using the function f.
      mapSearchNamespace(f): { sidecar+: { datasources+: { searchNamespace: std.map(f, super.searchNamespace) } } },
      withEnabled(enabled): { sidecar+: { datasources+: { enabled: enabled } } },
      withEnv(env): { sidecar+: { datasources+: { env: env } } },
      // **Note:** This function merges passed data with existing values
      withEnvMixin(env): { sidecar+: { datasources+: { env+: env } } },
      withEnvValueFrom(envValueFrom): { sidecar+: { datasources+: { envValueFrom: envValueFrom } } },
      // **Note:** This function merges passed data with existing values
      withEnvValueFromMixin(envValueFrom): { sidecar+: { datasources+: { envValueFrom+: envValueFrom } } },
      withExtraMounts(extraMounts): { sidecar+: { datasources+: { extraMounts: if std.isArray(v=extraMounts) then extraMounts else [extraMounts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraMountsMixin(extraMounts): { sidecar+: { datasources+: { extraMounts+: if std.isArray(v=extraMounts) then extraMounts else [extraMounts] } } },
      withInitDatasources(initDatasources): { sidecar+: { datasources+: { initDatasources: initDatasources } } },
      withLabel(label): { sidecar+: { datasources+: { label: label } } },
      withLabelValue(labelValue): { sidecar+: { datasources+: { labelValue: labelValue } } },
      withReloadURL(reloadURL): { sidecar+: { datasources+: { reloadURL: reloadURL } } },
      // Allowed values: `"configmap"`, `"secret"`, `"both"`, `null`
      withResource(resource): { sidecar+: { datasources+: { resource: resource } } },
      withResourceName(resourceName): { sidecar+: { datasources+: { resourceName: resourceName } } },
      withScript(script): { sidecar+: { datasources+: { script: script } } },
      withSearchNamespace(searchNamespace): { sidecar+: { datasources+: { searchNamespace: if std.isArray(v=searchNamespace) then searchNamespace else [searchNamespace] } } },
      // **Note:** This function appends passed data to existing values
      withSearchNamespaceMixin(searchNamespace): { sidecar+: { datasources+: { searchNamespace+: if std.isArray(v=searchNamespace) then searchNamespace else [searchNamespace] } } },
      withSizeLimit(sizeLimit): { sidecar+: { datasources+: { sizeLimit: sizeLimit } } },
      withSkipReload(skipReload): { sidecar+: { datasources+: { skipReload: skipReload } } },
      withWatchMethod(watchMethod): { sidecar+: { datasources+: { watchMethod: watchMethod } } },
    },
    image: {
      // The Docker registry
      withRegistry(registry): { sidecar+: { image+: { registry: registry } } },
      withRepository(repository): { sidecar+: { image+: { repository: repository } } },
      withSha(sha): { sidecar+: { image+: { sha: sha } } },
      withTag(tag): { sidecar+: { image+: { tag: tag } } },
    },
    notifiers: {
      // Transforms each element using the function f.
      mapExtraMounts(f): { sidecar+: { notifiers+: { extraMounts: std.map(f, super.extraMounts) } } },
      // Transforms each element using the function f.
      mapSearchNamespace(f): { sidecar+: { notifiers+: { searchNamespace: std.map(f, super.searchNamespace) } } },
      withEnabled(enabled): { sidecar+: { notifiers+: { enabled: enabled } } },
      withEnv(env): { sidecar+: { notifiers+: { env: env } } },
      // **Note:** This function merges passed data with existing values
      withEnvMixin(env): { sidecar+: { notifiers+: { env+: env } } },
      withExtraMounts(extraMounts): { sidecar+: { notifiers+: { extraMounts: if std.isArray(v=extraMounts) then extraMounts else [extraMounts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraMountsMixin(extraMounts): { sidecar+: { notifiers+: { extraMounts+: if std.isArray(v=extraMounts) then extraMounts else [extraMounts] } } },
      withInitNotifiers(initNotifiers): { sidecar+: { notifiers+: { initNotifiers: initNotifiers } } },
      withLabel(label): { sidecar+: { notifiers+: { label: label } } },
      withLabelValue(labelValue): { sidecar+: { notifiers+: { labelValue: labelValue } } },
      withReloadURL(reloadURL): { sidecar+: { notifiers+: { reloadURL: reloadURL } } },
      // Allowed values: `"configmap"`, `"secret"`, `"both"`, `null`
      withResource(resource): { sidecar+: { notifiers+: { resource: resource } } },
      withResourceName(resourceName): { sidecar+: { notifiers+: { resourceName: resourceName } } },
      withScript(script): { sidecar+: { notifiers+: { script: script } } },
      withSearchNamespace(searchNamespace): { sidecar+: { notifiers+: { searchNamespace: if std.isArray(v=searchNamespace) then searchNamespace else [searchNamespace] } } },
      // **Note:** This function appends passed data to existing values
      withSearchNamespaceMixin(searchNamespace): { sidecar+: { notifiers+: { searchNamespace+: if std.isArray(v=searchNamespace) then searchNamespace else [searchNamespace] } } },
      withSizeLimit(sizeLimit): { sidecar+: { notifiers+: { sizeLimit: sizeLimit } } },
      withSkipReload(skipReload): { sidecar+: { notifiers+: { skipReload: skipReload } } },
      withWatchMethod(watchMethod): { sidecar+: { notifiers+: { watchMethod: watchMethod } } },
    },
    plugins: {
      // Transforms each element using the function f.
      mapExtraMounts(f): { sidecar+: { plugins+: { extraMounts: std.map(f, super.extraMounts) } } },
      // Transforms each element using the function f.
      mapSearchNamespace(f): { sidecar+: { plugins+: { searchNamespace: std.map(f, super.searchNamespace) } } },
      withEnabled(enabled): { sidecar+: { plugins+: { enabled: enabled } } },
      withEnv(env): { sidecar+: { plugins+: { env: env } } },
      // **Note:** This function merges passed data with existing values
      withEnvMixin(env): { sidecar+: { plugins+: { env+: env } } },
      withExtraMounts(extraMounts): { sidecar+: { plugins+: { extraMounts: if std.isArray(v=extraMounts) then extraMounts else [extraMounts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraMountsMixin(extraMounts): { sidecar+: { plugins+: { extraMounts+: if std.isArray(v=extraMounts) then extraMounts else [extraMounts] } } },
      withInitPlugins(initPlugins): { sidecar+: { plugins+: { initPlugins: initPlugins } } },
      withLabel(label): { sidecar+: { plugins+: { label: label } } },
      withLabelValue(labelValue): { sidecar+: { plugins+: { labelValue: labelValue } } },
      withReloadURL(reloadURL): { sidecar+: { plugins+: { reloadURL: reloadURL } } },
      // Allowed values: `"configmap"`, `"secret"`, `"both"`, `null`
      withResource(resource): { sidecar+: { plugins+: { resource: resource } } },
      withResourceName(resourceName): { sidecar+: { plugins+: { resourceName: resourceName } } },
      withScript(script): { sidecar+: { plugins+: { script: script } } },
      withSearchNamespace(searchNamespace): { sidecar+: { plugins+: { searchNamespace: if std.isArray(v=searchNamespace) then searchNamespace else [searchNamespace] } } },
      // **Note:** This function appends passed data to existing values
      withSearchNamespaceMixin(searchNamespace): { sidecar+: { plugins+: { searchNamespace+: if std.isArray(v=searchNamespace) then searchNamespace else [searchNamespace] } } },
      withSizeLimit(sizeLimit): { sidecar+: { plugins+: { sizeLimit: sizeLimit } } },
      withSkipReload(skipReload): { sidecar+: { plugins+: { skipReload: skipReload } } },
      withWatchMethod(watchMethod): { sidecar+: { plugins+: { watchMethod: watchMethod } } },
    },
    repositories: {
      // Transforms each element using the function f.
      mapExtraMounts(f): { sidecar+: { repositories+: { extraMounts: std.map(f, super.extraMounts) } } },
      // Transforms each element using the function f.
      mapSearchNamespace(f): { sidecar+: { repositories+: { searchNamespace: std.map(f, super.searchNamespace) } } },
      withApiNamespace(apiNamespace): { sidecar+: { repositories+: { apiNamespace: apiNamespace } } },
      withApiSkipTlsVerify(apiSkipTlsVerify): { sidecar+: { repositories+: { apiSkipTlsVerify: apiSkipTlsVerify } } },
      withApiTimeout(apiTimeout): { sidecar+: { repositories+: { apiTimeout: apiTimeout } } },
      withApiURL(apiURL): { sidecar+: { repositories+: { apiURL: apiURL } } },
      withEnabled(enabled): { sidecar+: { repositories+: { enabled: enabled } } },
      withEnv(env): { sidecar+: { repositories+: { env: env } } },
      // **Note:** This function merges passed data with existing values
      withEnvMixin(env): { sidecar+: { repositories+: { env+: env } } },
      withEnvValueFrom(envValueFrom): { sidecar+: { repositories+: { envValueFrom: envValueFrom } } },
      // **Note:** This function merges passed data with existing values
      withEnvValueFromMixin(envValueFrom): { sidecar+: { repositories+: { envValueFrom+: envValueFrom } } },
      withExtraMounts(extraMounts): { sidecar+: { repositories+: { extraMounts: if std.isArray(v=extraMounts) then extraMounts else [extraMounts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraMountsMixin(extraMounts): { sidecar+: { repositories+: { extraMounts+: if std.isArray(v=extraMounts) then extraMounts else [extraMounts] } } },
      withHealthPort(healthPort): { sidecar+: { repositories+: { healthPort: healthPort } } },
      withLabel(label): { sidecar+: { repositories+: { label: label } } },
      withLabelValue(labelValue): { sidecar+: { repositories+: { labelValue: labelValue } } },
      // Allowed values: `"configmap"`, `"secret"`, `"both"`, `null`
      withResource(resource): { sidecar+: { repositories+: { resource: resource } } },
      withResourceName(resourceName): { sidecar+: { repositories+: { resourceName: resourceName } } },
      withSearchNamespace(searchNamespace): { sidecar+: { repositories+: { searchNamespace: if std.isArray(v=searchNamespace) then searchNamespace else [searchNamespace] } } },
      // **Note:** This function appends passed data to existing values
      withSearchNamespaceMixin(searchNamespace): { sidecar+: { repositories+: { searchNamespace+: if std.isArray(v=searchNamespace) then searchNamespace else [searchNamespace] } } },
      withSizeLimit(sizeLimit): { sidecar+: { repositories+: { sizeLimit: sizeLimit } } },
      // Allowed values: `"WATCH"`, `"SLEEP"`, `null`
      withWatchMethod(watchMethod): { sidecar+: { repositories+: { watchMethod: watchMethod } } },
    },
    withAlerts(alerts): { sidecar+: { alerts: alerts } },
    // **Note:** This function merges passed data with existing values
    withAlertsMixin(alerts): { sidecar+: { alerts+: alerts } },
    withDashboards(dashboards): { sidecar+: { dashboards: dashboards } },
    // **Note:** This function merges passed data with existing values
    withDashboardsMixin(dashboards): { sidecar+: { dashboards+: dashboards } },
    withDatasources(datasources): { sidecar+: { datasources: datasources } },
    // **Note:** This function merges passed data with existing values
    withDatasourcesMixin(datasources): { sidecar+: { datasources+: datasources } },
    withEnableUniqueFilenames(enableUniqueFilenames): { sidecar+: { enableUniqueFilenames: enableUniqueFilenames } },
    withImage(image): { sidecar+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { sidecar+: { image+: image } },
    withImagePullPolicy(imagePullPolicy): { sidecar+: { imagePullPolicy: imagePullPolicy } },
    withLivenessProbe(livenessProbe): { sidecar+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { sidecar+: { livenessProbe+: livenessProbe } },
    withNotifiers(notifiers): { sidecar+: { notifiers: notifiers } },
    // **Note:** This function merges passed data with existing values
    withNotifiersMixin(notifiers): { sidecar+: { notifiers+: notifiers } },
    withPlugins(plugins): { sidecar+: { plugins: plugins } },
    // **Note:** This function merges passed data with existing values
    withPluginsMixin(plugins): { sidecar+: { plugins+: plugins } },
    withReadinessProbe(readinessProbe): { sidecar+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { sidecar+: { readinessProbe+: readinessProbe } },
    withRepositories(repositories): { sidecar+: { repositories: repositories } },
    // **Note:** This function merges passed data with existing values
    withRepositoriesMixin(repositories): { sidecar+: { repositories+: repositories } },
    withResources(resources): { sidecar+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { sidecar+: { resources+: resources } },
    withSecurityContext(securityContext): { sidecar+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { sidecar+: { securityContext+: securityContext } },
    // Allocate dedicated health ports for regular alert, dashboard, datasource, and notifier sidecars. Shared readiness or liveness probes disable automatic allocation. When HEALTH_PORT uses envValueFrom or a Kubernetes environment variable reference, set distinct ports explicitly for the sidecars in the pod.
    withUseUniqueHealthPorts(useUniqueHealthPorts): { sidecar+: { useUniqueHealthPorts: useUniqueHealthPorts } },
  },
  smtp: {
    withExistingSecret(existingSecret): { smtp+: { existingSecret: existingSecret } },
    withPasswordKey(passwordKey): { smtp+: { passwordKey: passwordKey } },
    withUserKey(userKey): { smtp+: { userKey: userKey } },
  },
  testFramework: {
    image: {
      // The Docker registry
      withRegistry(registry): { testFramework+: { image+: { registry: registry } } },
      withRepository(repository): { testFramework+: { image+: { repository: repository } } },
      withTag(tag): { testFramework+: { image+: { tag: tag } } },
    },
    withContainerSecurityContext(containerSecurityContext): { testFramework+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { testFramework+: { containerSecurityContext+: containerSecurityContext } },
    withEnabled(enabled): { testFramework+: { enabled: enabled } },
    withImage(image): { testFramework+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { testFramework+: { image+: image } },
    withImagePullPolicy(imagePullPolicy): { testFramework+: { imagePullPolicy: imagePullPolicy } },
    withResources(resources): { testFramework+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { testFramework+: { resources+: resources } },
    withSecurityContext(securityContext): { testFramework+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { testFramework+: { securityContext+: securityContext } },
  },
  verticalPodAutoscaler: {
    controlledResources: {
      withCpu(cpu): { verticalPodAutoscaler+: { controlledResources+: { cpu: cpu } } },
      withMemory(memory): { verticalPodAutoscaler+: { controlledResources+: { memory: memory } } },
    },
    withControlledResources(controlledResources): { verticalPodAutoscaler+: { controlledResources: controlledResources } },
    // **Note:** This function merges passed data with existing values
    withControlledResourcesMixin(controlledResources): { verticalPodAutoscaler+: { controlledResources+: controlledResources } },
    withEnabled(enabled): { verticalPodAutoscaler+: { enabled: enabled } },
    withMaxAllowed(maxAllowed): { verticalPodAutoscaler+: { maxAllowed: maxAllowed } },
    // **Note:** This function merges passed data with existing values
    withMaxAllowedMixin(maxAllowed): { verticalPodAutoscaler+: { maxAllowed+: maxAllowed } },
    withMinAllowed(minAllowed): { verticalPodAutoscaler+: { minAllowed: minAllowed } },
    // **Note:** This function merges passed data with existing values
    withMinAllowedMixin(minAllowed): { verticalPodAutoscaler+: { minAllowed+: minAllowed } },
    withUpdateMode(updateMode): { verticalPodAutoscaler+: { updateMode: updateMode } },
  },
  withAdmin(admin): { admin: admin },
  // **Note:** This function merges passed data with existing values
  withAdminMixin(admin): { admin+: admin },
  withAdminUser(adminUser): { adminUser: adminUser },
  withAffinity(affinity): { affinity: affinity },
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  withAlerting(alerting): { alerting: alerting },
  // **Note:** This function merges passed data with existing values
  withAlertingMixin(alerting): { alerting+: alerting },
  withAssertNoLeakedSecrets(assertNoLeakedSecrets): { assertNoLeakedSecrets: assertNoLeakedSecrets },
  withAutomountServiceAccountToken(automountServiceAccountToken): { automountServiceAccountToken: automountServiceAccountToken },
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  withCreateConfigmap(createConfigmap): { createConfigmap: createConfigmap },
  withDashboardProviders(dashboardProviders): { dashboardProviders: dashboardProviders },
  // **Note:** This function merges passed data with existing values
  withDashboardProvidersMixin(dashboardProviders): { dashboardProviders+: dashboardProviders },
  withDashboards(dashboards): { dashboards: dashboards },
  withDashboardsConfigMaps(dashboardsConfigMaps): { dashboardsConfigMaps: dashboardsConfigMaps },
  // **Note:** This function merges passed data with existing values
  withDashboardsConfigMapsMixin(dashboardsConfigMaps): { dashboardsConfigMaps+: dashboardsConfigMaps },
  // **Note:** This function merges passed data with existing values
  withDashboardsMixin(dashboards): { dashboards+: dashboards },
  withDatasources(datasources): { datasources: datasources },
  // **Note:** This function merges passed data with existing values
  withDatasourcesMixin(datasources): { datasources+: datasources },
  withDefaultCurlOptions(defaultCurlOptions): { defaultCurlOptions: defaultCurlOptions },
  withDefaultShellOptions(defaultShellOptions): { defaultShellOptions: defaultShellOptions },
  withDeploymentStrategy(deploymentStrategy): { deploymentStrategy: deploymentStrategy },
  // **Note:** This function merges passed data with existing values
  withDeploymentStrategyMixin(deploymentStrategy): { deploymentStrategy+: deploymentStrategy },
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  withDownloadDashboards(downloadDashboards): { downloadDashboards: downloadDashboards },
  withDownloadDashboardsImage(downloadDashboardsImage): { downloadDashboardsImage: downloadDashboardsImage },
  // **Note:** This function merges passed data with existing values
  withDownloadDashboardsImageMixin(downloadDashboardsImage): { downloadDashboardsImage+: downloadDashboardsImage },
  // **Note:** This function merges passed data with existing values
  withDownloadDashboardsMixin(downloadDashboards): { downloadDashboards+: downloadDashboards },
  withEnableKubeBackwardCompatibility(enableKubeBackwardCompatibility): { enableKubeBackwardCompatibility: enableKubeBackwardCompatibility },
  withEnableServiceLinks(enableServiceLinks): { enableServiceLinks: enableServiceLinks },
  withEnv(env): { env: env },
  withEnvFromConfigMaps(envFromConfigMaps): { envFromConfigMaps: if std.isArray(v=envFromConfigMaps) then envFromConfigMaps else [envFromConfigMaps] },
  // **Note:** This function appends passed data to existing values
  withEnvFromConfigMapsMixin(envFromConfigMaps): { envFromConfigMaps+: if std.isArray(v=envFromConfigMaps) then envFromConfigMaps else [envFromConfigMaps] },
  withEnvFromSecret(envFromSecret): { envFromSecret: envFromSecret },
  withEnvFromSecrets(envFromSecrets): { envFromSecrets: if std.isArray(v=envFromSecrets) then envFromSecrets else [envFromSecrets] },
  // **Note:** This function appends passed data to existing values
  withEnvFromSecretsMixin(envFromSecrets): { envFromSecrets+: if std.isArray(v=envFromSecrets) then envFromSecrets else [envFromSecrets] },
  // **Note:** This function merges passed data with existing values
  withEnvMixin(env): { env+: env },
  withEnvRenderSecret(envRenderSecret): { envRenderSecret: envRenderSecret },
  // **Note:** This function merges passed data with existing values
  withEnvRenderSecretMixin(envRenderSecret): { envRenderSecret+: envRenderSecret },
  withEnvValueFrom(envValueFrom): { envValueFrom: envValueFrom },
  // **Note:** This function merges passed data with existing values
  withEnvValueFromMixin(envValueFrom): { envValueFrom+: envValueFrom },
  withExtraConfigmapMounts(extraConfigmapMounts): { extraConfigmapMounts: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] },
  // **Note:** This function appends passed data to existing values
  withExtraConfigmapMountsMixin(extraConfigmapMounts): { extraConfigmapMounts+: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] },
  withExtraContainerVolumes(extraContainerVolumes): { extraContainerVolumes: if std.isArray(v=extraContainerVolumes) then extraContainerVolumes else [extraContainerVolumes] },
  // **Note:** This function appends passed data to existing values
  withExtraContainerVolumesMixin(extraContainerVolumes): { extraContainerVolumes+: if std.isArray(v=extraContainerVolumes) then extraContainerVolumes else [extraContainerVolumes] },
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  withExtraEmptyDirMounts(extraEmptyDirMounts): { extraEmptyDirMounts: if std.isArray(v=extraEmptyDirMounts) then extraEmptyDirMounts else [extraEmptyDirMounts] },
  // **Note:** This function appends passed data to existing values
  withExtraEmptyDirMountsMixin(extraEmptyDirMounts): { extraEmptyDirMounts+: if std.isArray(v=extraEmptyDirMounts) then extraEmptyDirMounts else [extraEmptyDirMounts] },
  withExtraExposePorts(extraExposePorts): { extraExposePorts: if std.isArray(v=extraExposePorts) then extraExposePorts else [extraExposePorts] },
  // **Note:** This function appends passed data to existing values
  withExtraExposePortsMixin(extraExposePorts): { extraExposePorts+: if std.isArray(v=extraExposePorts) then extraExposePorts else [extraExposePorts] },
  withExtraInitContainers(extraInitContainers): { extraInitContainers: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  // **Note:** This function appends passed data to existing values
  withExtraInitContainersMixin(extraInitContainers): { extraInitContainers+: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  withExtraLabels(extraLabels): { extraLabels: extraLabels },
  // **Note:** This function merges passed data with existing values
  withExtraLabelsMixin(extraLabels): { extraLabels+: extraLabels },
  withExtraObjects(extraObjects): { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // **Note:** This function appends passed data to existing values
  withExtraObjectsMixin(extraObjects): { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  withExtraSecretMounts(extraSecretMounts): { extraSecretMounts: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] },
  // **Note:** This function appends passed data to existing values
  withExtraSecretMountsMixin(extraSecretMounts): { extraSecretMounts+: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] },
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withGoMemLimit(goMemLimit): { goMemLimit: goMemLimit },
  // **Note:** This function merges passed data with existing values
  withGoMemLimitMixin(goMemLimit): { goMemLimit+: goMemLimit },
  withGossipPortName(gossipPortName): { gossipPortName: gossipPortName },
  withGrafanaIni(grafanaIni): { 'grafana.ini': grafanaIni },
  // **Note:** This function merges passed data with existing values
  withGrafanaIniMixin(grafanaIni): { 'grafana.ini'+: grafanaIni },
  withHeadlessService(headlessService): { headlessService: headlessService },
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  withHostUsers(hostUsers): { hostUsers: hostUsers },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImageRenderer(imageRenderer): { imageRenderer: imageRenderer },
  // **Note:** This function merges passed data with existing values
  withImageRendererMixin(imageRenderer): { imageRenderer+: imageRenderer },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  withInitChownData(initChownData): { initChownData: initChownData },
  // **Note:** This function merges passed data with existing values
  withInitChownDataMixin(initChownData): { initChownData+: initChownData },
  withLdap(ldap): { ldap: ldap },
  // **Note:** This function merges passed data with existing values
  withLdapMixin(ldap): { ldap+: ldap },
  withLifecycleHooks(lifecycleHooks): { lifecycleHooks: lifecycleHooks },
  // **Note:** This function merges passed data with existing values
  withLifecycleHooksMixin(lifecycleHooks): { lifecycleHooks+: lifecycleHooks },
  // Configure Gateway API ListenerSet resources for the chart. ListenerSet allows attaching additional listeners to an existing Gateway. More listener sets can be added by adding a dictionary key like the 'main' entry. The default apiVersion requires Gateway API v1.5.0 or later with ListenerSet support. The parent Gateway must permit attachment through allowedListeners. See the [Gateway API ListenerSet documentation](https://gateway-api.sigs.k8s.io/reference/api-types/listenerset/).
  withListenerSet(listenerSet): { listenerSet: listenerSet },
  // Configure Gateway API ListenerSet resources for the chart. ListenerSet allows attaching additional listeners to an existing Gateway. More listener sets can be added by adding a dictionary key like the 'main' entry. The default apiVersion requires Gateway API v1.5.0 or later with ListenerSet support. The parent Gateway must permit attachment through allowedListeners. See the [Gateway API ListenerSet documentation](https://gateway-api.sigs.k8s.io/reference/api-types/listenerset/).
  //
  // **Note:** This function merges passed data with existing values
  withListenerSetMixin(listenerSet): { listenerSet+: listenerSet },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withNotifiers(notifiers): { notifiers: notifiers },
  // **Note:** This function merges passed data with existing values
  withNotifiersMixin(notifiers): { notifiers+: notifiers },
  withPersistence(persistence): { persistence: persistence },
  // **Note:** This function merges passed data with existing values
  withPersistenceMixin(persistence): { persistence+: persistence },
  withPlugins(plugins): { plugins: if std.isArray(v=plugins) then plugins else [plugins] },
  // **Note:** This function appends passed data to existing values
  withPluginsMixin(plugins): { plugins+: if std.isArray(v=plugins) then plugins else [plugins] },
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  withPodManagementPolicy(podManagementPolicy): { podManagementPolicy: podManagementPolicy },
  withPodPortName(podPortName): { podPortName: podPortName },
  withProgressDeadlineSeconds(progressDeadlineSeconds): { progressDeadlineSeconds: progressDeadlineSeconds },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  withReplicas(replicas): { replicas: replicas },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  // BETA: Configure the gateway routes for the chart here. More routes can be added by adding a dictionary key like the 'main' route. Be aware that this is an early beta of this feature, kube-prometheus-stack does not guarantee this works and is subject to change. Being BETA this can/will change in the future without notice, do not use unless you want to take that risk [[ref]](https://gateway-api.sigs.k8s.io/references/spec/#gateway.networking.k8s.io%2fv1alpha2)
  withRoute(route): { route: route },
  // BETA: Configure the gateway routes for the chart here. More routes can be added by adding a dictionary key like the 'main' route. Be aware that this is an early beta of this feature, kube-prometheus-stack does not guarantee this works and is subject to change. Being BETA this can/will change in the future without notice, do not use unless you want to take that risk [[ref]](https://gateway-api.sigs.k8s.io/references/spec/#gateway.networking.k8s.io%2fv1alpha2)
  //
  // **Note:** This function merges passed data with existing values
  withRouteMixin(route): { route+: route },
  withSecurityContext(securityContext): { securityContext: securityContext },
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  withShadowBundledPlugins(shadowBundledPlugins): { shadowBundledPlugins: shadowBundledPlugins },
  withShareProcessNamespace(shareProcessNamespace): { shareProcessNamespace: shareProcessNamespace },
  withSidecar(sidecar): { sidecar: sidecar },
  // **Note:** This function merges passed data with existing values
  withSidecarMixin(sidecar): { sidecar+: sidecar },
  withSmtp(smtp): { smtp: smtp },
  // **Note:** This function merges passed data with existing values
  withSmtpMixin(smtp): { smtp+: smtp },
  withStartupProbe(startupProbe): { startupProbe: startupProbe },
  // **Note:** This function merges passed data with existing values
  withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
  withTestFramework(testFramework): { testFramework: testFramework },
  // **Note:** This function merges passed data with existing values
  withTestFrameworkMixin(testFramework): { testFramework+: testFramework },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  withUseStatefulSet(useStatefulSet): { useStatefulSet: useStatefulSet },
  withVerticalPodAutoscaler(verticalPodAutoscaler): { verticalPodAutoscaler: verticalPodAutoscaler },
  // **Note:** This function merges passed data with existing values
  withVerticalPodAutoscalerMixin(verticalPodAutoscaler): { verticalPodAutoscaler+: verticalPodAutoscaler },
}
