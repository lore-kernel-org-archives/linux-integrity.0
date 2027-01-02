Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885001;
	b=Z2upU5kbx6UvDW0uZC7LWKiGzBXPyIAyQgNKoW1Y1L+jM7XioTRc/3IaBLrhnyP9T7bG
	 kjTa1UBRkyHmwpu8/QE3x8T8FWSZ23nUvg89uHrk3rY2dAk3Xi2YMIobuFqdx9sBuTFFA
	 p+avzlHrzBkzL5ywqqVvPb/qHBkaLhuq1PLAmMVvdfXq2KVqREkGqrhHHzIHHX223VpuK
	 eanVX8yeLX3rtz7+0IwHgN38Nesl5RJNf216nOHNoZqo7AKCVtw2SumTJbz/msGJaSmxn
	 nP1hDaQpAx+21H+mElViht32cBg3+URT+Z+gECLp95+QFp+c9PAIkRht7VQz0GfTvvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885001;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qLfcUxoAZC14uwASreGrT91QtukO20vbQD1ys3zsVgg=;
	b=cHGFEFTe8qa2iHY9+ZXofqtb+FNogvzzdmxb0m37g0sNfxD3t73/SZC1iKfQJVsow1jp
	 G0DiEJXWr7vyCE0ubnTIjW5zPIjUQ+ndXGMD1RfPHkPUc1N8Uew7DtPQ8jgJg8ONnMhmB
	 GW9lG52l/VOqrq+ybqFAeb066lFczZ2bL4Ty0oeJ1KngA8vw4minc9fRhNPXlIrY8ULWo
	 Gqe4ZvqsYxiLoBQNGEeyvI6Osf0Yw5GOVmlg8nFcVhP9qfNEv4sns3fafLFtdwviK5ztX
	 h7U6oFvMLv4PCUqlRQsELOpEb/IqAi+U+5/ktWBKvwznuYhEvclaLfwAd86B0q08MLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gj4XonR7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 278D1606A683;
	Sat,  2 Jan 2027 10:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gj4XonR7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7ADC31F000CA;
	Sat,  2 Jan 2027 10:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885001;
	bh=qLfcUxoAZC14uwASreGrT91QtukO20vbQD1ys3zsVgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gj4XonR7y8GYGCBpUVc3zqrfcq7Blh1POvMN2JX+FPHaIzsMYEDmDYsWRJbP1A8vI
	 npJilIAC+thWt0VgqcpNE73kTen1iekVt1i5cCOlooE8y4sfUn7Jin+cPaMVqPVnx+
	 o3f6gbv9XkdeXWTESDfnnzIb5j0uKmjwdopuo1sQbiSGLSPeU7y7pqN4ofWJe/8y0m
	 b6bPbv2T5WoK0VmlaMAE0pWuseFK+sO4yAv3WBF2ynJmj4dn4edKlEP7l1P9SUHI25
	 aHchsA9KGAnw+Hj3ZUeKPb2J8pG4+WKsx2x7HVLA8/6EZQx/pQzHbtBqWdrjGLvoZ/
	 xHzcJwKLW++0Q==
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
Subject: [PATCH v5 01/10] tpm: vtpm_proxy: Use atomic bit operations on proxy_dev->state
Date: Sat,  2 Jan 2027 12:16:18 +0200
Message-ID: <20270102101627.2103016-2-jarkko@kernel.org>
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

Clearing one flag with &= or setting one with |= reads and writes all
of proxy_dev->state. Taking proxy_dev->buf_lock in only one of two
concurrent writers cannot prevent a lost update:

1. vtpm_proxy_fops_undo_open() reads proxy_dev->state under buf_lock
   to clear STATE_OPENED_FLAG.
2. vtpm_proxy_work() sets STATE_REGISTERED_FLAG without buf_lock after
   tpm_chip_register() succeeds.
3. vtpm_proxy_fops_undo_open() writes back the old value with
   STATE_OPENED_FLAG cleared, losing STATE_REGISTERED_FLAG.
4. vtpm_proxy_delete_device() skips tpm_chip_unregister().

Use set_bit() and clear_bit() for all writers and test_bit() for
readers.

Fixes: c4484f791c94 ("tpm: vtpm_proxy: conditionally call tpm_chip_unregister")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 50 +++++++++++++++++--------------
 1 file changed, 27 insertions(+), 23 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index b81fd2a537df..106d2384f8cf 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -11,6 +11,7 @@
  */
 
 #include <linux/types.h>
+#include <linux/bitops.h>
 #include <linux/spinlock.h>
 #include <linux/uaccess.h>
 #include <linux/wait.h>
@@ -25,6 +26,13 @@
 
 #define VTPM_PROXY_REQ_COMPLETE_FLAG  BIT(0)
 
