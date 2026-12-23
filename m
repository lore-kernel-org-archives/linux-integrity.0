Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042833;
	b=v5KKer6wKPaLr8chLx4CXkP0xE3rgA7IrnJkusTKcOvwxlrubWbmNYiR8FPoHpzufor7
	 2qwlkhdLcqOCA+gISHi0d2nZzxKKf3CZR6NpIfbSZvSHeP2NaFVgdS1UTC0UePLBRfaxp
	 AeF3FiSwO5FQa5clHVj5td5FkxCDhcr2aE9E8JV7JDMXOvJEnXLBqRD/P6454YN5887x2
	 Rq9c7H8WEoqxXxEbFZ8RywyLBTqnufRadm0EnYkGCyTEfo7TgRolWjHxBwhGoPl4jizue
	 WFfSXdu/FuxXkNPSpRzft9KRf1FGdh3uEd8rPCfkZ41OuaGjfGF4SB11BA3IoX8JlFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042833;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j3We4KnldgFp+xuj2YwBUP+dRitU0J6oZWJTHf/QBa8=;
	b=1N/Ni017owix7OFgUZey3j6gbs3Lcprcn13/+eOjDBDm+3kAXgwf/rS5d3OrONHnT+aC
	 T/AyqwCmcpb8Q3UAn+AFeMHarQSJkzqyYZB9bexcO6BZMZuEvjez1g9VRDZcjihacwnXF
	 h17SMDUvNYmM2rKPpgqLwckLNhlE4KsAbx7MMa4LAHZszdJJiabZBnOkYSbcBU1zoSVpW
	 cvKuyhEiaM6/Ihm+8ueIuK77sNXnsfHXfsY0v+1yK4wQDuQUNtW8A8oRUPTLAUhla4rGv
	 L6iUrGp794r0QIONyUFlyGwkX0pzABLhEXMnW0Hyp2nkh8kP0ks7gWePCGJOdm1TDGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yaLkEt33;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22232606A686
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 16:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22232606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yaLkEt33
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798042827; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=j3We4KnldgFp+xuj2YwBUP+dRitU0J6oZWJTHf/QBa8=;
	b=yaLkEt33AisfDIbiyUJfDXLaXvjTHRqEmoSrTHIdd1tlMkd5SQ9uWAQGnRwszQbbyiNohcZcUuL4aMa1BzmId3ABTZLXCtAoGDQx6LpN5KrNQSTafeEScGRD0fZPbQfQUKaEyZ5WzujnaxMBZPTUHR9QGmQbKdn8ZSb+ufqFZfs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XIINyXQ_1798042817;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIINyXQ_1798042817 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 00:20:26 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: jarkko@kernel.org,
	peterhuewe@gmx.de
Cc: jgg@ziepe.ca,
	sudeep.holla@kernel.org,
	stuart.yoder@arm.com,
	linux-integrity@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v4 0/2] tpm: tpm_crb_ffa: Fix removal and unavailable transport
Date: Thu, 24 Dec 2026 00:20:13 +0800
Message-ID: <cover.1798039460.git.jiangtianfeng@linux.alibaba.com>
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

Patch 1/2 is unchanged in code and now carries Jarkko's Reviewed-by.
Patch 2/2 is reworked to keep the lifetime fix small and explicit.

Earlier versions mixed unrelated helper and probe rewrites with the
command/remove lifetime fix and did not explain the locking design
adequately. That was my mistake. This version uses one global instance
mutex and leaves the message helpers and probe structure unchanged.
The patch is now 14 insertions and 8 deletions instead of the previous
115-line change.

The global mutex covers init, start, probe and remove, including the
request/response buffers and busy retries. Remove waits for active
operations, clears the global pointer and FF-A drvdata, then frees the
instance. Later init/start calls return -ENOENT.

Jiangtian Feng (2):
  tpm: tpm_crb_ffa: Fail unavailable FF-A operations
  tpm: tpm_crb_ffa: Synchronize commands with device removal

---
Changes since v3:
- Limit patch 2/2 to the command/remove lifetime fix.
- Use one global instance mutex instead of rewriting helpers and probe.
- Remove the redundant per-instance msg_data_lock.
- Add Jarkko's Reviewed-by to the unchanged patch 1/2.
- Clarify the earlier scope and explanation mistake in the cover letter.

Validation:
- The original mainline command/remove race produced a direct KASAN
  use-after-free in the production message path.
- The same 268-line direct-production KUnit fixture passes all three
  cases with this version: direct-v1 remove/command, direct-v2 busy
  remove/command, and remove/reprobe (3/3 PASS, 0 FAIL, 0 SKIP).
- The KASAN/lockdep QEMU run completed normally with no kernel
  anomalies. An independent production ARM64 W=1 Image build also passed.
- The fixture uses synthetic FF-A transport timing only. Real TPM/SP
  hardware and physical device removal were not tested.
- A pre-existing probe-failure drvdata cleanup issue is outside this
  minimal fix and is not claimed to be resolved.

Qoder, an AI coding assistant, helped analyze the race and prepare the
smaller implementation and validation.

 drivers/char/tpm/tpm_crb_ffa.c | 22 ++++++++++++++--------
 drivers/char/tpm/tpm_crb_ffa.h |  6 ++++--
 2 files changed, 18 insertions(+), 10 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.47.3

