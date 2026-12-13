Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125991;
	b=I2iHlo6a4d0vLatnLkkt8zIGpcBw7ir0YzOFv8A//A7RE/fG8d1nALpyvAbFHocWbUBP
	 oESOM7HUfJevrABrS9OpWkSk3U5KzYqYRACwJ5vWhZeUjdxOsEh1/Or3xj1Ts0Pr3MeO1
	 N5AFY9E3BM5cmSbw/KDS7p2J8FOlp7v9nebt+eYsnVjPiVp6EyQtfs+TIO2NvU2slN+Ci
	 l6Z/AVVnxS8rBJoFf+wsFPyNTvTSfYT7N1O3aV6/eNovjLOz6QazUmOwTnCPTLoIYb42d
	 O+G4eYuZ/zjPVWSH+vcYWFKdEw3QrdlKkq3tS5EuCmA7cxelBozatogZQzgwk+USvbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o09Wn4UgMFELrgwr8nh7yUK+OUVWjgPMEGRSGcqnit0=;
	b=WQn6WZcd9ad39uY3Xds0HAV6A9QvHzb5LUCfrQbwCAxP45/0ejzsW4SsNKli6ov8EnM0
	 pnr4LBSjs8+08qoDZbyeN3wrfDJcGpaKRp+BRGIZMMEPIoFmgo+HSHIxwG7qOKl/poyPn
	 1Gwm3nYkN/e4XBRrHbLhIDlP6IqsH7HXPK257lFkBxP7GLLdHhf+JO/9A93YeoujAgufX
	 SWPr18d/IEYsVnHml+l0+qVrWXCiKnHFBljsZ+gDBfaToQOmPuCMeS1JOAChf6Zr5YDwI
	 MFMfypa+N0H0h7w8/Iy7s/V5UtIlnA1/xRelwC1L+l+ooVSnNjJQvZMP1iV0/Gg6TMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/92SiO/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 31B9A606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 13 Dec 2026 01:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/92SiO/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5F5981F00936;
	Sun, 13 Dec 2026 01:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797125991;
	bh=o09Wn4UgMFELrgwr8nh7yUK+OUVWjgPMEGRSGcqnit0=;
	h=From:To:Cc:Subject:Date;
	b=f/92SiO/vxxHhXxjOw4fyFwpH8gAeO0rq39Gjz8rTPoyWr5H2zcV0Kg/nQdOeYkDC
	 6NOD+pv35HPRL4x8tpU7lHULhoZzCl+61pVguLYw4cfdZxVR2THeMLAdtWX2Vr8Oso
	 XnMTJ2T9WBVtFKj8PVSRXaGEK7pJdVJ+i9smFm87WtefoeNRetXvNqkQ8p4sKPsA9J
	 64R6DhFiomv8E1jCCyPVooCiPgQd64Ib+70kT4fFcyuL6vXSQCZnQqIoSEE5ma6r17
	 xPtXnZfjnEeIJZ5v5hJDMEeHSJ1usEwG+yeKyFRcXUPA8fiFWur9ETyg443DQI68n5
	 f//PgmoslMn8Q==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH] tpm: tpm_tis: Avoid redundant TPM_STS reads after waiting for VALID
Date: Sun, 13 Dec 2026 03:37:01 +0200
Message-ID: <20261213013701.261259-1-jarkko@kernel.org>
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

After waiting for TPM_STS_VALID, the TIS driver reads TPM_STS again to
check DATA_EXPECT during command writes or DATA_AVAIL at the end of a
response.

Return the status byte that satisfied the wait and use it for both
checks. Fold the IRQ wait condition into wait_for_tpm_stat() to keep
the status byte available on the interrupt path.

The latency decrease is minimal (measurable but irrelevant in practice),
Unnecessary I/O tapping is overall bad behavior, and bad for stability.

Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: linux-integrity@vger.kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_tis_core.c | 50 +++++++++++++--------------------
 1 file changed, 19 insertions(+), 31 deletions(-)

diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 143ef160820e..86c6b8786aa1 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -32,21 +32,6 @@

 static void tpm_tis_clkrun_enable(struct tpm_chip *chip, bool value);

