Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885024;
	b=l8mhcRQ1lbdfMT6eeJLaFFrOlShFTnvYeH1GB4M6ggKS3JZyfaai+7zVlJErWk8Bm0iT
	 65wDSDmwlb2ZK6mk7fIRtdsknZnRCBhXr6n/NXew6DArvsZriHcY4jsk/wqc+OLWnKc8N
	 5Tj0tnuyPJ7E4qwMvzo7nV0dkZX+UJ3kRzWk6IpfnjhBaKFppIm8Rgnvhtvm2XIAznCHg
	 mYLl+7k6vH4SHSe2KLFIfL6IDVg1uQIYbefeglLLmiZPKU0YriuSyKrx1vZ/xcTnp+0X4
	 n/KK9qldSgiBiGfFYiqf82astmD84MPgZmLxc0ssd4J0Kee40ULK/CKkVTwrqZsuivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0rhY6Q7NLaIXZB+IUnk+REy3WmWTaI2qzdTmmi33ZLw=;
	b=ripmMlhR8X3hxTbH9VaFPyvNHntRi888Os52plh4e2rnWrYtWXuI/LO1HJiQyBR7MHx/
	 U5tVPqtGQTUnW6qqK2/EyVPllRO+YBl4giK+sfsAMdrFEQev8U37FgBCgI7Q1P+IohfoZ
	 OskRStQYcVkNLdFj2NOOw4A8oHIO5g6ZI1ii/KDFh78FX10kE5XCkYPYO/1Uuw3A6Vyzm
	 weFuCLHHePjdeqByeggLd9pHSIcIiM/OhOGz6dHyoNDsk3PyBeKw5UlMUD8aPmuCEhmq8
	 z5r5DWsQkgDNBjeDIq3PW8o6mbpqaHs7FEVdj9RqIH19LQ0fvX8HvJCT5bFIZnDy5jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHZ74G0l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 146B5606A683;
	Sat,  2 Jan 2027 10:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHZ74G0l
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2D5411F000D0;
	Sat,  2 Jan 2027 10:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885023;
	bh=0rhY6Q7NLaIXZB+IUnk+REy3WmWTaI2qzdTmmi33ZLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bHZ74G0lpyma5R2JlKbCtNOu60Kmu+Cp7VyRvUI++q7drd6t6A0Par04EJzsmphA8
	 MIJVD4u2Q0n3oyIrHCqAusjHWVHgdIjJycM0ryn1SS0MVjHrPyeM4QQEyMVVqYc+P8
	 VIBoQKjKb0S/nUhJ4jYUFASZ2kyBU3Y0fejmBavJDEdTRyG7zLm5r4eOONyWsgcEOp
	 DuahJcBrxV+EVBi7Az1lcvwe9BE+YiW8/5M9nJ6mto1a3fFtdtG7iUGexjMcJuqB9D
	 iapoNHZOBziadVSEoxpy2robnf6bR0ZuKIEYsHPnkiM+9pYedBnmGqEww3gQZR/PWe
	 TjKWAezs27k+w==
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
Subject: [PATCH v5 07/10] tpm: vtpm_proxy: Wait for the response in vtpm_proxy_tpm_op_send()
Date: Sat,  2 Jan 2027 12:16:24 +0200
Message-ID: <20270102101627.2103016-8-jarkko@kernel.org>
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

A response can sit in proxy_dev->buffer until the next status poll:

1. tpm_try_transmit() finds no response and calls
   tpm_msleep(TPM_TIMEOUT_POLL).
2. vtpm_proxy_fops_write() sets proxy_dev->resp_len and wakes waiters
   on proxy_dev->wq. The task in tpm_msleep() is not one of them.
3. Only after waking up does tpm_try_transmit() check the status again.

Set TPM_CHIP_FLAG_SYNC and wait in vtpm_proxy_tpm_op_send() instead:

1. Wait on proxy_dev->wq for a nonzero proxy_dev->resp_len or a
   cleared STATE_OPENED_FLAG. Use tpm_calc_ordinal_duration() as the
   timeout.
