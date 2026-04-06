function fn() {
  var env = karate.env; // get system property 'karate.env'
  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'dev';
  }
  var config = {
    env: env,
    baseURL: '',
    apiKey: '',
    workspaceId: '',
    userId: '',
    projectId: ''
  };
  if (env == 'dev') {
    config.baseURL = 'https://api.clockify.me/api/v1';
    config.apiKey = karate.properties['clockify.apiKey'] || 'YOUR_CLOCKIFY_API_KEY';
    config.workspaceId = karate.properties['clockify.workspaceId'] || 'YOUR_WORKSPACE_ID';
    config.userId = karate.properties['clockify.userId'] || 'YOUR_USER_ID';
    config.projectId = karate.properties['clockify.projectId'] || 'YOUR_PROJECT_ID';
  } else if (env == 'cert') {
    config.baseURL = 'https://api.clockify.me/api/v1';
    config.apiKey = karate.properties['clockify.apiKey'] || 'YOUR_CLOCKIFY_API_KEY';
    config.workspaceId = karate.properties['clockify.workspaceId'] || 'YOUR_WORKSPACE_ID';
    config.userId = karate.properties['clockify.userId'] || 'YOUR_USER_ID';
    config.projectId = karate.properties['clockify.projectId'] || 'YOUR_PROJECT_ID';
  }
  karate.configure('ssl', true);
  return config;
}