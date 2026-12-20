Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785211;
	b=JmqYut2/s6cogOh0QarygS6U9CUJy5BVaYJSQK7miacBhvYOvwvptiMpPKBYd0X+OXLR
	 3wKN6lCIgQn9VxIRsIANnMsqHJ9FSTojf2uhovamtrUXJxVhBav7vMyqJ6Avm4cCjUc60
	 XEk5Pc3NSZkxTFTf1Ogc2+FHkmLRYSu+Kw5OStN7hFD6KSWnc5kudfZKmyAYaAlKdkB0D
	 c0WzUUrMzNwTHy4mmZH4Q7aD0AJSj6CdcTneKviZSJ3YV24QYBtzh2uQOHvjHxfPql6Fp
	 7O1mz7nO0j0VdZ7RX60nu5++eeauRiOVn3Gp37LHXK/cg2rz04kcwhqmMr4Iep+VVnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IxBPHfIWBnyd7kVlxRSSgJXG3v7OV/FNDXp63cj3248=;
	b=bdSDcA9awKe8npUQNvvGJCJz8wV5O27+r4PIAnl21ximtSCodKV2bXM0l07gvwUOAlWF
	 E+5uDFqtPGI5mnevbVEC7OZepqZLs2qcm9NvijHC4sMPRadPHmSZV/BbbibGXLjnAhfeb
	 5IjDhoP7x3UIYyb37u0y+moAf1G4z53MpeB7axW+V/A90A1w7RfHi6+Nl3JmUn0tvKphl
	 XioNQeBt3w1gIcASbOW7kJPiMNq/AQcClMWJxAq9PwU1PrMH+GZ/7iKlDFLbk+Z2GKh//
	 p5KuJSxnhIBgUr2yrT2zVrp57IXmt3h/G6/nBKlr0QZ0rbjafB9A67jyI9xzd2V+sqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O56cFimj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5805E606A325
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 16:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O56cFimj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8CEA11F000D9;
	Sun, 20 Dec 2026 16:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785211;
	bh=IxBPHfIWBnyd7kVlxRSSgJXG3v7OV/FNDXp63cj3248=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O56cFimjmX3PRdkDBp4NFSEaJXyOPgkVFz6wvlzr7xQH45osCa/Ln5MB+vdqY9+sz
	 eLUA/JzDFTTtp2b4z9iEEowNNMmZGWA0icwMgzXuJ24JWeY6LcHexFVtsVAoZWJIia
	 /hWA5lowEi/ErRfEAbvVm5jxIzIV6wPv6hzAsACVXBXmFywxyfElUtARdWRixKtoZV
	 +tkfluasG1EjriwrMm9Ptq+UtLL8tbAE2Kiim566PB2aNh3W5/pkYMTz17Az3PJZdF
	 sYYZ2amGa799YjJLuK41ayiQmI4fN36jwN/i8agfFA8sNSdJrcX4MfcSby9Mpn5gpn
	 bSHG88A+4R/gg==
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
Subject: [PATCH v2 4/8] tpm: vtpm_proxy: Gate EPOLLOUT on STATE_WAIT_RESPONSE_FLAG
Date: Sun, 20 Dec 2026 18:45:46 +0200
Message-ID: <20261220164551.1836126-5-jarkko@kernel.org>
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

vtpm_proxy_fops_poll() always reports EPOLLOUT, even when the next
write() cannot succeed:

1. Before read() consumes a request, vtpm_proxy_fops_write() returns
   -EIO because STATE_WAIT_RESPONSE_FLAG is clear.
2. After vtpm_proxy_fops_undo_open() clears STATE_OPENED_FLAG,
   vtpm_proxy_fops_write() returns -EPIPE.

Corrective actions:

1. Report EPOLLOUT | EPOLLWRNORM only while STATE_WAIT_RESPONSE_FLAG
   is set. Wake pollers with both bits when vtpm_proxy_fops_read()
   sets the flag so that callers waiting only for POLLWRNORM wake up.
2. Return EPOLLHUP | EPOLLERR when STATE_OPENED_FLAG is clear.
   select() checks EPOLLERR but not EPOLLHUP for writefds. Without
   EPOLLERR, a caller waiting only for write access can sleep forever
   if tpm_chip_register() fails.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index b67386cdd696..98072f1e38a4 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -120,6 +120,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
+	wake_up_interruptible_poll(&proxy_dev->wq, EPOLLOUT | EPOLLWRNORM);
 
 	return len;
 }
@@ -185,23 +186,18 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 static __poll_t vtpm_proxy_fops_poll(struct file *filp, poll_table *wait)
 {
 	struct proxy_dev *proxy_dev = filp->private_data;
-	__poll_t ret;
 
 	poll_wait(filp, &proxy_dev->wq, wait);
 
-	ret = EPOLLOUT;
-
-	mutex_lock(&proxy_dev->buf_lock);
-
-	if (proxy_dev->req_len)
-		ret |= EPOLLIN | EPOLLRDNORM;
-
+	guard(mutex)(&proxy_dev->buf_lock);
 	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state))
-		ret |= EPOLLHUP;
-
-	mutex_unlock(&proxy_dev->buf_lock);
+		return EPOLLHUP | EPOLLERR;
+	if (proxy_dev->req_len)
+		return EPOLLIN | EPOLLRDNORM;
+	if (test_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state))
+		return EPOLLOUT | EPOLLWRNORM;
 
-	return ret;
+	return 0;
 }
 
 /*
-- 
2.47.3

