Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615238;
	b=te91M5j5GyCP7alY8EiSjy5/2YACTlw4IWtAii7zCV2usXy/I/90fgCrt9BDz5epLJvx
	 GRWnIR4CzhmDZcL3mz3CFLMNcpsCAbuR290Pp+ZGeh2+2EhAtpbrsxRuKH2y5B1DJnp21
	 fBxTyiwqqXIrW+dsom0QSSLd7ujcDAEJA9pH/tiZmkfndLWlZ8ksqOeo/9O8HS1mR9xkU
	 5g+8uje9AOdXzc3OnJurv0hSxz23IS+iZGw9eI1dyhJ14HPPEym00JpflQfd59XoM69NK
	 ahBXMe5oG77Num9ZgBDwFGj8r0irSNg1V2cT4M3WpZODGoGt8fqx7y0n43Y/+l/Dptw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615238;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=LqZVBze9ZyLka6DxQGpihI5DSojARGYZvcAwXtuWnrQ=;
	b=LJTtJItXadJz+CoKVhZfGL1CRW3GMrZX4RekDKQRmwi7jVLh2+lgHgcUHyamHrLxg45j
	 /xJyzCKKBL8zedOdfHxM4K820+w4jfnisfAPn1MY7NeKEgyUATmozHJWZTi9NE4zDDFid
	 sBtNvoWXVaT05N7jNE7y455WIc4MR76TVcnlywxs7PD66zPMPLSK47iJ5CsIaBDlhkd74
	 imvHh0frf/QoDfHm+Vq11iAen9EdWWwEpl2ouvwU1VHIrSjtxDKHytUg9aVc+nKEWhQ1D
	 ri1Tn0ZT3Mt1kUjcbhJsll7oyo8ouETO4Doz1cFDfNe9tPOSfcsKaRRFj/ioc4zglqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HGk48sCj;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37978606A31D;
	Mon,  7 Dec 2026 03:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37978606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HGk48sCj
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=LqZVBze9ZyLka6DxQGpihI5DSojARGYZvcAwXtuWnrQ=;
	b=HGk48sCjPjDVnoShzIFL62p0xjebT4dYJa1QnkUZGV4Sv8tQKLmJMcrxqAX/wTDJ43KqN7TUZ
	6cdaZAmUGN7KWCptBbN6esbXHIHwsQyyw+c3bu87SQqXAbZlT1wqIQBFXkI3EO+YhmBctKgxCY0
	JDJ+/3APU8TOBYPnkCl64Qo=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jjSgZ2BkDz1T4Hg;
	Mon,  7 Dec 2026 11:46:02 +0800 (CST)
Received: from kwepemo100015.china.huawei.com (unknown [7.202.195.69])
	by mail.maildlp.com (Postfix) with ESMTPS id E15AF4056D;
	Mon,  7 Dec 2026 11:47:08 +0800 (CST)
