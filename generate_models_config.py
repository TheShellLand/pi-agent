import os
import json


def provider_template(name, baseUrl, models):
    return name, dict(
        baseUrl=baseUrl,
        api='openai-completions',
        apiKey='ollama',
        models=models,
    )


def model_template(
        name,
        input=['text', 'image', 'audio', 'video'],
        reasoning=True,
        contextWindow=20000,
        maxTokens=20000,
        thinkingLevelMap=dict(off='off', minimal='minimal', low='low',
                               medium='medium', high='high'),
):

    model = dict(
        id=name,
        input=input,
        thinkingLevelMap=thinkingLevelMap,
        contextWindow=contextWindow,
    )

    if reasoning:
        model['reasoning'] = reasoning

    if maxTokens is not None:
        model['maxTokens'] = maxTokens

    return model


def build_models_config(providers):
    models_config = dict()
    models_config['providers'] = {x[0]: x[1] for x in providers}
    return models_config


def write_models_config(config):
    with open('models.json', 'w') as file:
        file.write(json.dumps(config, indent=2))
    # print(os.stat('models.json'))


def main():
    models = [
        model_template(name='gemma4:12b', input=['text', 'image']),
        model_template(name='qwen4:35b-a3b', input=['text', 'image'], thinkingLevelMap={
            'false': 'off',
            'low': 'low',
            'medium': 'high',
            'high': 'high',
            'xhigh': 'xhigh',
            'max': 'xhigh'
        }),
        model_template(name='igorls/gemma-4-12B-it-heretic-GGUF', input=['text', 'image']),
        model_template(name='gemma4:26b', input=['text', 'image']),
    ]

    providers = (
        provider_template(name='ollama_gpu_1080ti_tailscale',
                          baseUrl='http://100.120.42.82:11434/v1',
                          models=models),
        provider_template(name='ollama_gpu_5070fe_tailscale',
                          baseUrl='http://100.84.90.51:11434/v1',
                          models=models),
        provider_template(name='ollama_gpu_5070fe_local',
                          baseUrl='http://192.168.111.175:11434/v1',
                          models=models),
        provider_template(name='ollama_mac',
                          baseUrl='http://host.docker.internal:11434/v1',
                          models=models),
        provider_template(name='ollama_docker',
                          baseUrl='http://ollama-agent:11434/v1',
                          models=models),
        provider_template(name='ollama_localhost',
                          baseUrl='http://localhost:11434/v1', models=models),
    )

    models_config = build_models_config(providers)

    write_models_config(models_config)

    print('generating models config :: OK')

    return models_config


if __name__ == "__main__":
    main()
