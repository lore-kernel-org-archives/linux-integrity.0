Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018243;
	b=CZd0W+oJwl0N4g7HP2UzIru07ty1MzP4NL/prj+7BzjQiQfBKqb4pnyV0x7WfZIdVYWF
	 /ypvqwjQZNThtiRixp0hwEWN75M3Y0piOCwsCamKFga1QvYVk4BMYNHKLsiVSuBVjs9tT
	 j5Gz/dpptpRb3t1OfSCiEu5MR4jpR1vns9n0p+VscRfvtMgOc7dRgV5DYk7yI3DsUy1Cw
	 fZysjjRUoh9qxVRNiks2yWtoOagZ4fFx5EcljV4c1C9e+Rg28XR90AbX9OIXwPEar/MAB
	 wBguxLdYEd49xibP7jGCVnJ+DCfgHjnWk0VGanaDtFoMkbe2vuPpChTn3YFY65NQCXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=JF6TYeu9gEb0c6Ak/kLHPZ9upaZFua80dOxTNrvFvDs=;
	b=ad12hxowsjrqjbBU7ZEHu5oUOXnfgPcAG/Sf5ITb7SP0MP4f6lI2XzXjlJexRqd7v0fZ
	 7H6wVynimbsJTuIHuiZE4Z8Oa3hNqkwDYJPp89UGK9Plzp3bwg8XhqDsyeLmeF2hGF/+W
	 uT5CF7Og9zGS5bSUbzVVn0I9WwKsgCQW/6VDIE4dYkZJsII9LDaNB0E8/5me+r0Oeocxq
	 lsNidaMDFfQo7YetY3TFqV+DpH07fV79P0F4n89HNxSPEnTZqXI16X6QhgxsXV0nNDiaM
	 jSwf9hpAdawdl7/4H39vM9OYofwrhjHIbXLszS2dAVFxEOoXlzpzlU7E12IwTYY3J4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KEpTJ4wQ;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919CB606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 09:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 919CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KEpTJ4wQ
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-586686806a8so1907148b6e.3
        for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 01:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798018241; x=1798623041; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JF6TYeu9gEb0c6Ak/kLHPZ9upaZFua80dOxTNrvFvDs=;
        b=KEpTJ4wQ2x7aozs9wJ+B4vivQZEniQ+jQ9NNt5a8WzEMusAF0U0mfxvzxoFGYGtnD1
         J2SiW5ZlpLTOadrT7w7TUH8a9zCjdsI1NqW8ej7Ar5Jghhy7E22OUN9Xyplp9X0BUpHa
         RU8WuU/GQqBknhFSlIyMPTb/OaOvHu7OXdTLQyaFbghjV0xwEwjYjLxVR/jOVsZlp6zg
         BeKdDqicewyq4MJLwoApljdo0UHkCpUREsl4E1znSIVwE9cLdD2kl01Vj/EWQ3bX584c
         zs+3BBmTrnA4EyfBm4JDfVAn46G528qqotFzK7zDt+/C9ytkol63pLF0ifsA8Ko1EpW8
         yn+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018241; x=1798623041;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JF6TYeu9gEb0c6Ak/kLHPZ9upaZFua80dOxTNrvFvDs=;
        b=VwasuxSjdgtzueQ0dcXp2SaZ+876gfFhZH4yTCdAZ6wEKaO38q6prAVBq/C1Ku5xhr
         Gbr2RDJgREa30kIR2j140HUDkJAAaqkAvEscbduBZI/XGqRAD58TmPE6oUOSefYKuulA
         CaewKOaXSSh4LZLQrDyxN0PFTw5JnrbZ9pCV++rpkkGAGfv6MB/c9V2y1YjYceSsDawy
         FX+GJsaN/e+R1LUxF+QJ6xZU6z+yCMxfPOy/WeTHfkb7dTQN52DJhNlcLCjsuAa0qed8
         6P9IkjWAqzYb6EVjajKLDHeH9tqkPJIwQbE7CMqz33XT60AiFQxZSF7npGWc6ZFOenYM
         /c8A==
X-Gm-Message-State: AB4q+uFoOYx0JI9vGpUlC9ZeTN2RU3y8s29fvFbhTujoPYsAcI/cq9Hx
	LlL6+eWF94oDOMap2/X+zstfAS+2HHbEaGG6yBOEpgjSM4wTB5eTSnpDdgTzq/I7ddUsfrDPwRz
	7QLn5pbpzZ6Kt+7f3q5LSUKI7Ko6U0R3+5QgVli9JO3ZVOjvIJN7w7JNdGplIhP4yl+5NCIlVm0
	HLQDb8kMXMiV5rPc1y9VYL7S+UPF3ttcLdlUYN0XkTlkAAhwabsOfe+wAiSRjEsyZDlDGF5paLq
	SIxzw2s
X-Received: from iobjo12.prod.google.com ([2002:a05:6602:1fcc:b0:9cb:4cd1:ccdf])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:538f:b0:4fb:ac9b:b06a with SMTP id 5614622812f47-5899d0adc3dmr4389831b6e.48.1798018240931;
 Wed, 23 Dec 2026 01:30:40 -0800 (PST)
Date: Wed, 23 Dec 2026 09:30:39 +0000
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223093040.447725-1-zhenwenliang@google.com>
Subject: [PATCH] tpm: eventlog: do not read the log after the chip is unregistered
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-integrity@vger.kernel.org
Cc: Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Eddie James <eajames@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"

