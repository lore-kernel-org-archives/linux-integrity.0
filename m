Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788688;
	b=JD2fxUtcdW+yP2cVCR3LS/UXEMaLlxRARBmwKh1U7o3RZcigCcIUzgUHmlg7EmW2f6D1
	 ZwgHT12GzTLgEGud9JA/PFeYz5Ww8+J/3YzNltKv7+w3VXBHvkMyxJtNPhCEaQsUs/FyJ
	 m1mBf/a82qb+w3Zob+jlrW5wHDeWVSzbV60tS9RG6nNy4cor1ZW2IgceYhFT/jCzM5mUD
	 w03Ivyde+QJQ2p0urtNY4qtNxrhmKyFCpFSAt7Pn0pKmYO4zu/cWshQyNDGxJK+iF+u/K
	 i+epAYR0DCy+PmAXmiXRECD8d9bHNv3Z/GwNOqzJSo3PlwqQxNKpoMwmlASpwNoW71w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ShDX0huAn6yiSJLMmmRG9vxz58qlhfGvtJ8i3Nv5vnE=;
	b=w2tSZe0yd7oO1m4U0wa242QQD82WilVSnWMuAvvFiMrDN3SlWRB86oRAMQis9T9yr454
	 R9b0g+j9+6pDRJenebaExJHoAFWUM979KCrQk4rYFYtlHIq8z+QgstRTbl7A02ad4bf7k
	 llNERBk/KZkaHLRAl3dgCZyhydiMviGA4G0iTzc3JqLaf373tzBOjg/iv5xaJPTP+PELY
	 a+9vgeLdOMQEIOF/WNQ0NVAgkGLWkDiTdrg/kH8aqrQmC9EudLAYai8XEyidMJZ+8FMPl
	 tLJmfeRcB+eR5FLjOQ88G5pxMWjPQ8Rc/PYxpdj1sKIVBwzFuDrv+O+aOpbZc3ZjteQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OH/k9a73";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1FCFD606A339
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 17:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OH/k9a73
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6A4081F000D9;
	Sun, 20 Dec 2026 17:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797788688;
	bh=ShDX0huAn6yiSJLMmmRG9vxz58qlhfGvtJ8i3Nv5vnE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OH/k9a73L+eyT+NN2tm+OwbpmE7+xvCnuAtiykd7TLQdv2FlXMcfhS/YqOkotS8/q
	 laq7RLkGCfylD0kVnwir8LU9hsyemN6znjPZuYq7iebX4/XHySrv2v0ThLNN+Jukep
	 esPw/+560cglwjBnX9bXg8NhQBHWsqDvQePRn01WS0hGePuxoofvZjmjrEN62vHADW
	 rpY4TSHZEkWe2PtKstvpBdvvTRezaELy4U/xhB6TxtYy4vrMBewMdSE7KZ5tG3Dey9
	 rBmogfg8hPQuZl+0Av+dz8kVmcYcqnQCuJRz25kSClTC786K3oNdUCjh9VOsruxVgL
	 LJ+KMQeoE8xng==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 5/8] tpm: vtpm_proxy: Cancel proxy_dev->work instead of flushing it
Date: Sun, 20 Dec 2026 19:44:03 +0200
Message-ID: <20261220174406.2545901-6-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220174406.2545901-1-jarkko@kernel.org>
References: <20261220174406.2545901-1-jarkko@kernel.org>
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

Closing the file descriptor returned by VTPM_PROXY_IOC_NEW_DEV can
call vtpm_proxy_fops_release() before vtpm_proxy_work() finishes:

1. If proxy_dev->work is pending, flush_work() forces it to run.
   tpm_chip_register() then issues commands that no one can read.
2. If vtpm_proxy_work() is running, tpm_chip_register() can be waiting
   for a response in tpm_try_transmit().

In vtpm_proxy_delete_device():

1. Call vtpm_proxy_fops_undo_open() once to clear STATE_OPENED_FLAG
   so that vtpm_proxy_tpm_req_canceled() reports cancellation.
2. Call cancel_work_sync() to cancel pending work or wait for
   vtpm_proxy_work() to finish before testing STATE_REGISTERED_FLAG.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index 98072f1e38a4..f024eb3fd1c4 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -468,18 +468,6 @@ static void vtpm_proxy_work(struct work_struct *work)
 		set_bit(STATE_REGISTERED_FLAG, &proxy_dev->state);
 }
 
-/*
- * vtpm_proxy_work_stop: make sure the work has finished
- *
- * This function is useful when user space closed the fd
- * while the driver still determines timeouts.
- */
-static void vtpm_proxy_work_stop(struct proxy_dev *proxy_dev)
-{
-	vtpm_proxy_fops_undo_open(proxy_dev);
-	flush_work(&proxy_dev->work);
-}
-
 /*
  * vtpm_proxy_work_start: Schedule the work for TPM 1.2 & 2 initialization
  */
@@ -597,14 +585,13 @@ static struct file *vtpm_proxy_create_device(
  */
 static void vtpm_proxy_delete_device(struct proxy_dev *proxy_dev)
 {
-	vtpm_proxy_work_stop(proxy_dev);
-
 	/*
-	 * A client may hold the 'ops' lock, so let it know that the server
-	 * side shuts down before we try to grab the 'ops' lock when
-	 * unregistering the chip.
+	 * Wake up anyone waiting for a response before waiting for
+	 * tpm_chip_register() to finish or taking chip->ops_sem for write
+	 * in tpm_chip_unregister().
 	 */
 	vtpm_proxy_fops_undo_open(proxy_dev);
+	cancel_work_sync(&proxy_dev->work);
 
 	if (test_bit(STATE_REGISTERED_FLAG, &proxy_dev->state))
 		tpm_chip_unregister(proxy_dev->chip);
-- 
2.47.3