2. Use wait_event_idle_timeout() to sleep in TASK_IDLE. The timeout
   for TPM2_CC_CREATE_PRIMARY is 300 seconds, so khungtaskd could
   otherwise report the sender as hung before the command times out.
3. Use wake_up() on write and wake_up_all() on close since
   wake_up_interruptible() does not wake a task in TASK_IDLE.
4. Copy the response into buf under proxy_dev->buf_lock and return
   its length instead of requiring a separate ->recv() call.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 122 ++++++++----------------------
 1 file changed, 32 insertions(+), 90 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index 86e2f2d7ae5e..fddc79e917fb 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -24,8 +24,6 @@
 
 #include "tpm.h"
 
-#define VTPM_PROXY_REQ_COMPLETE_FLAG  BIT(0)
-
 enum {
 	STATE_OPENED_FLAG,
 	STATE_WAIT_RESPONSE_FLAG,
@@ -166,11 +164,11 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 
 	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 	WRITE_ONCE(proxy_dev->req_len, 0);
-	proxy_dev->resp_len = count;
+	WRITE_ONCE(proxy_dev->resp_len, count);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
-	wake_up_interruptible(&proxy_dev->wq);
+	wake_up(&proxy_dev->wq);
 
 	return count;
 }
@@ -229,7 +227,7 @@ static void vtpm_proxy_fops_undo_open(struct proxy_dev *proxy_dev)
 	mutex_unlock(&proxy_dev->buf_lock);
 
 	/* no more TPM responses -- wake up anyone waiting for them */
-	wake_up_interruptible(&proxy_dev->wq);
+	wake_up_all(&proxy_dev->wq);
 }
 
 /*
@@ -264,46 +262,6 @@ static const struct file_operations vtpm_proxy_fops = {
  * 'server side' and receive responses from there.
  */
 
-/*
- * Called when core TPM driver reads TPM responses from 'server side'
- *
- * @chip: tpm chip to use
- * @buf: receive buffer
- * @count: bytes to read
- * Return:
- *      Number of TPM response bytes read, negative error value otherwise
- */
-static int vtpm_proxy_tpm_op_recv(struct tpm_chip *chip, u8 *buf, size_t count)
-{
-	struct proxy_dev *proxy_dev = dev_get_drvdata(&chip->dev);
-	size_t len;
-
-	/* process gone ? */
-	mutex_lock(&proxy_dev->buf_lock);
-
-	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
-		mutex_unlock(&proxy_dev->buf_lock);
-		return -EPIPE;
-	}
-
-	len = proxy_dev->resp_len;
-	if (count < len) {
-		dev_err(&chip->dev,
-			"Invalid size in recv: count=%zd, resp_len=%zd\n",
-			count, len);
-		len = -EIO;
-		goto out;
-	}
-
-	memcpy(buf, proxy_dev->buffer, len);
-	proxy_dev->resp_len = 0;
-
-out:
-	mutex_unlock(&proxy_dev->buf_lock);
-
-	return len;
-}
-
 static int vtpm_proxy_is_driver_command(struct tpm_chip *chip,
 					u8 *buf, size_t count)
 {
@@ -330,17 +288,20 @@ static int vtpm_proxy_is_driver_command(struct tpm_chip *chip,
  * Called when core TPM driver forwards TPM requests to 'server side'.
  *
  * @chip: tpm chip to use
- * @buf: send buffer
+ * @buf: command and response buffer
  * @bufsiz: size of the buffer
  * @count: bytes to send
  *
  * Return:
- *      0 in case of success, negative error value otherwise.
+ *      Number of response bytes or a negative error code.
  */
 static int vtpm_proxy_tpm_op_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
 				  size_t count)
 {
 	struct proxy_dev *proxy_dev = dev_get_drvdata(&chip->dev);
+	const struct tpm_header *header = (const void *)buf;
+	unsigned long duration;
+	size_t len;
 
 	if (count > sizeof(proxy_dev->buffer)) {
 		dev_err(&chip->dev,
@@ -353,25 +314,34 @@ static int vtpm_proxy_tpm_op_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
 	    vtpm_proxy_is_driver_command(chip, buf, count))
 		return -EFAULT;
 
-	mutex_lock(&proxy_dev->buf_lock);
+	duration = tpm_calc_ordinal_duration(chip, be32_to_cpu(header->ordinal));
+	scoped_guard(mutex, &proxy_dev->buf_lock) {
+		if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state))
+			return -EPIPE;
 
-	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
-		mutex_unlock(&proxy_dev->buf_lock);
-		return -EPIPE;
+		WRITE_ONCE(proxy_dev->resp_len, 0);
+		memcpy(proxy_dev->buffer, buf, count);
+		WRITE_ONCE(proxy_dev->req_len, count);
+		clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 	}
+	wake_up_interruptible(&proxy_dev->wq);
 
-	proxy_dev->resp_len = 0;
-
-	memcpy(proxy_dev->buffer, buf, count);
-	WRITE_ONCE(proxy_dev->req_len, count);
-
-	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
-
-	mutex_unlock(&proxy_dev->buf_lock);
+	if (!wait_event_idle_timeout(proxy_dev->wq,
+				     READ_ONCE(proxy_dev->resp_len) ||
+				     !test_bit(STATE_OPENED_FLAG, &proxy_dev->state),
+				     duration))
+		return -ETIME;
 
-	wake_up_interruptible(&proxy_dev->wq);
+	guard(mutex)(&proxy_dev->buf_lock);
+	len = proxy_dev->resp_len;
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state))
+		return len ? -EPIPE : -ECANCELED;
+	if (len > bufsiz)
+		return -EIO;
 
