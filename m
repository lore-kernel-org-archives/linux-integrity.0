Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785215;
	b=pwWtGaiPmBb7ThzW+NRIlKNKNmz+wdTR6wEKv/DGCanhHYhoWPfEX0n0mc+z36yY+BqC
	 fbLYH79HwUhFI+x2IYzjaAtXO1j7kpXqJy8xmpEQ9tl9KP45jOfi1RbHGmNrlYEg6fz6M
	 CgUDtAanW387cUmOeuOZXN47sLMkKpk34/kmtrrcmJzsmLrvHR86ZK0mrpOsBDhCrDfx7
	 8xE3IFP0/xlv4WiefTwMRDPjOGpZDmuXiEefcnotFi/xqIlmbpjsMWTQzwSMu+wZHfcbt
	 fEZFNMYzyHWr4cqEQ3YmnmawEZgIUvJCEYmAwNdW6od20dj57V4qAkgJftgF7Rnz/PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ShDX0huAn6yiSJLMmmRG9vxz58qlhfGvtJ8i3Nv5vnE=;
	b=pkqWsA9ugbpzfqOysigJSGFyQjvvoF1thaF5QN1EmROIISHLaVL+NZn5GILnKFq4G3AD
	 iCW3qjcn/md5jHsUmmvFboDhmdrjkJugrkJgk/uu9p7HfNUneRP5Q2Bmo5w8wRPVA9SeX
	 tb5Vp7X13EtjVVk91CdsP4DcpOEA7FJU72x/npiJDR0qtWx25bOnNVsySFGeRWZM/48ze
	 csxaZJT1zpbGJ2kSYes/lqLS3/vSvTmJ5CeyDYBNi4OS9gzyYZ8eJzlGzcCHEWeAT12dP
	 3xy3gPGvDtoLSxBCj0DvxK9yYTXxOzrCSSaN4Gyps8UhWM4CvMRtdoyqFuw4qbpkUXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0rPdirN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 447DB606A325
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 16:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0rPdirN
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9171D1F000DA;
	Sun, 20 Dec 2026 16:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785215;
	bh=ShDX0huAn6yiSJLMmmRG9vxz58qlhfGvtJ8i3Nv5vnE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i0rPdirN0iP99wrli9iNo9BIqPwgpUdi7exkpjh/yO1177K0G+8qo7VUtbTQHww/c
	 6MsBdyV4MVFoV6Vspg8uuR5MzR1Szw2K4dsEcsPi8TeazuSrmNnqEj2H97dSrN6ydx
	 ApXIaeOwEdw9GnGAAsyKvYCZ5dRbY0aPlbAwb0uJRj4VG6QIgcEFvYr5uSsn2aAEtz
	 3xVBBj5x7JTjOggHuMRaWtziTY++/QHWuJ1uFgbYZn5bGRyycldKG6lP0K5OueAxND
	 8KEjGhbREToU5ie7QHzNEIdDTxwoE1sdHm9cRA5dHoiG844IKNth2fOx6NcJkCA/w8
	 foQYH2CCQK+GQ==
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
Subject: [PATCH v2 5/8] tpm: vtpm_proxy: Cancel proxy_dev->work instead of flushing it
Date: Sun, 20 Dec 2026 18:45:47 +0200
Message-ID: <20261220164551.1836126-6-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220164551.1836126-1-jarkko@kernel.org>
References: <20261220164551.1836126-1-jarkko@kernel.org>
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

