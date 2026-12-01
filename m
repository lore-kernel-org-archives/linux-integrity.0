Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089058;
	b=g/5RQ/hdVVyYcKNURAX73zX61q9CmvcXctReYxRsfCveSiPDdCFGZAWK1UcX4unhFjOG
	 8k4n7wJg8wtjARB99Ef0k1fg/SDkk1rYfyc8HjQQRXze5LnX0pU8vVZBh86RzvLlw8QHc
	 slclQeSBeGPxJPxSLxWt5AD+w+ikrrftL8z5xnR3eOu6g7XkRHuRBsRGiaXb4wigaXHPV
	 6yMMXdTClzHLLK02pLB++LM+2/ObKE+3FWUa6U7pRS32DaYceEMcCNa+w9nR/q3wM9EYH
	 Zlbi3kXu+Crp/DmggqQHTWxjqjWfZ5KwFlKU3IkEjRW/ej5Awslnbk1lppZjQgbkiTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089058;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=+Rt8L9lxG94C5sg/L/NzFpdCNHTh5BJEDNbXGaK/RVg=;
	b=f6T0ok4io3c+lHkav9g8gBuKzTSYKLlz6MJNjQlVAdFKw0zuWQp7Jbfgf1FJXYJzBwHt
	 lbMeelOehAWkKbeMn5ZO7wY0syIkCgpfDoAl07EbJa+VniGQ8i5yVBaAa4Exs4GWVqFeg
	 J/dWz9Z5IqgWQMea0jPGrflC7WtO6oeipfNrPercqs/zv7G++ohl5f1Nn90iGUhU629CD
	 d9p3NO+ZkjE0VadfeqTY+kznmu/18Sf8/YhyATrOYpGtinyqFROh0JMWflijSYtiy+5TW
	 HSO+xWtghaP62ofv1MuVt/6dS5nX1VysRk/gZ5xrmOaiohTMYbDV3ZcRjQtJEl9Zzyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=RumjzOhF;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED66606A31A
	for <linux-integrity@vger.kernel.org>; Tue,  1 Dec 2026 01:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=RumjzOhF
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+Rt8L9lxG94C5sg/L/NzFpdCNHTh5BJEDNbXGaK/RVg=;
	b=RumjzOhFEVTRlMFEUOk9HhNThvO/ZufJFoGLzZmqeC8PnjwEXxacw/vZMzuRuTqT8y7RiPEeI
	tQ7inbGijxUZ3qTSFLFlVsG3d40+Ckg6yrNh/v4sFRWffsm6p16cr+3joD0yaqRpU5fbrLNpjaW
	m7YLlXzB8rfL7VY00RhBrfY=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jdk5C4FTFz12LD9;
	Tue,  1 Dec 2026 09:36:47 +0800 (CST)
Received: from kwepemo100015.china.huawei.com (unknown [7.202.195.69])
	by mail.maildlp.com (Postfix) with ESMTPS id 751184057F;
	Tue,  1 Dec 2026 09:37:32 +0800 (CST)
Received: from huawei.com (10.67.174.33) by kwepemo100015.china.huawei.com
 (7.202.195.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:37:31 +0800
From: Gong Ruiqi <ruiqi.gong@huawei.com>
To: Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu
	<roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, Eric
 Snowberg <eric.snowberg@oracle.com>
CC: Michael Ellerman <mpe@ellerman.id.au>, Nayna Jain <nayna@linux.ibm.com>,
	<linux-integrity@vger.kernel.org>, Weng Jiaxuan <weng_jiaxuan@163.com>, Gong
 Ruiqi <ruiqi.gong@huawei.com>, Lu Jialin <lujialin4@huawei.com>
Subject: [PATCH] ima: Honor pcr=0 policy rules for buffer measurements
Date: Tue, 1 Dec 2026 09:54:48 +0800
Message-ID: <20261201015448.2340726-1-ruiqi.gong@huawei.com>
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
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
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
says pcr=0. File measurements take the other route:
process_measurement() pre-seeds pcr with the default and lets a
matching rule override it, so pcr=0 works there. The two paths disagree.

Use a dedicated sentinel, IMA_PCR_UNSET (-1), for "no PCR given". A
negative value is outside the range INVALID_PCR() accepts, so it cannot
be mistaken for a real index, and it is resolved before
ima_store_template(), which keeps it away from the u32 pcr_idx of
tpm_pcr_extend() and from the shifts by pcr in
ima_store_measurement(). Callers that used to pass 0 now pass the
sentinel. ima_check_blacklist() passes the PCR of the file's rule on
purpose and is left alone.

Fixes: e14555e3d0e9e ("ima: Make process_buffer_measurement() generic")
Signed-off-by: Weng Jiaxuan <weng_jiaxuan@163.com>
Signed-off-by: Gong Ruiqi <ruiqi.gong@huawei.com>
---
 security/integrity/ima/ima.h                 |  3 +++
 security/integrity/ima/ima_asymmetric_keys.c |  2 +-
 security/integrity/ima/ima_main.c            | 10 +++++-----
 security/integrity/ima/ima_queue_keys.c      |  2 +-
 4 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/security/integrity/ima/ima.h b/security/integrity/ima/ima.h
index b502854f28ee..5040b8ebf501 100644
--- a/security/integrity/ima/ima.h
+++ b/security/integrity/ima/ima.h
@@ -28,6 +28,9 @@ enum ima_show_type { IMA_SHOW_BINARY, IMA_SHOW_BINARY_NO_FIELD_LEN,
 		     IMA_SHOW_BINARY_OLD_STRING_FMT, IMA_SHOW_ASCII };
 enum tpm_pcrs { TPM_PCR0 = 0, TPM_PCR8 = 8, TPM_PCR10 = 10 };
 
+/* "no PCR given": never a valid index, see INVALID_PCR() in ima_policy.c */
+#define IMA_PCR_UNSET	(-1)
+
 /*
  * BINARY: current binary measurements list
  * BINARY_STAGED: staged binary measurements list
diff --git a/security/integrity/ima/ima_asymmetric_keys.c b/security/integrity/ima/ima_asymmetric_keys.c
index caacfe6860b1..223de01703a7 100644
--- a/security/integrity/ima/ima_asymmetric_keys.c
+++ b/security/integrity/ima/ima_asymmetric_keys.c
@@ -61,6 +61,6 @@ void ima_post_key_create_or_update(struct key *keyring, struct key *key,
 	 * to the given keyring.
 	 */
 	process_buffer_measurement(&nop_mnt_idmap, NULL, payload, payload_len,
-				   keyring->description, KEY_CHECK, 0,
+				   keyring->description, KEY_CHECK, IMA_PCR_UNSET,
 				   keyring->description, false, NULL, 0);
 }
