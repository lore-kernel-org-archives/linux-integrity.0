Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788676;
	b=Cmj4XX2Uaw8QEzefiPxh/a1pPpVfSN+XvkVFtd/yTdzt6sC6+Z81qU7pOdjpIQX4d9uH
	 1cSV/Ma90NRaMFQMLU+nFDrTFZhgBGsnX3k+iruZz3/cxvGJEpsNiEeDaXmJRQL3gudno
	 pHCjeagIp7txTw3aob7y119T75CG+0fxrjiPmGQfnuJ1NFLBoOy51kGQshxU0YNCZxq6Q
	 rWA7lrQb9x1ecuCvkoFzJ9Wuv4FycgHh83AV+jiuX5lY75TUqLFXrhPKZNQgjt1ocn7W4
	 lgoYtv99yI1D21PxAp1tAz1KyNWrEESmGuqqIAmz4QWk8P4BTy7FWvBkgq3wBCx06mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cWN2kyQIj35NS+5tTMgB+DA+dT+G1ao53HxHlhDs7eQ=;
	b=qhV6rzgImW8vYHulelwnE85OXBmIe0sp/apgn81IJaOAcKJduphhcx6gjD5cduH6wcXa
	 8z8uSIRgD/QPRm4tVoySMsmXDcsLGoOEsbHGPmEAbd6szQvMhfdqeErvuAvf43+PLlSPG
	 ockj2XJ7iURM9hBo4eRIZdH2MSressFrMlhnqpX1yOYazRBCnw0fDwe813SrfU3NrWs+U
	 fC0o04ZVXDPU3V25x+/S5Z9K90O3iRaDdS6dYzdz/JywiRYBM6NvDClD21GQthG2lFUR9
	 fXO1G2xj8JaPnqhutEC5bxoL9FFBGyQHcVOlRquAubiJI48kguvYLPwOIkfyl1iXZTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTRdY4dO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A3957606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 17:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTRdY4dO
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8F85C1F000DA;
	Sun, 20 Dec 2026 17:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797788676;
	bh=cWN2kyQIj35NS+5tTMgB+DA+dT+G1ao53HxHlhDs7eQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aTRdY4dOq5Abj7Nj0xhTJEbSOQQmIVVYLKUsnl77UECFQz+e4A0SgbHRAlATl8mJc
	 qzzovcYBtRracP/udViV5yia9xrVJIAfM8qh2kdlwvPcHfamso+5LQQ8I8IAJhtlJ8
	 Nlsu5utnoll+4sdBeNHFNEUDdwnN2/nd7uqQgrgqYF1b/WU7JJp4rsMzUCyalB9qDX
	 0KDqANEDAdwieU8xRvyZ17Hfp1yShMtRTYm1rWV16bTDpGOo27+5KGah/4ewnifWVi
	 h923h0MqgJqwNpbpDKc9vg81xRVmMA5P62Q9UMFRXsd1MTHppZb0RfY4v0IOmoI85u
	 85Ze5Er/UfnvA==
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
Subject: [PATCH v3 2/8] tpm: vtpm_proxy: Allow /dev/vtpmx after -EFAULT
Date: Sun, 20 Dec 2026 19:44:00 +0200
Message-ID: <20261220174406.2545901-3-jarkko@kernel.org>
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

