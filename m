Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782123;
	b=AqZMSd9DrFAio9CmMuRM5MCS4JMp1IUa7JnaOw+g7uIjmIVIoPKTHN6QOcnMaw36ZnMs
	 52M51Lz2e+oorWrXe+J3jJgd3RCQdbbhgx6yMjN21r9fMqoGqqmlYoZ13ESqRdwujLq/q
	 ju+EN2wrld9QSP1G95uvvGyRf9hRjvmXOwAce+jz80LfFBUpC5EGOJWz0WnpQ4G7les5V
	 FbyiNT9GH6b3B9WasjOqHbTEmfsao68OFat8EoT1Z6Mk4Mv4Kjpu4a0BKvqFteX2xsZGJ
	 c5RTjnRcagJR8t9EY0Tqskk/AvXu4fIkWY4Tu9C2NDKdkfL3DjoUkDG0oK3KMZwj2Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=feP4dNqIJ7lRkeUq4bNR0LUlWqlc+0EiT+yyDPICm7Y=;
	b=eMTOV51fuwYe4VKxcsYFZMstXaxUcpIRjfEmpxuwd/vO2Sk5oYpTjNNra1SiOeyWCwo0
	 rPPGrTIIPOActxh939nGlRorbr+NxWYnHyUhysbHBtaqIsmbRf1/EQjW1NCF7xAdF8I0H
	 sQTOoAnA3dV4Limi1GkGiiRnNy5zrziWbnQOgFld832FS0IgjnfKbliSf3FXA9q8662np
	 vBOgQYUf/lKJY1eE9lHnQ12YDQ+hsJzdX0jWf0PzbSeM6mY55lbjqFRr7IhB8AFWNuWxB
	 QRuunN9zFhjsuaMuiAQ7vdViICtYt38diMaEBf2RLLnidX8GBfOTpwLvS9p1y+dGPRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JovhzXx9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B4537606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 15:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JovhzXx9
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B6E881F000DE;
	Sun, 20 Dec 2026 15:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782123;
	bh=feP4dNqIJ7lRkeUq4bNR0LUlWqlc+0EiT+yyDPICm7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JovhzXx9eJYgc0EAU5zHdjoL26476XEOCk19odslwCgiLCnlvi4ng+a9H8xK3mgh/
	 l+Ffab1YRZ477rOVAJCUunGUYH6Z9P+CdEJpmBY3dSifXotBQTTf78FNdW/i4uKIoU
	 ZpCz3PgNo0hWc5M90aktpk7Bef97QzoEFEEi1Q3Qx2XCvMAc7RDiKxyCHlA1QkZnH1
	 VFOgWa1XGf7I70tBAPW6lh/nhNy/4EbVDaEuexmI0qR1oBo32nTKgK+HpSRoG9Tv7A
	 7h4Cu2tYDYDQmTHujoqJff1yKAN7IkOmtpYjNuBTlNpbAToUbOaE+QZmgOSBC+9Cmu
	 jVGkCnGq36SJA==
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
Subject: [PATCH 4/8] tpm: vtpm_proxy: Gate EPOLLOUT on STATE_WAIT_RESPONSE_FLAG
Date: Sun, 20 Dec 2026 17:54:53 +0200
Message-ID: <20261220155457.1497298-5-jarkko@kernel.org>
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

vtpm_proxy_fops_poll() always reports EPOLLOUT, even when the next
write() cannot succeed:

1. Before read() consumes a request, vtpm_proxy_fops_write() returns
   -EIO because STATE_WAIT_RESPONSE_FLAG is clear.
2. After vtpm_proxy_fops_undo_open() clears STATE_OPENED_FLAG,
   vtpm_proxy_fops_write() returns -EPIPE.

Corrective actions:

1. Report EPOLLOUT only while STATE_WAIT_RESPONSE_FLAG is set. Wake
   pollers when vtpm_proxy_fops_read() sets the flag.
2. Return only EPOLLHUP if STATE_OPENED_FLAG is clear.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index b67386cdd696..3a0fa87bf1fc 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -120,6 +120,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
+	wake_up_interruptible_poll(&proxy_dev->wq, EPOLLOUT);
 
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
+		return EPOLLHUP;
+	if (proxy_dev->req_len)
+		return EPOLLIN | EPOLLRDNORM;
+	if (test_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state))
+		return EPOLLOUT;
 
-	return ret;
+	return 0;
 }
 
 /*
-- 
2.47.3