Since commit 441b7152729f ("tpm: Use managed allocation for bios event
log") the event log is device-managed on chip->dev, and since
commit 699fb50d9903 ("drivers: base: Free devm resources when
unregistering a device") tpm_chip_unregister() frees it in device_del().
An open binary_bios_measurements file survives securityfs_remove() and
holds only a reference on chip->dev, so a read() after the driver is
unbound walks the freed log.

Clear the log pointers in tpm_bios_log_teardown() under a new rwsem,
and hold it for reading from the seq_file start() to stop().

Reproduced on next-20261210 in a QEMU guest with swtpm and KASAN:
reading an open binary_bios_measurements after unbinding tpm_tis hit a
use-after-free in tpm2_bios_measurements_start() (10 of 10); with this
patch the read returns the buffered data and then EOF (10 of 10).

This problem was found with AI-assisted search for siblings of recent
fixes; I have reviewed the analysis and the patch.

Fixes: 441b7152729f ("tpm: Use managed allocation for bios event log")
Fixes: 699fb50d9903 ("drivers: base: Free devm resources when unregistering a device")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/char/tpm/eventlog/common.c |  9 +++++++++
 drivers/char/tpm/eventlog/tpm1.c   | 12 ++++++++++--
 drivers/char/tpm/eventlog/tpm2.c   | 12 ++++++++++--
 drivers/char/tpm/tpm-chip.c        |  1 +
 include/linux/tpm.h                |  1 +
 5 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/drivers/char/tpm/eventlog/common.c b/drivers/char/tpm/eventlog/common.c
index 691813d2a5a2..e9b1a6931358 100644
--- a/drivers/char/tpm/eventlog/common.c
+++ b/drivers/char/tpm/eventlog/common.c
@@ -166,4 +166,13 @@ err:
 void tpm_bios_log_teardown(struct tpm_chip *chip)
 {
 	securityfs_remove(chip->bios_dir);
+
+	/*
+	 * Files that are already open survive securityfs_remove(), but the
+	 * log is device-managed and is freed when the chip is deleted.
+	 */
+	down_write(&chip->log_sem);
+	chip->log.bios_event_log = NULL;
+	chip->log.bios_event_log_end = NULL;
+	up_write(&chip->log_sem);
 }
diff --git a/drivers/char/tpm/eventlog/tpm1.c b/drivers/char/tpm/eventlog/tpm1.c
index f93a358a706e..fda900445f92 100644
--- a/drivers/char/tpm/eventlog/tpm1.c
+++ b/drivers/char/tpm/eventlog/tpm1.c
@@ -72,12 +72,17 @@ static void *tpm1_bios_measurements_start(struct seq_file *m, loff_t *pos)
 	loff_t i = 0;
 	struct tpm_chip *chip = m->private;
 	struct tpm_bios_log *log = &chip->log;
-	void *addr = log->bios_event_log;
-	void *limit = log->bios_event_log_end;
+	void *addr, *limit;
 	struct tcpa_event *event;
 	u32 converted_event_size;
 	u32 converted_event_type;
 
+	down_read(&chip->log_sem);
+	addr = log->bios_event_log;
+	limit = log->bios_event_log_end;
+	if (!addr)
+		return NULL;
+
 	/* read over *pos measurements */
 	do {
 		event = addr;
@@ -138,6 +143,9 @@ static void *tpm1_bios_measurements_next(struct seq_file *m, void *v,
 
 static void tpm1_bios_measurements_stop(struct seq_file *m, void *v)
 {
+	struct tpm_chip *chip = m->private;
+
+	up_read(&chip->log_sem);
 }
 
 static int get_event_name(char *dest, struct tcpa_event *event,
diff --git a/drivers/char/tpm/eventlog/tpm2.c b/drivers/char/tpm/eventlog/tpm2.c
index 37a05800980c..3708b401e1dd 100644
--- a/drivers/char/tpm/eventlog/tpm2.c
+++ b/drivers/char/tpm/eventlog/tpm2.c
@@ -43,13 +43,18 @@ static void *tpm2_bios_measurements_start(struct seq_file *m, loff_t *pos)
 {
 	struct tpm_chip *chip = m->private;
 	struct tpm_bios_log *log = &chip->log;
-	void *addr = log->bios_event_log;
-	void *limit = log->bios_event_log_end;
+	void *addr, *limit;
 	struct tcg_pcr_event *event_header;
 	struct tcg_pcr_event2_head *event;
 	size_t size;
 	int i;
 
+	down_read(&chip->log_sem);
+	addr = log->bios_event_log;
+	limit = log->bios_event_log_end;
+	if (!addr)
+		return NULL;
+
 	event_header = addr;
 	size = struct_size(event_header, event, event_header->event_size);
 
@@ -123,6 +128,9 @@ static void *tpm2_bios_measurements_next(struct seq_file *m, void *v,
 
 static void tpm2_bios_measurements_stop(struct seq_file *m, void *v)
 {
+	struct tpm_chip *chip = m->private;
+
+	up_read(&chip->log_sem);
 }
 
 static int tpm2_binary_bios_measurements_show(struct seq_file *m, void *v)
diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 0be5dbfaa72e..e209e50c1194 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -277,6 +277,7 @@ struct tpm_chip *tpm_chip_alloc(struct device *pdev,
 
 	mutex_init(&chip->tpm_mutex);
 	init_rwsem(&chip->ops_sem);
+	init_rwsem(&chip->log_sem);
 
 	chip->ops = ops;
 
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 0f97abc82846..e57c2187ab4e 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -119,6 +119,7 @@ struct tpm_chip {
 	const struct tpm_class_ops *ops;
 
 	struct tpm_bios_log log;
+	struct rw_semaphore log_sem;	/* protects log after teardown */
 	struct tpm_chip_seqops bin_log_seqops;
 	struct tpm_chip_seqops ascii_log_seqops;
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

