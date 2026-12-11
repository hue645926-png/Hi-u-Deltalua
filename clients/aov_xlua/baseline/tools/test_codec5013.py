import copy
import hashlib
import plistlib
import unittest
import uuid
from codec5013 import FORMAT, PackageError, decode, encode, parse_envelope, payload_aad


class CodecTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        project, rule = str(uuid.uuid4()).upper(), str(uuid.uuid4()).upper()
        data = b'test data\0\xff'
        cls.payload = {'project':{'id':project,'name':'Kiểm tra — fixture', 'rules':[
            {'id':rule,'bundleID':'test.fixture','relativePath':'Documents/Resources/data.bytes',
             'replacementFilename':'data.bytes','replacementData':data}]},
            'replacementDigests':{rule:hashlib.sha256(data).digest()}}
        cls.password = 'fixture-password-only'
        cls.raw = encode(cls.payload,cls.password)

    def envelope_changed(self, edit):
        envelope = parse_envelope(self.raw)
        edit(envelope)
        return FORMAT['header']+plistlib.dumps(envelope,fmt=plistlib.FMT_BINARY)

    def test_roundtrip_preserves_payload_bytes_and_unicode(self):
        value, report = decode(self.raw,self.password)
        self.assertEqual(value,self.payload)
        self.assertTrue(report['payload_gcm_authenticated'])

    def test_wrong_password_rejected(self):
        with self.assertRaises(PackageError): decode(self.raw,'wrong-fixture-password')

    def test_payload_tag_tamper_rejected(self):
        bad = self.envelope_changed(lambda e:e.update(encryptedPayload=e['encryptedPayload'][:-1]+bytes([e['encryptedPayload'][-1]^1])))
        with self.assertRaisesRegex(PackageError,'Payload GCM authentication'): decode(bad,self.password)

    def test_payload_ciphertext_tamper_rejected(self):
        bad = self.envelope_changed(lambda e:e.update(encryptedPayload=e['encryptedPayload'][:20]+bytes([e['encryptedPayload'][20]^1])+e['encryptedPayload'][21:]))
        with self.assertRaisesRegex(PackageError,'Payload GCM authentication'): decode(bad,self.password)

    def test_wrap_tag_tamper_rejected(self):
        bad = self.envelope_changed(lambda e:e.update(wrappedContentKey=e['wrappedContentKey'][:-1]+bytes([e['wrappedContentKey'][-1]^1])))
        with self.assertRaisesRegex(PackageError,'wrapped-key authentication'): decode(bad,self.password)

    def test_package_identity_tamper_rejected(self):
        bad = self.envelope_changed(lambda e:e.update(packageID=str(uuid.uuid4())))
        with self.assertRaisesRegex(PackageError,'wrapped-key authentication'): decode(bad,self.password)

    def test_fingerprint_tamper_rejected(self):
        bad = self.envelope_changed(lambda e:e.update(keyFingerprint=bytes(32)))
        with self.assertRaisesRegex(PackageError,'fingerprint mismatch'): decode(bad,self.password)

    def test_kdf_resource_limit_checked_before_derivation(self):
        bad = self.envelope_changed(lambda e:e.update(kdfIterations=10**12))
        with self.assertRaisesRegex(PackageError,'resource limits'): decode(bad,self.password)

    def test_new_export_uses_fresh_key_salt_and_nonces(self):
        new = encode(self.payload,self.password)
        self.assertNotEqual(new,self.raw)
        old_e, new_e = parse_envelope(self.raw),parse_envelope(new)
        for name in ('kdfSalt','wrappedContentKey','keyFingerprint','encryptedPayload'):
            self.assertNotEqual(old_e[name],new_e[name])
        self.assertEqual(decode(new,self.password)[0],self.payload)

    def test_bad_replacement_digest_rejected_before_export(self):
        payload = copy.deepcopy(self.payload)
        rule = payload['project']['rules'][0]
        payload['replacementDigests'][rule['id']] = bytes(32)
        with self.assertRaisesRegex(PackageError,'SHA-256 mismatch'): encode(payload,self.password)

    def test_unsafe_destination_rejected(self):
        payload = copy.deepcopy(self.payload)
        payload['project']['rules'][0]['relativePath'] = 'Documents/../outside'
        with self.assertRaisesRegex(PackageError,'Unsafe destination'): encode(payload,self.password)

    def test_duplicate_destination_rejected(self):
        payload = copy.deepcopy(self.payload)
        second = copy.deepcopy(payload['project']['rules'][0]);second['id']=str(uuid.uuid4()).upper()
        payload['replacementDigests'][second['id']] = payload['replacementDigests'][payload['project']['rules'][0]['id']]
        payload['project']['rules'].append(second)
        with self.assertRaisesRegex(PackageError,'Duplicate destination'): encode(payload,self.password)

    def test_schema_drift_rejected(self):
        bad = self.envelope_changed(lambda e:e.update(schemaVersion=5))
        with self.assertRaisesRegex(PackageError,'Only measured schema'): decode(bad,self.password)

    def test_aad_optional_absence_and_empty_data_differ(self):
        envelope = parse_envelope(self.raw)
        absent = payload_aad(envelope)
        envelope['publicContentKey'] = b''
        self.assertNotEqual(payload_aad(envelope),absent)
        self.assertIn(b'|-|',absent)


if __name__=='__main__':
    unittest.main()
