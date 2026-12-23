Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007350;
	b=jWz8Z2HX/ULiGqm6fwU5/klD+mkvaBRlU38yC15lXqIDtkjwfmDTvQXvgj1Ec5IZyHsO
	 LAFxUH3mB2e6WbCm2zVTMVSmqwnVMADIV+qAed3zZnBSTe7AmBiYbAEIgk8NgIPP1r+ro
	 6pwsHPNGOeIUpUxwEncwV8OJHJ2WLB+gdBsW0egwisV/eRYUKeCuTyMlm9/+wHJTPpAQz
	 3dAh0E8HQZqMAJ8vfcmeWn97mSpkKPCvqURP3o5NcMXxDBjnW9+fEvonMtOYiarlrU/1m
	 h4Czf0wOF8A3oggSI0oRFqPpA3EytLLJmkHb+sUofAp7SebrKSVgLCZGHLWo7Z5fhGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007350;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XA8kQDT5sJD7RlFIzB02K406bSzER9/HbevWyHwH5OE=;
	b=KDh9DigvWRWZmfrhwNF6im+VHbhHCzU0fx8AmityXqsOvYWNiv0gvJovjDMOCegDpCo9
	 rDQhgCwdJMDWxpL0ZvL3UOvOtnQu5/FeIrHtkJsjSSQI7M8l4Jzo5ztZAMJJLxvQxDTKY
	 /2H5Juy+lsyrjS61iIWWJBpWDHjUNnRA4erUJfVBb5Q78Ha6TPuAypKJARGzpwnwNo7Kq
	 xwKAQlt2uGZEUN5wOTHaKt6ZxonYK6ZSGa40tIVnb5EOPBOb3S+Jr+GGGuU0j99OMkn5A
	 kWU3gCMnZ04KK6rzd84SSChnllUmSBnlwrp6j0sqXfhhd5JRRrqkdRDb7BkUPTyCY/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=D0OX0zyz;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F87606A333
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 06:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F87606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=D0OX0zyz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798007346; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=XA8kQDT5sJD7RlFIzB02K406bSzER9/HbevWyHwH5OE=;
	b=D0OX0zyzZdR2Co6oiuHMVEfiHm2+HwA948AOv443Ab3tffw/N6hYXHhHHkBJFYvRbx2I2yU5kXmQV0g6e/CRTFZUqYB2VTdUiWGfeWgP6TfDoJe49tGmXbqHl6hpTmSCFu2COV/rd3ZPSuxQ7oKoALub5as4V8o6yB0P2GC7n7A=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XIE7mQb_1798007344;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIE7mQb_1798007344 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:29:05 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: jarkko@kernel.org,
	peterhuewe@gmx.de
Cc: jgg@ziepe.ca,
	sudeep.holla@kernel.org,
	stuart.yoder@arm.com,
	linux-integrity@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2 1/2] tpm: tpm_crb_ffa: Fail unavailable FF-A operations
Date: Wed, 23 Dec 2026 14:28:59 +0800
Message-ID: <20261223062900.736594-2-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223062900.736594-1-jiangtianfeng@linux.alibaba.com>
References: <20261223062900.736594-1-jiangtianfeng@linux.alibaba.com>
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
Changes since v1:
- Move the AI-assistance disclosure below this separator and keep the
  Fixes and Signed-off-by tags adjacent.
- No code changes.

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

