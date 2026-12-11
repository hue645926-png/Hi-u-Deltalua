#!/usr/bin/env python3
"""Measured protected schema-4 .5013 codec. Never execute contained game code."""
from __future__ import annotations
import base64
import copy
import hashlib
import os
import plistlib
import uuid
from cryptography.exceptions import InvalidTag
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.ciphers.aead import AESGCM
from cryptography.hazmat.primitives.kdf.pbkdf2 import PBKDF2HMAC

# Observed in 5013 3.2.21 build 44, executable SHA-256 recorded in provenance.json.
FORMAT = {
    'header': b'5013PATCH\0', 'schema': 4, 'key_aad_version': 4,
    'iterations': 250000, 'key_bytes': 32, 'salt_bytes': 16, 'nonce_bytes': 12,
    'key_aad_template': '5013PATCH/v{version}/key/{packageID}',
}
# Local resource limits, not claims about limits imposed by the iOS application.
MAX_PACKAGE_BYTES = 64 * 1024 * 1024
MAX_ITERATIONS = 2000000


class PackageError(ValueError):
    pass


def require(condition, message):
    if not condition:
        raise PackageError(message)


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def canonical_uuid(value):
    require(isinstance(value, str), 'Package ID must be a UUID string')
    try:
        return str(uuid.UUID(value)).upper()
    except ValueError as error:
        raise PackageError('Invalid package UUID') from error


def key_aad(envelope):
    return FORMAT['key_aad_template'].format(version=envelope['keyAADVersion'],
        packageID=canonical_uuid(envelope['packageID'])).encode('utf-8')


def optional_component(value):
    if value is None:
        return '-'
    if isinstance(value, bytes):
        return base64.b64encode(value).decode('ascii')
    require(type(value) is int, 'Invalid optional AAD component')
    return str(value)


def payload_aad(envelope):
    """Array joined with '|', measured at exporter payloadAAD RVA 0x1C0D88."""
    require(envelope['schemaVersion'] == 4, 'Only measured schema 4 is supported')
    return '|'.join([
        '5013PATCH', str(envelope['schemaVersion']), 'payload',
        canonical_uuid(envelope['packageID']), '1' if envelope['isPasswordProtected'] else '0',
        optional_component(envelope.get('keyAADVersion')),
        optional_component(envelope.get('kdfSalt')),
        optional_component(envelope.get('kdfIterations')),
        optional_component(envelope.get('wrappedContentKey')),
        optional_component(envelope.get('publicContentKey')),
        optional_component(envelope.get('keyFingerprint')),
    ]).encode('utf-8')


def derive_key(password, salt, iterations):
    require(isinstance(password, str) and bool(password), 'Package password is required')
    require(isinstance(salt, bytes) and len(salt) == FORMAT['salt_bytes'], 'Invalid salt')
    require(type(iterations) is int and 1 <= iterations <= MAX_ITERATIONS, 'KDF iterations outside local resource limits')
    return PBKDF2HMAC(algorithm=hashes.SHA256(), length=FORMAT['key_bytes'],
                     salt=salt, iterations=iterations).derive(password.encode('utf-8'))


def parse_envelope(raw):
    require(isinstance(raw, bytes) and len(raw) <= MAX_PACKAGE_BYTES, 'Invalid package size')
    require(raw.startswith(FORMAT['header']), 'Invalid .5013 header')
    try:
        envelope = plistlib.loads(raw[len(FORMAT['header']):])
    except (ValueError, TypeError, OverflowError) as error:
        raise PackageError('Invalid envelope plist') from error
    require(isinstance(envelope, dict), 'Invalid envelope object')
    require(envelope.get('schemaVersion') == 4 and envelope.get('keyAADVersion') == 4,
            'Only measured schema 4/keyAADVersion 4 is supported')
    require(envelope.get('isPasswordProtected') is True, 'Only password-protected exports are implemented')
    canonical_uuid(envelope.get('packageID'))
    for name, width in [('wrappedContentKey',60), ('keyFingerprint',32)]:
        require(isinstance(envelope.get(name), bytes) and len(envelope[name]) == width,
                'Invalid envelope field: ' + name)
    require(isinstance(envelope.get('encryptedPayload'), bytes) and len(envelope['encryptedPayload']) >= 28,
            'Invalid encrypted payload')
    require(envelope.get('publicContentKey') is None, 'Unexpected public key in protected export')
    return envelope