+enum {
+	STATE_OPENED_FLAG,
+	STATE_WAIT_RESPONSE_FLAG,
+	STATE_REGISTERED_FLAG,
+	STATE_DRIVER_COMMAND,		/* sending a driver specific command */
+};
+
 struct proxy_dev {
 	struct tpm_chip *chip;
 
@@ -34,11 +42,7 @@ struct proxy_dev {
 
 	struct mutex buf_lock;       /* protect buffer and flags */
 
-	long state;                  /* internal state */
-#define STATE_OPENED_FLAG        BIT(0)
-#define STATE_WAIT_RESPONSE_FLAG BIT(1)  /* waiting for emulator response */
-#define STATE_REGISTERED_FLAG	 BIT(2)
-#define STATE_DRIVER_COMMAND     BIT(3)  /* sending a driver specific command */
+	unsigned long state;
 
 	size_t req_len;              /* length of queued TPM request */
 	size_t resp_len;             /* length of queued TPM response */
@@ -78,13 +82,13 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 
 	sig = wait_event_interruptible(proxy_dev->wq,
 		proxy_dev->req_len != 0 ||
-		!(proxy_dev->state & STATE_OPENED_FLAG));
+		!test_bit(STATE_OPENED_FLAG, &proxy_dev->state));
 	if (sig)
 		return -EINTR;
 
 	mutex_lock(&proxy_dev->buf_lock);
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EPIPE;
 	}
@@ -103,7 +107,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	proxy_dev->req_len = 0;
 
 	if (!rc)
-		proxy_dev->state |= STATE_WAIT_RESPONSE_FLAG;
+		set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -131,18 +135,18 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 
 	mutex_lock(&proxy_dev->buf_lock);
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EPIPE;
 	}
 
 	if (count > sizeof(proxy_dev->buffer) ||
-	    !(proxy_dev->state & STATE_WAIT_RESPONSE_FLAG)) {
+	    !test_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EIO;
 	}
 
-	proxy_dev->state &= ~STATE_WAIT_RESPONSE_FLAG;
+	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	proxy_dev->req_len = 0;
 
@@ -182,7 +186,7 @@ static __poll_t vtpm_proxy_fops_poll(struct file *filp, poll_table *wait)
 	if (proxy_dev->req_len)
 		ret |= EPOLLIN | EPOLLRDNORM;
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG))
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state))
 		ret |= EPOLLHUP;
 
 	mutex_unlock(&proxy_dev->buf_lock);
@@ -201,7 +205,7 @@ static void vtpm_proxy_fops_open(struct file *filp)
 {
 	struct proxy_dev *proxy_dev = filp->private_data;
 
-	proxy_dev->state |= STATE_OPENED_FLAG;
+	set_bit(STATE_OPENED_FLAG, &proxy_dev->state);
 }
 
 /**
@@ -214,7 +218,7 @@ static void vtpm_proxy_fops_undo_open(struct proxy_dev *proxy_dev)
 {
 	mutex_lock(&proxy_dev->buf_lock);
 
-	proxy_dev->state &= ~STATE_OPENED_FLAG;
+	clear_bit(STATE_OPENED_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -271,7 +275,7 @@ static int vtpm_proxy_tpm_op_recv(struct tpm_chip *chip, u8 *buf, size_t count)
 	/* process gone ? */
 	mutex_lock(&proxy_dev->buf_lock);
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EPIPE;
 	}
@@ -339,13 +343,13 @@ static int vtpm_proxy_tpm_op_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
 		return -EIO;
 	}
 
-	if (!(proxy_dev->state & STATE_DRIVER_COMMAND) &&
+	if (!test_bit(STATE_DRIVER_COMMAND, &proxy_dev->state) &&
 	    vtpm_proxy_is_driver_command(chip, buf, count))
 		return -EFAULT;
 
 	mutex_lock(&proxy_dev->buf_lock);
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EPIPE;
 	}
@@ -355,7 +359,7 @@ static int vtpm_proxy_tpm_op_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
 	proxy_dev->req_len = count;
 	memcpy(proxy_dev->buffer, buf, count);
 
-	proxy_dev->state &= ~STATE_WAIT_RESPONSE_FLAG;
+	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -386,7 +390,7 @@ static bool vtpm_proxy_tpm_req_canceled(struct tpm_chip  *chip, u8 status)
 
 	mutex_lock(&proxy_dev->buf_lock);
 
-	ret = !(proxy_dev->state & STATE_OPENED_FLAG);
+	ret = !test_bit(STATE_OPENED_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -411,11 +415,11 @@ static int vtpm_proxy_request_locality(struct tpm_chip *chip, int locality)
 
 	tpm_buf_append_u8(buf, locality);
 
-	proxy_dev->state |= STATE_DRIVER_COMMAND;
+	set_bit(STATE_DRIVER_COMMAND, &proxy_dev->state);
 
 	rc = tpm_transmit_cmd(chip, buf, 0, "attempting to set locality");
 
-	proxy_dev->state &= ~STATE_DRIVER_COMMAND;
+	clear_bit(STATE_DRIVER_COMMAND, &proxy_dev->state);
 
 	if (rc < 0)
 		return rc;
@@ -455,7 +459,7 @@ static void vtpm_proxy_work(struct work_struct *work)
 	if (rc)
 		vtpm_proxy_fops_undo_open(proxy_dev);
 	else
-		proxy_dev->state |= STATE_REGISTERED_FLAG;
+		set_bit(STATE_REGISTERED_FLAG, &proxy_dev->state);
 }
 
 /*
@@ -596,7 +600,7 @@ static void vtpm_proxy_delete_device(struct proxy_dev *proxy_dev)
 	 */
 	vtpm_proxy_fops_undo_open(proxy_dev);
 
-	if (proxy_dev->state & STATE_REGISTERED_FLAG)
+	if (test_bit(STATE_REGISTERED_FLAG, &proxy_dev->state))
 		tpm_chip_unregister(proxy_dev->chip);
 
 	vtpm_proxy_delete_proxy_dev(proxy_dev);
-- 
2.47.3

