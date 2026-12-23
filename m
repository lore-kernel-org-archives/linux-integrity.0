Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012930;
	b=j5EJFR3yDOe/BJoxMh9nIz/mWrlaJzht9Ac1/lp0s+ESyNY5WjPRkbpJ0I8eTJLxdW8b
	 6S6FOT0Zl7C64mN200298vOHQnOwJftkJ91+iyJJngm3wmQ2GcwcVRU81YoQ8tY94JHPX
	 34AEWDeuHvc8NwVTwO79vlTurHwkzb26HjOpQKa//v8C08McqGN8VWwnSkRC7UJk6hLzt
	 ZlqUMcZQujpaHgkmp6bSR7N47Uhvla2Ifjp40MJ19vmiHFyQotoBdcAmBFaR7yBXYNQv7
	 tosUTmYPoxMBFn2xhMAS+n1Ma0lDKCZEWzokEmh6yVCtsDiZTjX0C9jTi3CMkkaTU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012930;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tB70x2WDnpUfUJv3RKnlPhluNEv6ldGSkHZVRJMHe5U=;
	b=RcAzJ2dn0PCHvTbL7Ypu4atFfQMlBiSiW/sHHWbwzHS0GT5ja+TzT4qsmYOkJXAGcCw4
	 iYVUmvLZ2dZpcXfeeI389vGOezVITUw3VZQY76eGmFBLlNdbki5u1+aEI4JQPXU+YTmXo
	 E0Hz1M07EMMUZgnadv0GVldVpmnqFRGqE28iOR0lAdRpN7PlekzCSZvPnX6jbZ2TDKlQN
	 5bwgESnQl8SZHQjO7ZBzzIsttITPJ8ru5tuzYikWgRZmQ/Qe2lkGjCxlxnKDSujBiBt6u
	 cAlNZQ2lFikb0ntkKIhiZXMnehLTtyIxzCR65tbzFkD4IjAY7nNaidIwAS6fBuzb9eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=J2E5KgXu;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BB7606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 08:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3BB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=J2E5KgXu
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798012924; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=tB70x2WDnpUfUJv3RKnlPhluNEv6ldGSkHZVRJMHe5U=;
	b=J2E5KgXuq4Tbx4+4v/VddYDAEJ5ijOIK2JYeYI37ZW5iqqjoZEqNggxklrnwHzrm0a0hA7bRo2ReCWc3sSSF3lvQPHYSqEMVsR2GoZ1KYIoWunQwQS1nvEQ8D8UfB2vo3keFEQgTaEo8PUStu/VIAfYU52F+/dkuJWf02r3p5F8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R271e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XIEc76I_1798012922;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc76I_1798012922 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 16:02:03 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: jarkko@kernel.org,
	peterhuewe@gmx.de
Cc: jgg@ziepe.ca,
	sudeep.holla@kernel.org,
	stuart.yoder@arm.com,
	linux-integrity@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v3 1/2] tpm: tpm_crb_ffa: Fail unavailable FF-A operations
Date: Wed, 23 Dec 2026 16:01:47 +0800
Message-ID: <20261223080148.1076766-2-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223080148.1076766-1-jiangtianfeng@linux.alibaba.com>
References: <20261223080148.1076766-1-jiangtianfeng@linux.alibaba.com>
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
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Changes since v2:
- Only patch 2/2's commit message was rewritten; this patch is unchanged.

Qoder, an AI coding assistant, helped identify the issue and validate
the configuration semantics. Real TPM hardware was not tested.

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

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.47.3

