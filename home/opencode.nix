{ pkgs, lib, unstablePkgs, osConfig, ... }:
{
  programs.opencode = {
    enable = true;
    enableMcpIntegration = true;
    package = unstablePkgs.opencode; # 2.x
    settings = {
      model = "opencode/deepseek-v4.1-flash-free";
      agents = {
        explore = {
          model = "opencode/deepseek-v4.1-flash-free";
        };
        general = {
          model = "aitunnel/qwen3.7-plus";
        };
        reviewer = {
          description = "Reviews changes for correctness and regressions";
          mode = "subagent";
          model = "aitunnel/glm-5.3";
          permissions = [
            { action = "edit"; resource = "*"; effect = "deny"; }
            { action = "shell"; resource = "*"; effect = "deny"; }
          ];
        };
        lead = {
          description = "Decomposes an epic issue into issues and a work plan for each issue";
          mode = "subagent";
          model = "aitunnel/glm-5.3";
          permissions = [
            { action = "edit"; resource = "*"; effect = "deny"; }
            { action = "shell"; resource = "*"; effect = "deny"; }
          ];
        };
        analyst = {
          description = "Turns a brief issue description into use cases";
          mode = "subagent";
          model = "aitunnel/qwen3.7-plus";
          permissions = [
            { action = "edit"; resource = "*"; effect = "deny"; }
            { action = "shell"; resource = "*"; effect = "deny"; }
          ];
        };
        tester = {
          description = "Generates test cases";
          mode = "subagent";
          model = "aitunnel/glm-5.3-flash";
          permissions = [
            { action = "edit"; resource = "*"; effect = "deny"; }
            { action = "shell"; resource = "*"; effect = "deny"; }
          ];
        };
        coder = {
          description = "Writes code and unit and integration tests from a test case list";
          mode = "subagent";
          model = "aitunnel/deepseek-v4.1-flash";
          permissions = [
            { action = "edit"; resource = "*"; effect = "allow"; }
            { action = "shell"; resource = "*"; effect = "allow"; }
          ];
        };
      };
      providers = {
        aitunnel = {
          name = "AITUNNEL";
          env = [ "AITUNNEL_API_KEY" ];
          package = "@opencode/ai/providers/openai-compatible";
          settings = {
            baseURL = "https://api.aitunnel.ru/v1";
            apiKey = "{file:${osConfig.sops.secrets.aitunnel-opencode-token.path}}";
          };
          models = {
            "deepseek-v4.1-flash" = {
              name = "DeepSeek V4.1 Flash";
              limit = { context = 1048576; output = 384000; };
              capabilities = {
                tools = true;
                input = [ "text" "image" ];
                output = [ "text" ];
                reasoning = { supported = true; effort = [ "low" "medium" "high" ]; };
              };
            };
            "glm-5.3" = {
              name = "GLM 5.3";
              limit = { context = 1048576; output = 131072; };
              capabilities = {
                tools = true;
                input = [ "text" ];
                output = [ "text" ];
                reasoning = { supported = true; effort = [ "low" "medium" "high" ]; };
              };
            };
            "glm-5.3-flash" = {
              name = "GLM 5.3 Flash";
              limit = { context = 1048576; output = 131072; };
              capabilities = {
                tools = true;
                input = [ "text" "image" ];
                output = [ "text" ];
                reasoning = { supported = true; effort = [ "low" "medium" "high" ]; };
              };
            };
            "qwen3.7-plus" = {
              name = "Qwen 3.7 Plus";
              limit = { context = 1000000; output = 65536; };
              capabilities = {
                tools = true;
                input = [ "text" "image" ];
                output = [ "text" ];
                reasoning = { supported = true; effort = [ "low" "medium" "high" ]; };
              };
            };
          };
        };
      };
    };
  };
}