-static bool wait_for_tpm_stat_cond(struct tpm_chip *chip, u8 mask,
-					bool check_cancel, bool *canceled)
-{
-	u8 status = chip->ops->status(chip);
-
-	*canceled = false;
-	if ((status & mask) == mask)
-		return true;
-	if (check_cancel && chip->ops->req_canceled(chip, status)) {
-		*canceled = true;
-		return true;
-	}
-	return false;
-}
-
 static u8 tpm_tis_filter_sts_mask(u8 int_mask, u8 sts_mask)
 {
 	if (!(int_mask & TPM_INTF_STS_VALID_INT))
@@ -69,14 +54,13 @@ static int wait_for_tpm_stat(struct tpm_chip *chip, u8 mask,
 	DEFINE_WAIT_FUNC(wait, woken_wake_function);
 	unsigned long stop;
 	u8 status;
-	bool canceled = false;
 	u8 sts_mask;
 	int ret = 0;

 	/* check current status */
 	status = chip->ops->status(chip);
 	if ((status & mask) == mask)
-		return 0;
+		return status;

 	sts_mask = mask & (TPM_STS_VALID | TPM_STS_DATA_AVAIL |
 			   TPM_STS_COMMAND_READY);
@@ -89,9 +73,13 @@ static int wait_for_tpm_stat(struct tpm_chip *chip, u8 mask,
 		ret = -ETIME;
 		add_wait_queue(queue, &wait);
 again:
-		if (wait_for_tpm_stat_cond(chip, sts_mask, check_cancel,
-					   &canceled)) {
-			ret = canceled ? -ECANCELED : 0;
+		status = chip->ops->status(chip);
+		if ((status & sts_mask) == sts_mask) {
+			ret = 0;
+			goto out;
+		}
+		if (check_cancel && chip->ops->req_canceled(chip, status)) {
+			ret = -ECANCELED;
 			goto out;
 		}

@@ -118,13 +106,13 @@ static int wait_for_tpm_stat(struct tpm_chip *chip, u8 mask,

 	mask &= ~sts_mask;
 	if (!mask) /* all done */
-		return 0;
+		return status;
 	/* process status changes without irq support */
 	do {
 		usleep_range(priv->timeout_min, priv->timeout_max);
 		status = chip->ops->status(chip);
 		if ((status & mask) == mask)
-			return 0;
+			return status;
 	} while (time_before(jiffies, stop));
 	return -ETIME;
 }
@@ -382,12 +370,12 @@ static int tpm_tis_try_recv(struct tpm_chip *chip, u8 *buf, size_t count)
 		goto out;
 	}

-	if (wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
-				&priv->int_queue, false) < 0) {
+	status = wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
+				   &priv->int_queue, false);
+	if (status < 0) {
 		size = -ETIME;
 		goto out;
 	}
-	status = tpm_tis_status(chip);
 	if (status & TPM_STS_DATA_AVAIL) {
 		dev_err(&chip->dev, "Error left over data\n");
 		size = -EIO;
@@ -470,15 +458,15 @@ static int tpm_tis_send_data(struct tpm_chip *chip, const u8 *buf, size_t len)

 		count += burstcnt;

-		if (wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
-					&priv->int_queue, false) < 0) {
+		status = wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
+					   &priv->int_queue, false);
+		if (status < 0) {
 			if (test_bit(TPM_TIS_STATUS_VALID_RETRY, &priv->flags))
 				rc = -EAGAIN;
 			else
 				rc = -ETIME;
 			goto out_err;
 		}
-		status = tpm_tis_status(chip);
 		if (!itpm && (status & TPM_STS_DATA_EXPECT) == 0) {
 			rc = -EIO;
 			dev_err(&chip->dev, "TPM_STS_DATA_EXPECT should be set. sts = 0x%08x\n",
@@ -492,15 +480,15 @@ static int tpm_tis_send_data(struct tpm_chip *chip, const u8 *buf, size_t len)
 	if (rc < 0)
 		goto out_err;

-	if (wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
-				&priv->int_queue, false) < 0) {
+	status = wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
+				   &priv->int_queue, false);
+	if (status < 0) {
 		if (test_bit(TPM_TIS_STATUS_VALID_RETRY, &priv->flags))
 			rc = -EAGAIN;
 		else
 			rc = -ETIME;
 		goto out_err;
 	}
-	status = tpm_tis_status(chip);
 	if (!itpm && (status & TPM_STS_DATA_EXPECT) != 0) {
 		rc = -EIO;
 		dev_err(&chip->dev, "TPM_STS_DATA_EXPECT should be unset. sts = 0x%08x\n",

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
--
2.47.3