-	return 0;
+	memcpy(buf, proxy_dev->buffer, len);
+	WRITE_ONCE(proxy_dev->resp_len, 0);
+	return len;
 }
 
 static void vtpm_proxy_tpm_op_cancel(struct tpm_chip *chip)
@@ -379,30 +349,6 @@ static void vtpm_proxy_tpm_op_cancel(struct tpm_chip *chip)
 	/* not supported */
 }
 
-static u8 vtpm_proxy_tpm_op_status(struct tpm_chip *chip)
-{
-	struct proxy_dev *proxy_dev = dev_get_drvdata(&chip->dev);
-
-	if (proxy_dev->resp_len)
-		return VTPM_PROXY_REQ_COMPLETE_FLAG;
-
-	return 0;
-}
-
-static bool vtpm_proxy_tpm_req_canceled(struct tpm_chip  *chip, u8 status)
-{
-	struct proxy_dev *proxy_dev = dev_get_drvdata(&chip->dev);
-	bool ret;
-
-	mutex_lock(&proxy_dev->buf_lock);
-
-	ret = !test_bit(STATE_OPENED_FLAG, &proxy_dev->state);
-
-	mutex_unlock(&proxy_dev->buf_lock);
-
-	return ret;
-}
-
 static int vtpm_proxy_request_locality(struct tpm_chip *chip, int locality)
 {
 	int rc;
@@ -440,13 +386,8 @@ static int vtpm_proxy_request_locality(struct tpm_chip *chip, int locality)
 
 static const struct tpm_class_ops vtpm_proxy_tpm_ops = {
 	.flags = TPM_OPS_AUTO_STARTUP,
-	.recv = vtpm_proxy_tpm_op_recv,
 	.send = vtpm_proxy_tpm_op_send,
 	.cancel = vtpm_proxy_tpm_op_cancel,
-	.status = vtpm_proxy_tpm_op_status,
-	.req_complete_mask = VTPM_PROXY_REQ_COMPLETE_FLAG,
-	.req_complete_val = VTPM_PROXY_REQ_COMPLETE_FLAG,
-	.req_canceled = vtpm_proxy_tpm_req_canceled,
 	.request_locality = vtpm_proxy_request_locality,
 };
 
@@ -490,6 +431,7 @@ static struct proxy_dev *vtpm_proxy_create_proxy_dev(void)
 		err = PTR_ERR(chip);
 		goto err_proxy_dev_free;
 	}
+	chip->flags |= TPM_CHIP_FLAG_SYNC;
 	dev_set_drvdata(&chip->dev, proxy_dev);
 
 	proxy_dev->chip = chip;
-- 
2.47.3

