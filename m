Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894258;
	b=VVXT+3J/0oBBlokWD7Ms6WgCIM1TDVExwgeK5nVKOvRmY+/naGY1RFRRHKHX+1d6i1kM
	 0OiqCOnEEJvrvpic6sJPUplg/1iL1GAKA8eNRJ2AZe66Tf6dFsD7YSTkrflOAtDGrOBvq
	 S0eL3B+EF8HCKBMQy3EWtGux8CXg7kGPSVMjWu8wLTUYnWGp4BPw2dXOCgZDDPc1r/gx2
	 bY/natj8YgXc0EQM5GKF03GdyOb5KSdKS12JunkqyyLFx7N0NHaAdvss32K1IJPSVR7Uu
	 RtLmyYAKWGr/PiA6RreUSSr8BMFSieW847GaBOE4B/ttZASPXaFYC9Wl8GJaZpnzjBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EfhkLl830tgHhab5IkjJGCw6Ky8RXvV4XC9peAjk3ew=;
	b=ALS3iLRt1w1BpJwvsVrTmaJMkuwG/owzKCSC29DpkyPzI4KwjmbH4S0rmvNwdsWt2PSU
	 kc5L5cbfUCFZnidOqW/9pvs2fafINruqFnuYvvzRWh0emcZRFxreEQLk6pG4x6vGQQKVf
	 Qj74j71mEuTXjpM6Mr/LuHHjXTyON/KEUmXCynif2odisHflYXsiJJA1yvQIZyyHvjqcU
	 /UtiwZ2ys3gtACyU3N0k6yib8jFzuX8B68oIRF+A0X78Dz1XC1Mjcau5a/HyUQQdjlxnD
	 LnZZqttC6fhvfoue3IZYDSqsYbKCXZKompWICEFa1gUNOsxHE2dVSMiCcfAYNxISvqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrGowZRG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D5832606A684;
	Sat,  2 Jan 2027 12:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrGowZRG
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 937631F000E0;
	Sat,  2 Jan 2027 12:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894258;
	bh=EfhkLl830tgHhab5IkjJGCw6Ky8RXvV4XC9peAjk3ew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lrGowZRG+0cu6QlwY9gGXG5YaFLaxog3BR3A5bwhLBsFyBNLXaXF15zBmpeNxZFM6
	 zMLNw8y0XOcaB18mGfljWwJrojQWU7k7WbYAfx64hWIYMvpPJtsWzHuBtXP3PuO2h8
	 brnxwHhprhbZLbHzhLjYeIAZnQJQKdR0fb9bb2kCnW04PoT5OD+xnib4wbb4God266
	 r2md6mGZj0FXIf0wMNqGiFvTqSDNUV+HDQZel7zMUkJ7I2fV9M9L9lq4yd+rU54ALp
	 xFtzhLtQS2LlV59HKhypURYnO0cdH2yMtNZbJb+R8H6IoMJ58c4f1imyYtaq7gH+EX
	 7m4kEDY4iPINQ==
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
Subject: [PATCH v6 05/10] tpm: vtpm_proxy: Cancel proxy_dev->work instead of flushing it
Date: Sat,  2 Jan 2027 14:50:22 +0200
Message-ID: <20270102125027.2306243-6-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102125027.2306243-1-jarkko@kernel.org>
References: <20270102125027.2306243-1-jarkko@kernel.org>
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

