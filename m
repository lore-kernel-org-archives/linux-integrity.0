Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128169;
	b=dKm7OaUdIwkLFnk/H82VHk4Tt8YkIGuQboMoirmXMXchmZncM9R9MZwIec0wBjSLSsYx
	 EbaBO1Lk5PJl1Sl0Gil5sqRjKKPipWQOWtRP+wkL9xHtlaJ4gKvlmH7e8oUxJSFF0JHDW
	 xIO7yU3z85j8yXC2R0xvJv7RtNHKvmrvck2lbcHmCFIom1HoIFLExCbnham9KhYjEOo7m
	 m/ab4Zten8CZubRDCWQ1I4TxPe1BBrKbnSEL72vhs0DTPXx87yK7rzFGRlffAZjzpyVqk
	 dJCq5YlN9Fc3vRchO39xr6dAlUidLIwip39WWaaAm07HfCKI0VzfqZfl2JeJncGbm+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aq4oRQCW95N3AufLonaiUUUK2VdWGa1ecACuJKcqsuo=;
	b=WCpSGT/wPdd8UIz1vrmpfZbjU+rcQzFZzKvf8Do/4A3oUyK0cpEMfF9dcMn+x6roYJNK
	 pBaWo6mnxAPMELTCXC3RxrNAieyw2Y537sD2JJa9G28jqox4mKAk6H8mlTjFDos5BQlog
	 e3z23JGJBnrwFyivuXtgcw51B3Sny+uo0qzt0rtH8TayF3gckJNjH0R1bov8Nmj9KKmyC
	 M2f7lStDwpic1JAmf6C+ZZMdj1GZvB/V03RfppoyZRBRCGMxI6QJkGcMqEnPAlRpUTc8k
	 4UN6kP+XQhC42ax1k6+lfn8XbSVDwZ5ztUU4s+DQnmD0CxN+xg6hs7oXliBoU99mzsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7qP+fNZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2D0BA606A32F
	for <linux-integrity@vger.kernel.org>; Sun, 13 Dec 2026 02:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7qP+fNZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 409781F01562;
	Sun, 13 Dec 2026 02:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797128168;
	bh=aq4oRQCW95N3AufLonaiUUUK2VdWGa1ecACuJKcqsuo=;
	h=From:To:Cc:Subject:Date;
	b=V7qP+fNZ0ZWrQk3h34zi4KCZ/NWB2FzxO5Wjc9+bPkZyT1LJBQmBquUkSmI22JtSC
	 CXQXe6/tPXXO4Av6VF11FIgh9ffGOrDOZLDpQTA0G9WseLVazBMTtHmNVu5NgI3KpU
	 9CSClWmQ0MXeltqjQ9aUedkkpV4glvvGJ+JMNjdQlB1/slGfWrTukHgjb3pKPvWdj6
	 z5neoKQlg78nZPddZM3EAdG4zqG9aOdkjJtTeLlydflEWz/F9RQyP4II1CLgtoRL9I
	 cAA2+kFC1mdZki6Yer6T3ySfxc6Jqqlz+PZWXYCE3jgszieeqrkMHSLeVFkGn8JIet
	 VSoN1kHeD6jbg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH] tpm: tpm_tis: Defer the relinquish settling period
Date: Sun, 13 Dec 2026 04:13:11 +0200
Message-ID: <20261213021311.332290-1-jarkko@kernel.org>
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

Record the relinquish time and settle only when requesting a locality
again. This removes the unncessary wait latency from the process.

Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: linux-integrity@vger.kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_tis_core.c | 10 +++++++++-
 drivers/char/tpm/tpm_tis_core.h |  1 +
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 86c6b8786aa1..8b6f24434199 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -167,7 +167,7 @@ static int __tpm_tis_relinquish_locality(struct tpm_tis_data *priv, int l)
 	tpm_tis_write8(priv, TPM_ACCESS(l), TPM_ACCESS_ACTIVE_LOCALITY);
 
 	if (test_bit(TPM_TIS_SETTLE_AFTER_RELINQUISH, &priv->flags))
-		tpm_msleep(TPM_TIMEOUT);
+		priv->relinquish_time = ktime_get();
 
 	return 0;
 }
@@ -191,6 +191,14 @@ static int __tpm_tis_request_locality(struct tpm_chip *chip, int l)
 	unsigned long stop, timeout;
 	long rc;
 
+	if (priv->relinquish_time) {
+		s64 remaining = TPM_TIMEOUT * USEC_PER_MSEC;
+
+		remaining -= ktime_us_delta(ktime_get(), priv->relinquish_time);
+		if (remaining > TPM_TIMEOUT_RANGE_US)
+			usleep_range(remaining - TPM_TIMEOUT_RANGE_US, remaining);
+	}
+
 	if (check_locality(chip, l))
 		return l;
 
diff --git a/drivers/char/tpm/tpm_tis_core.h b/drivers/char/tpm/tpm_tis_core.h
index 741130056876..8612f4d85bf1 100644
--- a/drivers/char/tpm/tpm_tis_core.h
+++ b/drivers/char/tpm/tpm_tis_core.h
@@ -35,6 +35,7 @@ struct tpm_tis_data {
 	struct tpm_chip *chip;
 	u32 did_vid;
 	struct mutex locality_count_mutex;
+	ktime_t relinquish_time;
 	unsigned int locality_count;
 	int locality;
 	int irq;

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
prerequisite-patch-id: 4354c6b29510f62e6801e84e3ef10577276b6404
-- 
2.47.3

