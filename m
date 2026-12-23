Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007349;
	b=To0Fn49aI5RHlgdA3UWZYBofgrY3HmeKT8iNCjHtjkJuSPAupvgD5WDF9gYk28bvGUWU
	 1Bfm8JOCc77FPVjkG0eL4nPB98ggVw/JGWxrckLofk2fj4Z+5RxHV7C4hMAVqu6Dz4KLT
	 2i5QVzFJUrFhrxjpuOTNLpzBcv3zKiAvQsKcUDUZ5mIdagEV+Y1OJYMrdTBsgyR90XNjK
	 K1M/IpzgVqVTeJXdeOAaQZvDShgEI6NoEoJEdBXgSYKagbQJxqO21UBadsOjJlcKzIgXY
	 qTPsaEPiH6oOly/1CbPl73pfCGIZAbVw6//JqxRG53+S+BYmdjEf0M/xpSR3zYv0lNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007349;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aT0GSwmhGfV5zFrr8UynWT2ULp7ClG3C6nhJ59Hnuvs=;
	b=0ipcjhei4KnfDPJwQYBjlL1JRPzbhBekeZseyV3EMBmgXHk2TXJTOc6mBJX1jMOY4mZK
	 OSY1I+Y3n5+xylsnUn80yJsPXqkgtBd5i6MvCPEnSrQPu8foP8LqLppujwDfipgsO/i51
	 IEg/YKqMfMoz3u9YJZ1ZOZuaV8EqiI5BPwBFeJrxZehYULc525D/qS7d+iPSHzO24pBrw
	 ND4MrZrU4eA2J/lkquLAIvHGVmFJsl/Jsm9WfdtCR6p0oX6mzhdMeGg44MBeyRoC8BZKQ
	 05nq/46goJ/odUwr26KRlacxHVZSY8qmnAKODNRlPWK8jRzxU+HsBoqOzKeGvLYTo6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HvBwK51y;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99F3606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 06:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A99F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HvBwK51y
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798007344; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=aT0GSwmhGfV5zFrr8UynWT2ULp7ClG3C6nhJ59Hnuvs=;
	b=HvBwK51yEUF118tpIBghU8186HHe2tmeCWkXkmnPHxhLrrqXQwkvO2rq4rItjQTvg9gbTyv5L/N+qE6FNnWGWTgCRmKHzdd5s9o4kyDN6PBl9IE0qiWMlfRANAZtQpW4hEERSIhvWxydbFh9D1ZKzXDov3v6iX1y5Z8UkuFTYaY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XIE7mPz_1798007342;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIE7mPz_1798007342 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:29:04 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: jarkko@kernel.org,
	peterhuewe@gmx.de
Cc: jgg@ziepe.ca,
	sudeep.holla@kernel.org,
	stuart.yoder@arm.com,
	linux-integrity@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2 0/2] tpm: tpm_crb_ffa: Fix removal and unavailable transport
Date: Wed, 23 Dec 2026 14:28:58 +0800
Message-ID: <20261223062900.736594-1-jiangtianfeng@linux.alibaba.com>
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
Changes since v1:
- Move the AI-assistance disclosure below this separator and remove the
  blank line between tags in both patches.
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

