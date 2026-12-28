import 'dart:io';

import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

void main() {
  group('Deployment guide', () {
    group('HTTP adapter configuration', () {
      test('documents a valid production fallback included in the image', () {
        const templateRoot = 'lib/assets/templates/serverpod_templates';
        final guide = File(
          '$templateRoot/github/workflows/deployment-docker.md',
        ).readAsStringSync();
        final dockerfile = File(
          '$templateRoot/projectname_server/Dockerfile.prod',
        ).readAsStringSync();
        final section = guide.split('## Configuring the HTTP adapter').last;
        final example = RegExp(r'```yaml\n([\s\S]*?)\n```').firstMatch(section);

        expect(example, isNotNull);
        expect(loadYaml(example!.group(1)!)['httpAdapter'], 'io');
        expect(section, contains('config/production.yaml'));
        expect(
          dockerfile,
          contains(
            'COPY --from=build /app/projectname_server/config/ config/',
          ),
        );
      });
    });
  });
}
