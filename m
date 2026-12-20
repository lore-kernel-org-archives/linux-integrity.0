Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785207;
	b=gl7eFqEacA3zn013CR/BeYp1Qbb/fZ3BuovTaC6kGhoOpHH3pAiIAGV9yjXFABlAUfci
	 JSWH6gslCduXDeOaf1bDkjTY6YWN47+SUadgPu4aaolSK+d9f9uFbRxwTPtFUKyVwMxL3
	 c7wTIwwP3LliQs/0NvT3Bo0AX3RtQJF4L74fdupOIIgvaJmDoToy1wGEdq2ALoiSvMfQu
	 A3uaYvo4xE7AZMJ2Qin/i2sh5wwmqyWjZaUwRXy7IG/VMW4dkX7wHIz5X+H+/zQg3L0xQ
	 YATR2YB9AsERmJIKpZtoyddK2B5vEIOaWAzQSwzfUrSTT8tFh3TPkP9Dgz0GcbDKkpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XkpPDPBBHbawXC8nVmG78Rea6jnclPxK5cIm0Ud2+sc=;
	b=0pTdv/RIWhTdPJNxuFXb5cRKqPmGnjBalDf83HuGD2fzoeh3w8bhwCUwhJVDJup2yFx2
	 Ur/NPtV82kfzeRN2a9vHwmdwEZ5PTRMNz/Amm7dF3iEOns9I/1Hay+DD3B8tmgYNfullw
	 U15N6SCH2M0DfDUhSdJyWdpq+J/go3iATcWvQgiMVEJyqXvARC1LAnHIADKzm8fYHyOWh
	 KJXtHw7w8zJF5Pp9EAMBJ75DVpe4dCGcXZoPCekD54l7wBVlF1HE1+9USFwQMaMXwjJz4
	 X2QcKcXEiXVfuVXUs2XKRpxYPMMtyvOGWKfynl8RkG8bjYHxRLY4lSvOa4Wqp6mj2bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlTPP+FV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 263C6606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 16:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlTPP+FV
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 79A071F000D9;
	Sun, 20 Dec 2026 16:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785207;
	bh=XkpPDPBBHbawXC8nVmG78Rea6jnclPxK5cIm0Ud2+sc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OlTPP+FV7YcC/vr1tYvGamCinaydEFVx03OePfIyJQylSRELgPXPJHn6RgA5NFiw+
	 1CMuPXZ2GXbEVSUpwZdafnlDRiaHXOSdpY0Ch8K/AnEXqoabfokQWAjL9qRITMVV3y
	 iWyxfpgM++o9oR6mOH13w/6iE0218ZooSRfOsrS+g1EdhxOHr5OVLTxVTdefCs8fZW
	 8lzVAseIDro4VrwkBgAGW2rqWWvb2G02grtb0xnwlfL06hGWX2IW4Fq1ygk8IedkAy
	 SwSGaCtAkgDVZQelmPEOmi5yrVBIqoQJw7sHpYKcMjMT4y35gPpAGjW3s+Nnp2oZP9
	 RaxMcL+d86rtA==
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
Subject: [PATCH v2 3/8] tpm: vtpm_proxy: Honor O_NONBLOCK in vtpm_proxy_fops_read()
Date: Sun, 20 Dec 2026 18:45:45 +0200
Message-ID: <20261220164551.1836126-4-jarkko@kernel.org>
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

vtpm_proxy_fops_read() waits for proxy_dev->req_len to become nonzero
before taking proxy_dev->buf_lock. This causes two problems:

1. With O_NONBLOCK set, read() sleeps instead of returning -EAGAIN.
2. If two readers wake up for the same request, the first reader
   clears proxy_dev->req_len. The second reader returns zero as if
   it had reached EOF.

Corrective actions:

1. Check proxy_dev->req_len under proxy_dev->buf_lock and return
   -EAGAIN if no request is queued and O_NONBLOCK is set.
2. For a blocking read, drop the lock before waiting and recheck
   proxy_dev->req_len under the lock after each wakeup.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 34 +++++++++++++++++++------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index 66fd723ea529..b67386cdd696 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -80,21 +80,29 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	size_t len;
 	int sig;
 
-	sig = wait_event_interruptible(proxy_dev->wq,
-		proxy_dev->req_len != 0 ||
-		!test_bit(STATE_OPENED_FLAG, &proxy_dev->state));
-	if (sig)
-		return -EINTR;
+	for (;;) {
+		mutex_lock(&proxy_dev->buf_lock);
 
-	mutex_lock(&proxy_dev->buf_lock);
+		if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
+			mutex_unlock(&proxy_dev->buf_lock);
+			return -EPIPE;
+		}
+
+		len = proxy_dev->req_len;
+		if (len)
+			break;
 
-	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
-		return -EPIPE;
+		if (filp->f_flags & O_NONBLOCK)
+			return -EAGAIN;
+
+		sig = wait_event_interruptible(proxy_dev->wq,
+					       READ_ONCE(proxy_dev->req_len) != 0 ||
+					       !test_bit(STATE_OPENED_FLAG, &proxy_dev->state));
+		if (sig)
+			return -EINTR;
 	}
 
-	len = proxy_dev->req_len;
-
 	if (count < len || len > sizeof(proxy_dev->buffer)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		pr_debug("Invalid size in recv: count=%zd, req_len=%zd\n",
@@ -108,7 +116,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	}
 
 	memset(proxy_dev->buffer, 0, len);
-	proxy_dev->req_len = 0;
+	WRITE_ONCE(proxy_dev->req_len, 0);
 	set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
@@ -156,7 +164,7 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 	}
 
 	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
-	proxy_dev->req_len = 0;
+	WRITE_ONCE(proxy_dev->req_len, 0);
 	proxy_dev->resp_len = count;
 
 	mutex_unlock(&proxy_dev->buf_lock);
@@ -358,8 +366,8 @@ static int vtpm_proxy_tpm_op_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
 
 	proxy_dev->resp_len = 0;
 
-	proxy_dev->req_len = count;
 	memcpy(proxy_dev->buffer, buf, count);
+	WRITE_ONCE(proxy_dev->req_len, count);
 
 	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
-- 
2.47.3

