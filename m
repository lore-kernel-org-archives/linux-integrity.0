Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885016;
	b=Q5YM5lufVVSGJ58CFGslOSs9x/hjhgBKpyAtltRFVD9QHZEwnXUj8tGXOuVdaVu2+wmm
	 M+FUL4kYUf+cw9msJqVQZn7tSH/p01fCev94cznPSAgTADz80nWgq1mwHl6CWozNE3AAh
	 F9Pej/F86+7Gaf0h5sVW3NDtaiLikGuT/B85h52OwhGQf8s82GJtsieT58LtoPLkVpMXG
	 +mp5NDEMHiq+Z0m83Mrp5hP3lyvnMjkvhbTkI6/vY+tCw2l9kb/1sAnemKhYttu8p9SW8
	 QbhoOZlj+DhmVDpLBBIo9VBolHbzeQUuH7a8D7jvnDkgFVtFzKsc8I9m2jgJNLkObvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EfhkLl830tgHhab5IkjJGCw6Ky8RXvV4XC9peAjk3ew=;
	b=B1MAH7R8QH1/uVHoi1jTJjTO0JREIgdpX80OxVXRpZUawske6v8M7DhEledxILP97e8h
	 U/q8WEdJPqscOsTdk+7vD9pH7vyywV+Ux7gynsny6QDb8DgmzjWV4lqylPkswYahrXg9h
	 tQmaribdoZcU+TUb4pQqoDIlDPwcV8b+ayNdLP/TU22QQm7kKv+Xsz7LU09E/ym2oyOmx
	 fsYJE7A0KI4DATM4Q47Ln+YPsW4m+6qkSDrSUxZLantYzz8cBfv7UYGOF6P0vSuSUVXne
	 /U8tOHNo8IJZciiu5sKS2LAmoep8WG8SvGELu+mco2tHG1lI8Vvl9H5R8XF2VaAFZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=en0BSGxy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8E4CE606A683;
	Sat,  2 Jan 2027 10:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=en0BSGxy
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A9A2D1F000C4;
	Sat,  2 Jan 2027 10:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885016;
	bh=EfhkLl830tgHhab5IkjJGCw6Ky8RXvV4XC9peAjk3ew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=en0BSGxymhG+CEbtXEoMX9YTpWOSaqfeIyzCru8Sh59cMw+CZ3/+719rdXujb2kpU
	 uxTo6JbtEKwLyHD8PEYe6H25xAWhH5lPbzcOwyFmtLZfGDMtKhTHOsPGCR0SWwIuNZ
	 oASz+Tp9sMkO8iu3IR5C7oFe6E5CFDILUElag/5uPnXY/ajRe1ntjgG6qTI3w4jKWx
	 pC+fTTxrn5dKUv1Y9HWfkp3h25owwC49cUpigByMNOnvTR/kC5YTrxPM6AWEkOVvoR
	 onUU1/rd4CEvVbSq7eznq8S1HhIDbKSnqghQ12X6dnAWoQVypXWn7hGPYe+UjkCQN1
	 GBAoGvF9FPtLA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v5 05/10] tpm: vtpm_proxy: Cancel proxy_dev->work instead of flushing it
Date: Sat,  2 Jan 2027 12:16:22 +0200
Message-ID: <20270102101627.2103016-6-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102101627.2103016-1-jarkko@kernel.org>
References: <20270102101627.2103016-1-jarkko@kernel.org>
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

Closing the file descriptor returned by VTPM_PROXY_IOC_NEW_DEV can call
vtpm_proxy_fops_release() before vtpm_proxy_work() finishes:

1. If proxy_dev->work is pending, flush_work() forces it to run.
   tpm_chip_register() then issues commands that no one can read.
2. If vtpm_proxy_work() is running, tpm_chip_register() can be waiting
   for a response in tpm_try_transmit().

In vtpm_proxy_delete_device(), do this:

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