def validate_payload(payload, package_id=None):
    require(isinstance(payload, dict) and isinstance(payload.get('project'), dict), 'Invalid payload project')
    project = payload['project']
    identity = canonical_uuid(project.get('id'))
    if package_id is not None:
        require(identity == canonical_uuid(package_id), 'Payload/envelope identity mismatch')
    rules = project.get('rules')
    digests = payload.get('replacementDigests')
    require(isinstance(rules, list) and bool(rules) and len(rules) <= 128 and isinstance(digests, dict),
            'Invalid replacement table')
    seen_ids, seen_paths = set(), set()
    for rule in rules:
        require(isinstance(rule, dict), 'Invalid rule')
        identity = canonical_uuid(rule.get('id'))
        require(identity not in seen_ids, 'Duplicate rule UUID')
        seen_ids.add(identity)
        bundle = rule.get('bundleID')
        path = rule.get('relativePath')
        require(isinstance(bundle, str) and bool(bundle) and isinstance(path, str), 'Invalid rule destination')
        components = path.split('/')
        require(components[0] == 'Documents' and len(components) > 1 and
                all(part and part not in ('.','..') for part in components) and '\\' not in path and
                not any(ord(char)<32 or ord(char)==127 for char in path), 'Unsafe destination path')
        destination = (bundle, path)
        require(destination not in seen_paths, 'Duplicate destination')
        seen_paths.add(destination)
        data = rule.get('replacementData')
        expected = digests.get(rule['id'])
        require(isinstance(data, bytes) and isinstance(expected, bytes) and len(expected) == 32 and
                hashlib.sha256(data).digest() == expected, 'Replacement SHA-256 mismatch')
    return payload


def decode(raw, password):
    envelope = parse_envelope(raw)
    kek = derive_key(password, envelope.get('kdfSalt'), envelope.get('kdfIterations'))
    wrapped = envelope['wrappedContentKey']
    try:
        key = AESGCM(kek).decrypt(wrapped[:12], wrapped[12:], key_aad(envelope))
    except InvalidTag as error:
        raise PackageError('Password or wrapped-key authentication failed') from error
    require(len(key) == 32 and hashlib.sha256(key).digest() == envelope['keyFingerprint'],
            'Content-key fingerprint mismatch')
    combined = envelope['encryptedPayload']
    try:
        plaintext = AESGCM(key).decrypt(combined[:12], combined[12:], payload_aad(envelope))
    except InvalidTag as error:
        raise PackageError('Payload GCM authentication failed; no plaintext accepted') from error
    try:
        payload = plistlib.loads(plaintext)
    except (ValueError, TypeError, OverflowError) as error:
        raise PackageError('Authenticated payload is not a plist') from error
    validate_payload(payload, envelope['packageID'])
    return payload, {
        'package_sha256':sha256(raw), 'plaintext_sha256':sha256(plaintext),
        'key_unwrap_authenticated':True, 'key_fingerprint_matches':True,
        'payload_gcm_authenticated':True, 'payload_aad_bytes':len(payload_aad(envelope)),
        'payload_aad_sha256':sha256(payload_aad(envelope)),
        'replacement_files':[{ 'filename':r['replacementFilename'], 'destination':r['relativePath'],
                               'bytes':len(r['replacementData']), 'sha256':sha256(r['replacementData'])}
                              for r in payload['project']['rules']],
    }


def encode(payload, password):
    validate_payload(payload)
    plaintext = plistlib.dumps(payload, fmt=plistlib.FMT_BINARY, sort_keys=False)
    require(len(plaintext) <= MAX_PACKAGE_BYTES-4096, 'Payload exceeds local size limit')
    key = os.urandom(FORMAT['key_bytes'])
    envelope = dict(schemaVersion=4, keyAADVersion=4,
                    packageID=canonical_uuid(payload['project']['id']), isPasswordProtected=True,
                    kdfSalt=os.urandom(FORMAT['salt_bytes']), kdfIterations=FORMAT['iterations'])
    kek = derive_key(password, envelope['kdfSalt'], envelope['kdfIterations'])
    wrap_nonce = os.urandom(FORMAT['nonce_bytes'])
    envelope['wrappedContentKey'] = wrap_nonce + AESGCM(kek).encrypt(wrap_nonce, key, key_aad(envelope))
    envelope['keyFingerprint'] = hashlib.sha256(key).digest()
    nonce = os.urandom(FORMAT['nonce_bytes'])
    envelope['encryptedPayload'] = nonce + AESGCM(key).encrypt(nonce, plaintext, payload_aad(envelope))
    result = FORMAT['header'] + plistlib.dumps(envelope, fmt=plistlib.FMT_BINARY, sort_keys=False)
    require(len(result) <= MAX_PACKAGE_BYTES, 'Export exceeds local size limit')
    return result
