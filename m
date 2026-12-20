Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782115;
	b=yw52xTtZeJ8jBYnt35jIoxPZvO4I5v/qZcneThjceFquPRWoIyH58d7sHaqdhvRI4m2O
	 crmbiAHXP+s5E0XRWZ7GCK4MxyZCKTbK74QwljSutjwzImVYdS6W3TTnQKdjKaToGQUq6
	 g11LGUH+7p1y8jggwBZ4HU36S4QMj3DuaAJCUUrZyBZ/5wAMD1R5hwIvjDhR+PYZ4WTkU
	 HffTib1hnDkKgEQ3j+DL5cRG1E3/sq2xutrT4kWbsyXqZkXH+TUC40OGH1Qi+XQZZdEUh
	 amVKBHujhCGNszHmIsV+keVuFWY4rNTdcG0fXH1sMUv0sqhlTuUAVdk9WArQmlM4+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782115;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cWN2kyQIj35NS+5tTMgB+DA+dT+G1ao53HxHlhDs7eQ=;
	b=UR6PNnVWqTT8y/rJYZBelJBYBiYk+3sSpVOZuNJoic95EvrjwwwOqEv7UFxADt1vxQPv
	 34UCkxWnXlYsw6N6DNdf/uYU4Wzxx8emNrt3oSWCDUiFAE1UX/f9JKlpfYMgAOwzftMkA
	 eMqPe+m6QxSA6uGCO4VbDYLx/11d+4/w8MQ+bx6a+1U88VNtGVdhXX1CG/8vuWQS3x4u+
	 KK7VlDstW7R6SA3OGlRCgF8u491t3MGbCbk5PkPD4i/VAGIHau71x2fy59HeH0c4wL6rQ
	 GHmCARdLPiMgxkmztG3RiN/SU6vwrYUx7cO2M4wtDWOcBo9PCQC68dp40GYrOYV9fsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DECs3uPT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BB27E606A335
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 15:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DECs3uPT
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 186771F000DE;
	Sun, 20 Dec 2026 15:55:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782115;
	bh=cWN2kyQIj35NS+5tTMgB+DA+dT+G1ao53HxHlhDs7eQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DECs3uPT4C3Bk9CjpId+gy3ueRHdQ7kUBQ3xxm4gK+YwfBHDJOI1KYL+YPBtboFcD
	 nyo4+k5pKbUwTC5GkYgmhVly0uIDKtyZ3hrSwk6h6S5pNUcRhJs0Jm0pRcKx0TKg5/
	 JZ8uDeF4O4aTHmvNjfjqJ61vTLfv/4qPilOvz9ADUmGY3owfrDZL2LNAl/zk3t42f+
	 Z1SwDKyVuTotpSX3XUicgkxGY1q4NV2FQnm7Sm6wyy1JyQgjla7obEIIFMOetWi2bX
	 MvdBiyp+e1m2bseb3Y7O+eP9OSqsEFbWaW2kxOtVQf1HTR5wuK4vQkzS6DQNZVNOZ9
	 /AC//Byh+B5HA==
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
Subject: [PATCH 2/8] tpm: vtpm_proxy: Allow /dev/vtpmx after -EFAULT
Date: Sun, 20 Dec 2026 17:54:51 +0200
Message-ID: <20261220155457.1497298-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220155457.1497298-1-jarkko@kernel.org>
References: <20261220155457.1497298-1-jarkko@kernel.org>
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

A failed copy prevents the /dev/vtpmx end point from retrying the same
request:

1. vtpm_proxy_fops_read() discards the request on -EFAULT.
2. vtpm_proxy_fops_write() rejects the next write() with -EIO.

Corrective actions:

1. STATE_WAIT_RESPONSE_FLAG set if copy_from_user() fails or count is zero.
2. Keep proxy_dev->buffer and proxy_dev->req_len intact if copy_to_user()
   fails.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index 106d2384f8cf..66fd723ea529 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -78,7 +78,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 {
 	struct proxy_dev *proxy_dev = filp->private_data;
 	size_t len;
-	int sig, rc;
+	int sig;
 
 	sig = wait_event_interruptible(proxy_dev->wq,
 		proxy_dev->req_len != 0 ||
@@ -102,18 +102,17 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 		return -EIO;
 	}
 
-	rc = copy_to_user(buf, proxy_dev->buffer, len);
+	if (copy_to_user(buf, proxy_dev->buffer, len)) {
+		mutex_unlock(&proxy_dev->buf_lock);
+		return -EFAULT;
+	}
+
 	memset(proxy_dev->buffer, 0, len);
 	proxy_dev->req_len = 0;
-
-	if (!rc)
-		set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
+	set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
-	if (rc)
-		return -EFAULT;
-
 	return len;
 }
 
@@ -146,15 +145,18 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 		return -EIO;
 	}
 
-	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
-
-	proxy_dev->req_len = 0;
+	if (!count) {
+		mutex_unlock(&proxy_dev->buf_lock);
+		return 0;
+	}
 
 	if (copy_from_user(proxy_dev->buffer, buf, count)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EFAULT;
 	}
 
+	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
+	proxy_dev->req_len = 0;
 	proxy_dev->resp_len = count;
 
 	mutex_unlock(&proxy_dev->buf_lock);
-- 
2.47.3

