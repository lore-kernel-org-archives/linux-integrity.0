Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996075;
	b=mAVvlkV7+kZtYCBcaO+D+v6HcQX/me3CAkmxk2SVbPqJMS03HeBQyFZvxSQ77gX8evbR
	 iswPQvL3JfAcIjztB46kv5sGI5Xi3dVSFK99n5Ugaj77ATvf2LcsRPLoTJzV5u+gs2ks8
	 Fg2CLCQ0EBlvGLwTtFleSdKqaJpowWZPsS33oyUZEV9LaMMEbk5icmDrV2X2R9rFetiEp
	 SEea1fx+eRhOdEZJM6igjgkSLl3kP79GIyHMa88fmBybMRZsZkS8UJlzROa5XZOeRY5G4
	 rJuYfOB+TunE1DOj42ZoES5z3ayhv3HVMtqJ6sNRBueUtj8o3DnvzQEWFKiQhaQVuSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996075;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cBtp/Sn7mZIxiT9NaZG/A9HjXye5LymiQ2xAS4zBOGA=;
	b=kcVozE0/Q3yHtMB/5DQeU1fU4uNUh47s6xqytlAdJ0mFy20URHJ3inpz89RT9sdL1T3f
	 KghcDIWDR8w53IbuaYsp1P062SKjDgF5EqRQ2s1f1kcHP70VCfXL09jdrKxJGM2FByNxz
	 2FW3EbG766+befum2GzOL845+fRbsQy9F0JJV7GFfgNRoiZYc5Ah9/XqxIGMkKp/z2MZ9
	 /5tVfgZfweEJ41FNSaSqvcXBuWKdh+LCSSdPNsJ/0ajT6sAfxwNFV4OpzBnc3JnZ7yPSJ
	 1aVAO7rop/XUJNlAtLqXYRNM5TeMRoSAsYa/uebPjPWtKUWfU6ZEff9Ew9XEbicLjcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="Yn2/SmDf";
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B245606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 03:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B245606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Yn2/SmDf
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797996071; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=cBtp/Sn7mZIxiT9NaZG/A9HjXye5LymiQ2xAS4zBOGA=;
	b=Yn2/SmDfailiFYw9xkILzJ/PuuUDLrp88jcXkb7GS/0SeVgk5K2RC6FLDVm6X2PqbcZ7U1ytWt2xDGHYQrmemGZaBiy2AwHOcXvSLbqCJt2J4di9vBQmCtU5y6ArCF9lzD5mVdOc1xo/PxIpv8rDP/2NtmknFVly56mybZOvcL8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R711e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XICTQIt_1797996068;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XICTQIt_1797996068 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 11:21:11 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: jarkko@kernel.org,
	peterhuewe@gmx.de
Cc: jgg@ziepe.ca,
	sudeep.holla@kernel.org,
	stuart.yoder@arm.com,
	linux-integrity@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH 1/2] tpm: tpm_crb_ffa: Fail unavailable FF-A operations
Date: Wed, 23 Dec 2026 11:20:56 +0800
Message-ID: <20261223032057.129860-2-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223032057.129860-1-jiangtianfeng@linux.alibaba.com>
References: <20261223032057.129860-1-jiangtianfeng@linux.alibaba.com>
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

When TCG_CRB is built in and TCG_ARM_CRB_FFA is a module,
IS_REACHABLE() is false for the built-in CRB driver. The inline
init and start stubs return zero, so probe treats an unavailable
transport as ready and later commands silently skip FF-A.

Return -EOPNOTSUPP instead. crb_acpi_add() only translates -ENOENT
into a probe retry, so the misconfiguration now fails explicitly.
Other TPM start methods do not call these helpers and are unaffected.

Fixes: eb93f0734ef1 ("tpm_crb: ffa_tpm: Implement driver compliant to CRB over FF-A")
Qoder, an AI coding assistant, helped identify the issue and validate
the configuration semantics. Real TPM hardware was not tested.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/char/tpm/tpm_crb_ffa.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/char/tpm/tpm_crb_ffa.h b/drivers/char/tpm/tpm_crb_ffa.h
index d7e1344ea003..7c5947f2e64c 100644
--- a/drivers/char/tpm/tpm_crb_ffa.h
+++ b/drivers/char/tpm/tpm_crb_ffa.h
@@ -9,12 +9,14 @@
 #ifndef _TPM_CRB_FFA_H
 #define _TPM_CRB_FFA_H
 
+#include <linux/errno.h>
+
 #if IS_REACHABLE(CONFIG_TCG_ARM_CRB_FFA)
 int tpm_crb_ffa_init(void);
 int tpm_crb_ffa_start(int request_type, int locality);
 #else
-static inline int tpm_crb_ffa_init(void) { return 0; }
-static inline int tpm_crb_ffa_start(int request_type, int locality) { return 0; }
+static inline int tpm_crb_ffa_init(void) { return -EOPNOTSUPP; }
+static inline int tpm_crb_ffa_start(int request_type, int locality) { return -EOPNOTSUPP; }
 #endif
 
 #define CRB_FFA_START_TYPE_COMMAND 0
-- 
2.47.3

