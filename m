Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042834;
	b=jvqYd4vex/iNL5/XOhAECf1TTE2dsWJvm0xyBxuGtyolkNUtmTFL+lBdJBVEf6COdqos
	 zBxhMgK7mxyzEtEczIBkYE3Q7gyT+rcdEGSIFJNRmtUOBmD60GAg6SGqCP68Lbs6ox5R2
	 /ucE4UmzqMRQd/3zls5b3WsV7a6zzh4K3bpbvVLjQ9JgXkD10cHdq60jKFGigPXZ2YZIh
	 um4MQMA2cEbbxvTibhGfb1THzpiO15PAdTQnofakep3976s0o0WmRUZaOL535vot6hOXk
	 /kabN1yw/ScKzYkkF0oeptocnZTmeZrjBOUT6fZ7oA5O9KDKsI7Z4oeV7IutIcCVIkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042834;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sbUUNNVJzzPkOjTK+ZWvIhXWvTw7UlqmWM1HGnyB3Ss=;
	b=3QMbMCf+s2DdPVzhHQRhf72uOGsU+1C+ukcoGGW5XDXU6JknOyWF0YAvQ3Mf1Q91SjOR
	 m34ieLwb6FbBXOU9arYSF9Afy6ofNW9SrfEJ4P8wA/SSVoq8BVI/YLob/C0vhmcc3oWHj
	 ZyDK76vyKz8fmuLRFDXIxtJiKE3fmMgaHEBqtRMpYcMMgUXnDBieJNAQ+2Fk+7ud25kro
	 rpfxxujl4433KrEpL7TvtZDovma4cfQbH406AXPb59i7Lb31e7qxSnbnGg4ceNNRArbIM
	 /GM0M8SN1otsmAx3/5S0vRFKGYVSFs1/7KFbwELMUJ1IrTXB7AguMDzTlQ0+GlnQHAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=c33jQR6M;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDE5606A33B
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 16:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDE5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=c33jQR6M
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798042829; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=sbUUNNVJzzPkOjTK+ZWvIhXWvTw7UlqmWM1HGnyB3Ss=;
	b=c33jQR6MdUyAw8Bs0EOjluP7h1gydJJfym+pXb7inKxBMg5Yz7mz/ekbHxmoM4HV7SyZtgj6TdfDNHQ00sqGMfBzu2To2t8lt44ywC/LsC1MRFnE56obNxgQW3G6/7Zdo5LfWiZi/rvK7yuT3/OU82SOgjfyLiYhJvDwcUYkYKg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XIINyad_1798042827;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIINyad_1798042827 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 00:20:28 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: jarkko@kernel.org,
	peterhuewe@gmx.de
Cc: jgg@ziepe.ca,
	sudeep.holla@kernel.org,
	stuart.yoder@arm.com,
	linux-integrity@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v4 1/2] tpm: tpm_crb_ffa: Fail unavailable FF-A operations
Date: Thu, 24 Dec 2026 00:20:14 +0800
Message-ID: <2f728990f836e1f9478f20fbbda36ccbaa5ad226.1798039460.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798039460.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798039460.git.jiangtianfeng@linux.alibaba.com>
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
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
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

