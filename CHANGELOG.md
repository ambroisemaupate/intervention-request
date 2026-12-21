# Changelog

All notable changes to *Intervention Request* will be documented in this file.

## [7.0.10](https://github.com/ambroisemaupate/intervention-request/compare/v7.0.9...v7.0.10) - 2026-12-21

### Bug Fixes

- **(docker)** bump PHP to 8.5.14 and Composer to 2.11.4 ([#39](https://github.com/ambroisemaupate/intervention-request/issues/39)) - ([2779ca9](https://github.com/ambroisemaupate/intervention-request/commit/2779ca996bb95ef5b6c288a1fa4922d5adc3be15)) - Eliot

## [7.0.9](https://github.com/ambroisemaupate/intervention-request/compare/v7.0.8...v7.0.9) - 2026-12-06

### CI/CD

- test on PHP 8.6, build Docker image on it, record 8.6 image hashes ([#38](https://github.com/ambroisemaupate/intervention-request/issues/38)) - ([de92d9c](https://github.com/ambroisemaupate/intervention-request/commit/de92d9c73d73984e152e7abe8321afc5ce19afb7)) - Ambroise Maupate

## [7.0.8](https://github.com/ambroisemaupate/intervention-request/compare/v7.0.7...v7.0.8) - 2026-12-05

### CI/CD

- publish Docker images and GitHub release on tag - ([1ccc4be](https://github.com/ambroisemaupate/intervention-request/commit/1ccc4be56f55981db955e34a8f3da4829acec855)) - Ambroise Maupate

## [7.0.7](https://github.com/ambroisemaupate/intervention-request/compare/v7.0.6...v7.0.7) - 2026-12-05

### Bug Fixes

- **(listener)** reset quality and progressive per request - ([cf3e536](https://github.com/ambroisemaupate/intervention-request/commit/cf3e53666651ec689aba0054516f2f50f41914ba)) - Ambroise Maupate

## [7.0.6](https://github.com/ambroisemaupate/intervention-request/compare/v7.0.5...v7.0.6) - 2026-11-20

### Bug Fixes

- **(docker)** improve Dockerfile - ([7ff752d](https://github.com/ambroisemaupate/intervention-request/commit/7ff752d73e6c09c83d6e448b9937783aa6bfb816)) - Ambroise Maupate

## [7.0.5](https://github.com/ambroisemaupate/intervention-request/compare/v7.0.4...v7.0.5) - 2026-11-20

### Bug Fixes

- **(cache)** send Last-Modified as an HTTP date - ([74bc5e7](https://github.com/ambroisemaupate/intervention-request/commit/74bc5e7f83515d124c85720aee553743c00c7076)) - Ambroise Maupate
- **(cache)** drop redundant is_numeric check on mtime - ([d487432](https://github.com/ambroisemaupate/intervention-request/commit/d48743267acc470de743992394026a9d05b38389)) - Ambroise Maupate
- **(hotspot)** crop to hotspot area when no crop ratio is given ([#37](https://github.com/ambroisemaupate/intervention-request/issues/37)) - ([548da32](https://github.com/ambroisemaupate/intervention-request/commit/548da3286a24c58b5a27882f6c7b9ca9f68c3895)) - Ambroise Maupate
- **(stream)** honour If-Range and ignore invalid or non-GET Range requests - ([57d17dd](https://github.com/ambroisemaupate/intervention-request/commit/57d17ddd091a5da64d8fe259f621762e470b18b5)) - Ambroise Maupate
- Range support on no_process streams, PHP 8.5.13 ([#36](https://github.com/ambroisemaupate/intervention-request/issues/36)) - ([f9a33a3](https://github.com/ambroisemaupate/intervention-request/commit/f9a33a3e251026fdb8f9200cba7e41a5da5e363d)) - Ambroise Maupate

### CI/CD

- run tests in php-dev Docker image so image hashes match - ([55b3c40](https://github.com/ambroisemaupate/intervention-request/commit/55b3c4088c1c82306dcb5c61aa74af812c1b57fb)) - Ambroise Maupate
- drop vendor cache keyed on untracked composer.lock - ([5aeb30a](https://github.com/ambroisemaupate/intervention-request/commit/5aeb30a0d4bf38e902ba1653e9752abfc8f6bb15)) - Ambroise Maupate

### Documentation

- add AGENTS.md with agent guidance and CLAUDE.md pointer - ([11aebd7](https://github.com/ambroisemaupate/intervention-request/commit/11aebd7b660e0c86ebe92a8d7518c4fa2c8c8a2b)) - Ambroise Maupate
- document Listener tests in AGENTS.md - ([bc81824](https://github.com/ambroisemaupate/intervention-request/commit/bc81824dcf9cec8b7db2f6dec15756e8e57e411b)) - Ambroise Maupate

### Styling

- apply PHP CS Fixer 3.95 rules - ([3c96c7d](https://github.com/ambroisemaupate/intervention-request/commit/3c96c7d9746e3a2e91eedf356fb002aadb0dd59b)) - Ambroise Maupate

### Testing

- update rotate hashes for current Intervention Image and GD - ([fd766c8](https://github.com/ambroisemaupate/intervention-request/commit/fd766c8e46ed5dc7c24fd3529977e0740b321060)) - Ambroise Maupate
- expect PHP 8.5 libgd rotate hashes only on PHP >= 8.5 - ([196da7d](https://github.com/ambroisemaupate/intervention-request/commit/196da7d4e00e39606532c6201ff957bb76289f06)) - Ambroise Maupate

## [7.0.4](https://github.com/ambroisemaupate/intervention-request/compare/v7.0.3...v7.0.4) - 2026-10-22

### Bug Fixes

- **(infra, k8s)** fixed Dockerfile creating /app/public/images /app/public/assets sub-folders - ([1dd19c7](https://github.com/ambroisemaupate/intervention-request/commit/1dd19c735aa436e398b20fde1ce8f8d7ad04f348)) - Ambroise Maupate

## [7.0.3](https://github.com/ambroisemaupate/intervention-request/compare/v7.0.2...v7.0.3) - 2026-10-22

### Bug Fixes

- **(infra)** Update php 8.5.12 https://www.php.net/archive/2026.php - ([788dd83](https://github.com/ambroisemaupate/intervention-request/commit/788dd8394bdc919383ac66232d3d7ebf042364c7)) - Ambroise Maupate

## [7.0.2](https://github.com/ambroisemaupate/intervention-request/compare/v7.0.1...v7.0.2) - 2025-07-23

### Bug Fixes

- **(composer)** update symfony/filesystem version constraint to >=7.1 to use `Filesystem::readFile` - ([49a0d46](https://github.com/ambroisemaupate/intervention-request/commit/49a0d4604ea007d906cd3fb8f50e55e32cef0faf)) - Ambroise Maupate

## [7.0.1](https://github.com/ambroisemaupate/intervention-request/compare/v7.0.0...v7.0.1) - 2025-07-23

### Bug Fixes

- **(ImageEncoder)** update ImageEncoder to use resource for filesystem dump - ([7822a87](https://github.com/ambroisemaupate/intervention-request/commit/7822a874c6f6d3f6390ccbcf0c3d45cb4783e56f)) - Ambroise Maupate

## [7.0.0](https://github.com/ambroisemaupate/intervention-request/compare/v6.0.3...v7.0.0) - 2025-07-23

### ⚠ Breaking changes

- Please change your docker container volume configuration from `/var/www/html/web` to `/app/public`.

Added FrankenPHP build

### Bug Fixes

- Allow crop processor without width or height parameters - fix #34 - ([9db0997](https://github.com/ambroisemaupate/intervention-request/commit/9db09975318b0bcf988f2988bbeb6c96543d9a05)) - Ambroise Maupate

### Documentation

- Update README with test grid section and add new test.html for image processing tests - ([5c8056f](https://github.com/ambroisemaupate/intervention-request/commit/5c8056fbc6ef88956e317c48d67d1595b50c1b4c)) - Ambroise Maupate

### Features

- **(docker)** [**breaking**] Use PHP 8.4 and moved directories from /var/www/html to /app and ./web to ./public - ([2e1a71c](https://github.com/ambroisemaupate/intervention-request/commit/2e1a71c84a1ed5a04d1bae78649a7d450647935e)) - Ambroise Maupate
- **(docker)** Add intervention-frankenphp target and update .gitignore for public/images - ([c6d0bd2](https://github.com/ambroisemaupate/intervention-request/commit/c6d0bd2365c2845e91f06e71ea410aa9a9a4d828)) - Ambroise Maupate
- Added new hotspot parameter to define hotspot area in addition of its center - ([71153e0](https://github.com/ambroisemaupate/intervention-request/commit/71153e0308c9f71bccb22d426a3b9ff4f05fb428)) - Ambroise Maupate
- FrankenPHP worker mode and Caddyfiles for development and production - ([25d69a3](https://github.com/ambroisemaupate/intervention-request/commit/25d69a34e027ee41d0caa850e950052d0287efe6)) - Ambroise Maupate

### Refactor

- Refactor file handling in cache and image encoder to use Symfony Filesystem component - ([6972db3](https://github.com/ambroisemaupate/intervention-request/commit/6972db3dbe3ed5f1ad901df77b0f079638314823)) - Ambroise Maupate

## [6.0.3](https://github.com/ambroisemaupate/intervention-request/compare/v6.0.2...v6.0.3) - 2025-07-22

### Bug Fixes

- Allow crop processor without width or height parameters - fix #34 - ([39af691](https://github.com/ambroisemaupate/intervention-request/commit/39af69160e6dbb891a598398ec33472f01514c34)) - Ambroise Maupate
- update expected MD5 hashes in image crop tests - ([b8408b8](https://github.com/ambroisemaupate/intervention-request/commit/b8408b807b2ed98a7eb725172e03639e42ba19e8)) - Ambroise Maupate

## [6.0.2](https://github.com/ambroisemaupate/intervention-request/compare/v6.0.1...v6.0.2) - 2025-07-01

### Bug Fixes

- update version to 6.0.2 and bump PHP version to 8.3.22 - ([c655393](https://github.com/ambroisemaupate/intervention-request/commit/c65539348e3e0209078091828eba994fe1adb871)) - Ambroise Maupate

## [6.0.1](https://github.com/ambroisemaupate/intervention-request/compare/v6.0.0...v6.0.1) - 2025-07-01

### Bug Fixes

- remove unused flysystem dependencies - ([b0a8662](https://github.com/ambroisemaupate/intervention-request/commit/b0a8662a207a28202e9fe1c6a1cbbff2203871aa)) - Ambroise Maupate

## [6.0.0](https://github.com/ambroisemaupate/intervention-request/compare/v5.1.0...v6.0.0) - 2025-05-27

### Features

- Upgrade to Intervention Image 3.x ([#32](https://github.com/ambroisemaupate/intervention-request/issues/32)) - ([0d27f85](https://github.com/ambroisemaupate/intervention-request/commit/0d27f85c8b732ea204f58c99326276defcd1af36)) - Eliot

## [5.1.0](https://github.com/ambroisemaupate/intervention-request/compare/v5.0.1...v5.1.0) - 2025-04-07

### Bug Fixes

- Changed Rotate and Flip processor priority - ([74534cc](https://github.com/ambroisemaupate/intervention-request/commit/74534cc30d416440dbc46daf1fd330d291404261)) - Ambroise Maupate

### Features

- Add hotspot crop ([#28](https://github.com/ambroisemaupate/intervention-request/issues/28)) - ([f99b533](https://github.com/ambroisemaupate/intervention-request/commit/f99b533cf3885a10f4da90feadbc120e1ca73f0a)) - Eliot

## [5.0.1](https://github.com/ambroisemaupate/intervention-request/compare/v5.0.0...v5.0.1) - 2025-03-29

### Bug Fixes

- Revert to PHP 8.3 to avoid Deprecation messages. Stricter PHP configuration (no sessions, no uploads) - ([32ea982](https://github.com/ambroisemaupate/intervention-request/commit/32ea982c66069fe4e2a4a708ac7e74011aa2f96c)) - Ambroise Maupate

## [5.0.0](https://github.com/ambroisemaupate/intervention-request/compare/v4.1.1...v5.0.0) - 2025-02-27

### Bug Fixes

- Do not check if file is an image in FileCache.php - ([a627625](https://github.com/ambroisemaupate/intervention-request/commit/a627625fd2db2a019172c58bb337c0b6acfd62fd)) - Ambroise Maupate

### Features

- Rewrote Dockerfile for Docker Bake, PHP 8.2 minimum and refactoring - ([e68cf22](https://github.com/ambroisemaupate/intervention-request/commit/e68cf2298e967ddd848928e0b8da39706a0eafa1)) - Ambroise Maupate
- Added StreamNoProcessListener.php to avoid storing native files and image in cache folder - ([28a202a](https://github.com/ambroisemaupate/intervention-request/commit/28a202ab493d0cc367c8607482fbe99ac8b7fd39)) - Ambroise Maupate
- Do not execute PassThroughFileCache when request is marked as stream no-process - ([2be082f](https://github.com/ambroisemaupate/intervention-request/commit/2be082f1063c0b865f77ed47bea9dd3f277cde0a)) - Ambroise Maupate

### Refactor

- Use php-cs-fixer instead of phpcs - ([4fd8e4a](https://github.com/ambroisemaupate/intervention-request/commit/4fd8e4a3d51a71e5d6faa22c7e716ddb3fa41453)) - Ambroise Maupate

## [4.1.0](https://github.com/ambroisemaupate/intervention-request/compare/v4.0.5...v4.1.0) - 2024-09-08

### Features

- Rewrote Dockerfile to build FROM official PHP image instead of Roadiz (removed useless php extensions). Switched to PHP 8.3. - ([c86116c](https://github.com/ambroisemaupate/intervention-request/commit/c86116cd95b2f238810130f9bfafd31c0d816c58)) - Ambroise Maupate

## [4.0.4](https://github.com/ambroisemaupate/intervention-request/compare/v4.0.3...v4.0.4) - 2023-11-13

### Bug Fixes

- Use logger debug instead of info - ([a03f46a](https://github.com/ambroisemaupate/intervention-request/commit/a03f46a002aaf208e8b251382ffbe76f1b29de63)) - Ambroise Maupate

## [4.0.2](https://github.com/ambroisemaupate/intervention-request/compare/v4.0.1...v4.0.2) - 2023-04-26

### Bug Fixes

- Fixes #23 - allow Symfony 6 components - ([62a3c2c](https://github.com/ambroisemaupate/intervention-request/commit/62a3c2c4b44ec2e5851a033f54b72b5decdaedd3)) - Ambroise Maupate

## [4.0.1](https://github.com/ambroisemaupate/intervention-request/compare/v4.0.0...v4.0.1) - 2023-02-10

### Bug Fixes

- Updated README constructor examples - ([531f7db](https://github.com/ambroisemaupate/intervention-request/commit/531f7dbd76d31739a9d5ef0c842d1cc8b2fad9dc)) - Ambroise Maupate

## [4.0.0](https://github.com/ambroisemaupate/intervention-request/compare/v3.3.4...v4.0.0) - 2023-02-10

### ⚠ Breaking changes

- Requires php80 minimum

### Bug Fixes

- Return null if no filesystem is configured - ([4c2147d](https://github.com/ambroisemaupate/intervention-request/commit/4c2147d26a0fc20bead32bfb1a22ed9938f49375)) - Ambroise Maupate

### Features

- Added FileResolverInterface to make native file loading abstract - ([7a86ca0](https://github.com/ambroisemaupate/intervention-request/commit/7a86ca0e0b395b43db836f157449926b0f64458f)) - Ambroise Maupate
- Added Flysystem file resolver - ([1eef862](https://github.com/ambroisemaupate/intervention-request/commit/1eef862640c34aeceb1a1a242d340e53b3ed2aad)) - Ambroise Maupate
- Added Flysystem storage abstract and cache system - ([3e8e583](https://github.com/ambroisemaupate/intervention-request/commit/3e8e583074cce63aabdd667e22332a55ba1bc448)) - Ambroise Maupate
-  [**breaking**]Requires php80 minimum - ([8c74872](https://github.com/ambroisemaupate/intervention-request/commit/8c7487210af7765bd98c21c342d9b56aa2b937a1)) - Ambroise Maupate

## [3.3.4](https://github.com/ambroisemaupate/intervention-request/compare/v3.3.3...v3.3.4) - 2022-11-10

### Bug Fixes

- Wrong type casting on default quality - ([a2a00ec](https://github.com/ambroisemaupate/intervention-request/commit/a2a00ec0d5b5bacd4ec2186813bbf69f6a65fe41)) - Ambroise Maupate

## [3.3.3](https://github.com/ambroisemaupate/intervention-request/compare/v3.3.2...v3.3.3) - 2022-11-09

### Bug Fixes

- Initialize QualitySubscriber with default configured quality - ([a3f344c](https://github.com/ambroisemaupate/intervention-request/commit/a3f344c6635420b4494dfcde78a911391c7b2235)) - Ambroise Maupate

## [3.3.2](https://github.com/ambroisemaupate/intervention-request/compare/v3.3.1...v3.3.2) - 2022-11-09

### Features

- Added default script to build and push Docker image for AMD64 / ARM64 - ([02092db](https://github.com/ambroisemaupate/intervention-request/commit/02092dbc0adc607063b467cafe411a99403ce2ca)) - Ambroise Maupate

## [3.3.1](https://github.com/ambroisemaupate/intervention-request/compare/v3.3.0...v3.3.1) - 2022-09-07

### Bug Fixes

- Allow converting AVIF/HEIC back to webp or jpg - ([29f7843](https://github.com/ambroisemaupate/intervention-request/commit/29f7843b0d5b710d7269a7b774202b4701017416)) - Ambroise Maupate

## [3.3.0](https://github.com/ambroisemaupate/intervention-request/compare/v3.2.3...v3.3.0) - 2022-09-07

### Bug Fixes

- Visibility must be declared on all constants if your project supports PHP 7.1 or later - ([f97ad10](https://github.com/ambroisemaupate/intervention-request/commit/f97ad105dca1931646b071378377100fafd959bb)) - Ambroise Maupate

### Refactor

- Use type hinting and methods return types - ([212c8b5](https://github.com/ambroisemaupate/intervention-request/commit/212c8b56088d327898894d5f761e2d4301d7438c)) - Ambroise Maupate

## [3.2.3](https://github.com/ambroisemaupate/intervention-request/compare/v3.2.2...v3.2.3) - 2022-06-22

### Bug Fixes

- allow using align command with resized crop - ([54d344e](https://github.com/ambroisemaupate/intervention-request/commit/54d344eca2a3aaeef59f6b1f4d48b11a23c8ff48)) - Ambroise Maupate

## [0.0.1](https://github.com/ambroisemaupate/intervention-request/compare/2.1.0...v0.0.1) - 2015-05-25

<!-- generated by git-cliff -->