diff --git a/security/integrity/ima/ima_main.c b/security/integrity/ima/ima_main.c
index fed80da3ee09..707f4073d1b5 100644
--- a/security/integrity/ima/ima_main.c
+++ b/security/integrity/ima/ima_main.c
@@ -1084,7 +1084,7 @@ static int ima_post_load_data(char *buf, loff_t size,
  * @size: size of buffer(in bytes).
  * @eventname: event name to be used for the buffer entry.
  * @func: IMA hook
- * @pcr: pcr to extend the measurement
+ * @pcr: pcr to extend the measurement, or IMA_PCR_UNSET for the default PCR
  * @func_data: func specific data, may be NULL
  * @buf_hash: measure buffer data hash
  * @digest: buffer digest will be written to
@@ -1149,7 +1149,7 @@ int process_buffer_measurement(const struct mnt_idmap *idmap,
 			return -ENOENT;
 	}
 
-	if (!pcr)
+	if (pcr == IMA_PCR_UNSET)
 		pcr = CONFIG_IMA_MEASURE_PCR_IDX;
 
 	iint.ima_hash = hash_hdr;
@@ -1221,7 +1221,7 @@ void ima_kexec_cmdline(int kernel_fd, const void *buf, int size)
 		return;
 
 	process_buffer_measurement(file_mnt_idmap(fd_file(f)), file_inode(fd_file(f)),
-				   buf, size, "kexec-cmdline", KEXEC_CMDLINE, 0,
+				   buf, size, "kexec-cmdline", KEXEC_CMDLINE, IMA_PCR_UNSET,
 				   NULL, false, NULL, 0);
 }
 
@@ -1253,7 +1253,7 @@ int ima_measure_critical_data(const char *event_label,
 		return -ENOPARAM;
 
 	return process_buffer_measurement(&nop_mnt_idmap, NULL, buf, buf_len,
-					  event_name, CRITICAL_DATA, 0,
+					  event_name, CRITICAL_DATA, IMA_PCR_UNSET,
 					  event_label, hash, digest,
 					  digest_len);
 }
@@ -1278,7 +1278,7 @@ int ima_measure_raw_policy(const char *buf, size_t buf_len)
 
 	return process_buffer_measurement(&nop_mnt_idmap, NULL, buf, buf_len,
 					  "ima_policy_written", POLICY_CHECK,
-					  0, NULL, false, NULL, 0);
+					  IMA_PCR_UNSET, NULL, false, NULL, 0);
 }
 
 #ifdef CONFIG_INTEGRITY_ASYMMETRIC_KEYS
diff --git a/security/integrity/ima/ima_queue_keys.c b/security/integrity/ima/ima_queue_keys.c
index 8adc8863ad5a..c3077bd0e247 100644
--- a/security/integrity/ima/ima_queue_keys.c
+++ b/security/integrity/ima/ima_queue_keys.c
@@ -163,7 +163,7 @@ void ima_process_queued_keys(void)
 						   entry->payload,
 						   entry->payload_len,
 						   entry->keyring_name,
-						   KEY_CHECK, 0,
+						   KEY_CHECK, IMA_PCR_UNSET,
 						   entry->keyring_name,
 						   false, NULL, 0);
 		list_del(&entry->list);
-- 
2.43.0

