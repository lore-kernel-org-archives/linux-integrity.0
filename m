Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788684;
	b=bgo09+z34GD4h0b6oGbh03XCUoGGPc7NYKuJ0oYAY47nAoDvUQXiXEDfrCuUbCA2h9xm
	 s1dF4y350Ps+aOEt86Jy7owctaOWNcMwfvMG/YYGU1xunA0NPvDdv5BSauf9lwPEJEKb2
	 GtNknCujBvOZsWfHzZ0m3RBx9Qj3Y6ovg0CTGCTY6bB8qWzfebTKSBffjuEs5yirbTFg9
	 BMRUoFwuKO/8L9/2qifDZWwAhsZ24tAx0l7AYld/CeiEVqlHD+TAXt/DSxHUEyxHqGNEm
	 rExVH3KYaABLEgQO+VHXFNWYlkUsk4Bz9mrX3Mpr7TD9Vg7/Yl4Awz77mKIobOoma0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IxBPHfIWBnyd7kVlxRSSgJXG3v7OV/FNDXp63cj3248=;
	b=KGD3ofj1YfTcoorfA6bys+/8U8ca8/MGffoUq0b+WSpxFLY92+WLDV4mNLfnvxmSu13t
	 mnSrFiJYOwbiB0tW5P06CBmkbUmfg+xLAVdvf77wLtZ5KULkTbFERnkefTrYgPwJ8v0L7
	 NndgaDldD9Emz1exKV2wAtB+/Vhs4ezjq0CRBKsBcZLC2V5gq0XP4e7M8ADXE3RAviqII
	 KL+LdYwB1R/DFv/lc0b2wi3K6MZNkRCbggQdOIHlGg1T0BNrF1MjOvOd57o3oQf0wxHha
	 zROJILXMXr6/6ZrzZEdsDZyiQ3DSMzIFp5FUh4fmjHSku/oA/exC3THI0uny9W4rYKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTqekA8P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2CC92606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 17:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTqekA8P
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 80B5C1F000DB;
	Sun, 20 Dec 2026 17:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797788684;
	bh=IxBPHfIWBnyd7kVlxRSSgJXG3v7OV/FNDXp63cj3248=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HTqekA8PPZzaeWpkBZ03PIMITGOzIgJChCBu/o+qgowrT776JAAZWGJmlcG6u8dZx
	 CGgQxadf646QHZUmZbCVvy96ovrVhIN9oGWiIr/fZy1nRyQ8FhTHuwVOoPXqPqgqu+
	 uO1TuJEH0OolYQpjfgroObYVYMWRaL7cRX1sGvh7LS1ol0ZQhRAK33hkMN6janj4jN
	 cDNrF4Fawo+7Akr+pKGDcdO+dgxFuINQb9byzxsmxzdwi8XDwH7dCXS+tT5eGAjOf+
	 1Fb00WBYCm1VHGFKj2ZPV+nrs4O+EnDGyNNs/mYv9F/usx7XrF2GNVHRx/Co8/ePt9
	 zBFtdF+gfI02A==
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
Subject: [PATCH v3 4/8] tpm: vtpm_proxy: Gate EPOLLOUT on STATE_WAIT_RESPONSE_FLAG
Date: Sun, 20 Dec 2026 19:44:02 +0200
Message-ID: <20261220174406.2545901-5-jarkko@kernel.org>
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

