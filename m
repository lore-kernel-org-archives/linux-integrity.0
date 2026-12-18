Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564534;
	b=1uBSzNpV7MaloGgMB+Ct7hse2MN4xLtcPhoRtuYiKEADmnH7Qc1llqAmaTnvZbFWjLbx
	 gay4kRsKjuNcr1u7xHRDIdBy3aBMtsh79wydex4SyRQiUsLOPDI5oknmy8XcxGK/NLcan
	 jNdaVXWsJI4cc/zzxMkPR0v39OeDvuJPGR/JMLTAn8eSx6Y70MyIFpjfIpdKPFQIp3YVj
	 ExBvADjrOrSpykN7V9v+mwYapAKtv7cm3iB9OweSxMzeiY0X6HTK9e0imYy7KFFrGMTT5
	 ZBJ+y8W7pF11BcmIo9bs/1KnNz/lqwAqfJf8Q2IigtQaVdWWtu+03KC0qdLDJhVF+5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564534;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+jHYOf0AKKD6CME7N/6qzt6KJKNEkp1jy4slGPzymc=;
	b=UOjYhbJ40FgGHZGCAHxf+0+oOZlbhTkb7RlVsOmxg5bwYYZCzl572XSWeO4m30sQiR9w
	 MUtcYHggaXwm39gJz+uxetqDQLNvcnUocixEVpluQ1UXL06h0k3lvPuIUzF8yQQoZaTuJ
	 UJZPVTghL2OWbKRQwfQs1ORJZAUGP1B0XKc0a1nPv2yL0p1ayeIqODaDvb9QIVIweOJME
	 QwWRT63X6vX4u2oUKmLn63M76Vf75sWC1SR2nzU5DPELABHgzKtvJ+JikFRo1lGbimQBy
	 AhWynBEzBFT4WPPT2LHhzg80gytrUWm5z5gdoh6gbyaxDhDWChHaLKU+oFbFhPGQgZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=iu7kox+h;
	arc=none smtp.remote-ip=115.124.28.124
Received: from out28-124.mail.aliyun.com (out28-124.mail.aliyun.com [115.124.28.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634EF606A69C;
	Fri, 18 Dec 2026 03:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 634EF606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=iu7kox+h
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797564530; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=v+jHYOf0AKKD6CME7N/6qzt6KJKNEkp1jy4slGPzymc=;
	b=iu7kox+hsLUnVnZjtv95XtetvEf2T4JDwWOXKcf0ki1aVsREcuoSdQW8ca/xxaxD0YhNncOWiwOkWYsYHvtfU7QD4BU1kA4eThaDDNLW1SQqBKVdrXriWDjgvpj5UiquxWoO7hLJNSJgbR47RNFjhLbdILs8TcV0JEJ01XBY3HU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07709829|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0529417-0.0036632-0.943395;FP=5752283296436926072|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kQijzoX_1797564528;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQijzoX_1797564528 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 11:28:49 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Ard Biesheuvel <ardb@kernel.org>,
	Matthew Garrett <matthewgarrett@google.com>,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] tpm: efi: reject a final events table with an oversized preboot log
Date: Fri, 18 Dec 2026 11:28:48 +0800
Message-ID: <20261218032848.791385-1-guozh23@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

The preboot portion recorded in the main event log is subtracted from
the size of the final events table taken from the firmware:

/*
 * The 'final events log' size excludes the 'final events preboot log'
 * at its beginning.
 */
final_events_log_size -= log_tbl->final_events_preboot_size;

Both sizes come from EFI configuration tables and are not validated
against each other. A final events table claiming a preboot portion
larger than the table itself makes final_events_log_size go negative.
The size passed to the following devm_krealloc() is computed in
unsigned arithmetic and wraps, and the memcpy() that appends the final
events log uses the negative value as its length, running far past the
buffer.

This is not pure hardening. The subtraction is a regression from
166a2809d65b: before that commit the preboot size was never subtracted,
so a malformed table was harmless. The same underflow is not
hypothetical either: commit 48cff270b037 ("tpm: efi: Use local variable
for calculating final log size") fixed it for the repeated-load case,
with an __memcpy() oops in the commit message, and went to stable with
the same Fixes tag. That change moved the size to a local variable but
kept the subtraction, so a single call with a self-contradictory table
still underflows. Firmware tables in this function have needed fixes
repeatedly (05c8c1ff81ed, b4f1874c6216, 80a6c216b16d), and nothing in
the TCG spec constrains the two sizes against each other.

The boot path has no way to fix up such a table, so fail the final
events log instead of appending from it. Warn before dropping it, so
a malformed firmware table leaves a trace instead of a silently
missing final events log.

Fixes: 166a2809d65b ("tpm: Don't duplicate events from the final event log in the TCG2 log")
Cc: stable@vger.kernel.org
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---

v3: Explain why this is a bug fix and not pure hardening, as asked by
    Jarkko Sakkinen. No code changes.
v2: Add a pr_warn() before dropping the final events log, as suggested
    by Ard Biesheuvel, so a malformed firmware table leaves a trace.

Sorry for the delay on this one: Jarkko's reply ended up in a mail
folder I do not watch, and I only found it when I went back over the
thread.

 drivers/char/tpm/eventlog/efi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/char/tpm/eventlog/efi.c b/drivers/char/tpm/eventlog/efi.c
index 4e9d7c2bf32ee..76860f9a25de4 100644
--- a/drivers/char/tpm/eventlog/efi.c
+++ b/drivers/char/tpm/eventlog/efi.c
@@ -82,6 +82,13 @@ int tpm_read_log_efi(struct tpm_chip *chip)
 		goto out;
 	}
 
+	if (log_tbl->final_events_preboot_size > final_events_log_size) {
+		pr_warn("UEFI TPM final events table has an oversized preboot log: %u > %d\n",
+			log_tbl->final_events_preboot_size,
+			final_events_log_size);
+		goto out;
+	}
+
 	/*
 	 * The 'final events log' size excludes the 'final events preboot log'
 	 * at its beginning.
-- 
2.50.1

