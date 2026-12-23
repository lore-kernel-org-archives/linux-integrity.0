Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012928;
	b=Bj2kNaJU23YaI7e6j/yOF+G5iAJ03CflaLmguY73QkI1vRzkt5Iyw3qJoPGkbrXCLOa3
	 00vwCMZXdD2czAWqhGhK6QeN92mQvWPU1awJM+Uz8vL9ps+KQ42cj0fY2BVUctUJdCtxu
	 9DhAd17i0sGYobdM4a07LSz9R8PjDRhDUkDbaUmkY0CN7AOo3zJYPOgXnlFCl+tgkpLuX
	 NWo76Yer3Ncm90aGPLjZZmJ4xhnnJ64w0RW1yjecYdAOWl/GN33cK4Ue3+/CFAOyj8/sp
	 aAIsivthAYFt5UiskfHV748vGAnMhabBO5GWyriKO/i131rW6A3qKAyfKX9h0khHx5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012928;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QKmy9OM/wDjZ2s33aA6AnlHCnNUYo5/DN5vg7aRp+x4=;
	b=dcYln8L3HWcX5p30w4p/Z6951Ey9vf9N3kGs2cStMNgAxKzfpk/nXs9dPqevOC/+zBVw
	 h1adTVU7ni7VpUAc3mdT6H9/uEBEpYAamcP9AfR47Yl54NUs+lK8TMZHZEDyIksdwR016
	 IbNZA8VRAi198eqz8LhcIS+pmapyscv3Dnv3A0oNd8jxjeUuIMci6SgK11vHHgqSywodL
	 bMnRjLlK8Awb0d2KNYR7mFyeTt1FQaiRH7p9wAQa9qSRIlPMWQX5JoOSNFsathbYz7yOT
	 kvC5YfB2TVnkaxj0qOVqw+UQ91UhLbQml25HQcuFrBwr7bohZS76b84pztlgHbP35NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=v76C8eRK;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E514606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 08:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E514606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=v76C8eRK
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798012922; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=QKmy9OM/wDjZ2s33aA6AnlHCnNUYo5/DN5vg7aRp+x4=;
	b=v76C8eRKYFCFhi3anjYlBzpUV5SX9jAy5eewziBVF81AtKmRKg4Q6pw8iO10oqQCzM4vk5PElLdsY+zeynQqTFQjX9p60hWY2dcS/mIzZYDhsBk3CpKH6ZNtBjE/xjdSvSDE2xv0clo777lcx15RdSNB3JwlbosLOkx4RrxLug8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XIEc71T_1798012910;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc71T_1798012910 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 16:02:02 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: jarkko@kernel.org,
	peterhuewe@gmx.de
Cc: jgg@ziepe.ca,
	sudeep.holla@kernel.org,
	stuart.yoder@arm.com,
	linux-integrity@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v3 0/2] tpm: tpm_crb_ffa: Fix removal and unavailable transport
Date: Wed, 23 Dec 2026 16:01:46 +0800
Message-ID: <20261223080148.1076766-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

Two correctness fixes for TPM CRB over FF-A.

The first patch prevents built-in CRB from treating an unavailable
modular FF-A transport as operational. The second serializes commands,
busy retries, probe and remove so remove cannot free an active instance.

Validation on the base and patched trees:
- The unpatched direct-v1 lifecycle test reproduces a KASAN
  slab-use-after-free after remove completes during a command.
- The patched direct-v1, direct-v2 busy and reprobe tests pass 3/3
  under KASAN and lockdep with no kernel anomalies.
- An ARM64 W=1 Image builds successfully with built-in FF-A/TPM support.
- The reverse configuration with built-in CRB and modular FF-A also
  builds its Image and all affected modules.

Jiangtian Feng (2):
  tpm: tpm_crb_ffa: Fail unavailable FF-A operations
  tpm: tpm_crb_ffa: Synchronize commands with device removal

---
Changes since v2:
- Rewrite patch 2/2's commit message with the concrete lock, buffer and
  lifetime ordering.
- No code changes.

Qoder, an AI coding assistant, helped inspect the code, adapt the fixes
and validate them with synthetic direct-message transport. Real TPM or
FF-A secure-partition hardware was not tested.

 drivers/char/tpm/tpm_crb_ffa.c | 115 +++++++++++++++------------------
 drivers/char/tpm/tpm_crb_ffa.h |   6 +-
 2 files changed, 56 insertions(+), 65 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.47.3