Received: from huawei.com (10.67.174.33) by kwepemo100015.china.huawei.com
 (7.202.195.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:47:08 +0800
From: Gong Ruiqi <ruiqi.gong@huawei.com>
To: Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu
	<roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, Eric
 Snowberg <eric.snowberg@oracle.com>
CC: Michael Ellerman <mpe@ellerman.id.au>, Nayna Jain <nayna@linux.ibm.com>,
	<linux-integrity@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Weng
 Jiaxuan <weng_jiaxuan@163.com>, Gong Ruiqi <ruiqi.gong@huawei.com>
Subject: [PATCH v2] ima: Honor pcr=0 policy rules for buffer measurements
Date: Mon, 7 Dec 2026 12:04:23 +0800
Message-ID: <20261207040424.2842841-1-ruiqi.gong@huawei.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo100015.china.huawei.com (7.202.195.69)

process_buffer_measurement() takes the target PCR as an int argument
and treats 0 as "no PCR given", replacing it with
CONFIG_IMA_MEASURE_PCR_IDX. PCR 0 is a legitimate index: it passes
INVALID_PCR() and ima_parse_rule() accepts a rule with pcr=0, setting
IMA_PCR on it. ima_match_policy() then writes that 0 back into the
caller's variable, and the fallback immediately overwrites it with the
default.

As a result every buffer measurement governed by a pcr=0 rule lands in
the default PCR instead: critical data, keys, kexec cmdline, raw policy
writes, and the auxiliary blacklisted-hash record when the file's rule
says pcr=0.

Have the callers pass CONFIG_IMA_MEASURE_PCR_IDX themselves and drop
the fallback, as process_measurement() already does. ima_match_policy()
only overrides the value when a matching rule carries pcr=, so the
callers' value stands as the default and no special value is needed.
ima_check_blacklist() passes the PCR of the file's rule and needs no
change.

Fixes: e14555e3d0e9e ("ima: Make process_buffer_measurement() generic")
Suggested-by: Roberto Sassu <roberto.sassu@huawei.com>
Signed-off-by: Weng Jiaxuan <weng_jiaxuan@163.com>
Signed-off-by: Gong Ruiqi <ruiqi.gong@huawei.com>
---
 security/integrity/ima/ima_asymmetric_keys.c |  2 +-
 security/integrity/ima/ima_main.c            | 11 ++++-------
 security/integrity/ima/ima_queue_keys.c      |  2 +-
 3 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/security/integrity/ima/ima_asymmetric_keys.c b/security/integrity/ima/ima_asymmetric_keys.c
index caacfe6860b1..e6ec56c6f79e 100644
--- a/security/integrity/ima/ima_asymmetric_keys.c
+++ b/security/integrity/ima/ima_asymmetric_keys.c
@@ -61,6 +61,6 @@ void ima_post_key_create_or_update(struct key *keyring, struct key *key,
 	 * to the given keyring.
 	 */
 	process_buffer_measurement(&nop_mnt_idmap, NULL, payload, payload_len,
-				   keyring->description, KEY_CHECK, 0,
+				   keyring->description, KEY_CHECK, CONFIG_IMA_MEASURE_PCR_IDX,
 				   keyring->description, false, NULL, 0);
 }
diff --git a/security/integrity/ima/ima_main.c b/security/integrity/ima/ima_main.c
index fed80da3ee09..eaa1c50f50a5 100644
--- a/security/integrity/ima/ima_main.c
+++ b/security/integrity/ima/ima_main.c
@@ -1149,9 +1149,6 @@ int process_buffer_measurement(const struct mnt_idmap *idmap,
 			return -ENOENT;
 	}
 
-	if (!pcr)
-		pcr = CONFIG_IMA_MEASURE_PCR_IDX;
-
 	iint.ima_hash = hash_hdr;
 	iint.ima_hash->algo = ima_hash_algo;
 	iint.ima_hash->length = hash_digest_size[ima_hash_algo];
@@ -1221,8 +1218,8 @@ void ima_kexec_cmdline(int kernel_fd, const void *buf, int size)
 		return;
 
 	process_buffer_measurement(file_mnt_idmap(fd_file(f)), file_inode(fd_file(f)),
-				   buf, size, "kexec-cmdline", KEXEC_CMDLINE, 0,
-				   NULL, false, NULL, 0);
+				   buf, size, "kexec-cmdline", KEXEC_CMDLINE,
+				   CONFIG_IMA_MEASURE_PCR_IDX, NULL, false, NULL, 0);
 }
 
 /**
@@ -1253,7 +1250,7 @@ int ima_measure_critical_data(const char *event_label,
 		return -ENOPARAM;
 
 	return process_buffer_measurement(&nop_mnt_idmap, NULL, buf, buf_len,
-					  event_name, CRITICAL_DATA, 0,
+					  event_name, CRITICAL_DATA, CONFIG_IMA_MEASURE_PCR_IDX,
 					  event_label, hash, digest,
 					  digest_len);
 }
@@ -1278,7 +1275,7 @@ int ima_measure_raw_policy(const char *buf, size_t buf_len)
 
 	return process_buffer_measurement(&nop_mnt_idmap, NULL, buf, buf_len,
 					  "ima_policy_written", POLICY_CHECK,
-					  0, NULL, false, NULL, 0);
+					  CONFIG_IMA_MEASURE_PCR_IDX, NULL, false, NULL, 0);
 }
 
 #ifdef CONFIG_INTEGRITY_ASYMMETRIC_KEYS
diff --git a/security/integrity/ima/ima_queue_keys.c b/security/integrity/ima/ima_queue_keys.c
index 8adc8863ad5a..5ca17fd6ed06 100644
--- a/security/integrity/ima/ima_queue_keys.c
+++ b/security/integrity/ima/ima_queue_keys.c
@@ -163,7 +163,7 @@ void ima_process_queued_keys(void)
 						   entry->payload,
 						   entry->payload_len,
 						   entry->keyring_name,
-						   KEY_CHECK, 0,
+						   KEY_CHECK, CONFIG_IMA_MEASURE_PCR_IDX,
 						   entry->keyring_name,
 						   false, NULL, 0);
 		list_del(&entry->list);
-- 
2.43.0

