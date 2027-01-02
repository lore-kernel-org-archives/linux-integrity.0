Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894254;
	b=0I6JZO5YYx8D0YrH3l7/4zByxWll2BoAAURUJdMj+CjHz8mOqaKLKtHxaPwMCXUKR+6R
	 WRB0F9uUOLzb7cCd5uQwZxFpxl0uCKOHZYtvgI+OKHnfV9tD6QeEGTDhYVzzF8kBHAdS2
	 Vym37O6kxDqmtC2ME6JQhqKjhaMmY2sCuzo1/EQtiRTpji32n1e2gM0k3r8mESAN+jCI/
	 s45DwIuN2oUw4/Uv+56Vb1rUtLY4tDc+CoVGdbx7tQuxkHQ0HlKvQog1AjjyZQZBLNo05
	 0ON6QochRNw7gFBau3xk/j47yMNG5xG0kFfn+44RkmS6FnoDbeouqeD8AfZsCafg/JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i2nkaa/ndNnzcb/KSSyK83qlEHaGwqqgMTAKTVGcY1E=;
	b=r42qqkY90nP3abknJSo6KcCw/RtVXJCG5hoCIiRluloHXXi/US9Ktll2IubQ6Y2myTtD
	 HOqOQ5FHBvIr/Ea6yrcqD6CtJgJ9MS3jOjmYkGzXr50kkgFLRCQ8U6/OYFIBli2RB/dMt
	 7vffk+T0b1/aFcVKb4rdKG0h6Gp0sdpSjZsQQiTW5P/CzeCu3yFIeMFfBp7ZLIQ6xmT48
	 jMkd0luFC7KvBtRbhV64xJ6yA0Ob0Di0BNbrvhkfnZA4ewhGfKyI08Q0su1LSMtVmed+v
	 Wb7PHqCOrbNJHARUI7giD0/hur4Z/PHs2J2Wr4PXO4ksMXmuAaGvSpTTkKoVUd/XsxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OA1OUGQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 757E3606A31F;
	Sat,  2 Jan 2027 12:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OA1OUGQ5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9E39A1F000D0;
	Sat,  2 Jan 2027 12:50:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894254;
	bh=i2nkaa/ndNnzcb/KSSyK83qlEHaGwqqgMTAKTVGcY1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OA1OUGQ5ZsCxQJcZL7AcospGH8oIqzAWnrsHJOKFNNhn6wknUwRoeWWggutDbaDQY
	 KGxFdfhWNIxjotziJSJ1BRC/dHYCdPREoBJKrgz2rep4oDIaiFozr0+o7HSzT8e2mj
	 eCNPwpkb5ntxC55y6fd9uadk6iSL8r9gM6+BfQ8Hr9RcacbSfmMGjaeoJfQXjdR20n
	 TJVzUUyjfcFrL3RODqd0jlh6+pVB+u/xE/nVzsa7Ue9ImGxNKt0md8uQ+oP1fe3OXA
	 sMDwJUpBH/On1VbcCrpOi10mq9/TXQgSKu9rFhe3ihqnA3JEWksAOh4qWCfP7FHNyr
	 NQSE1eynnTj2A==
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
Subject: [PATCH v6 04/10] tpm: vtpm_proxy: Gate EPOLLOUT on STATE_WAIT_RESPONSE_FLAG
Date: Sat,  2 Jan 2027 14:50:21 +0200
Message-ID: <20270102125027.2306243-5-jarkko@kernel.org>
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

vtpm_proxy_fops_poll() always reports EPOLLOUT, even when the next
write() cannot succeed:

1. Before read() consumes a request, vtpm_proxy_fops_write() returns
   -EIO because STATE_WAIT_RESPONSE_FLAG is clear.
2. After vtpm_proxy_fops_undo_open() clears STATE_OPENED_FLAG,
   vtpm_proxy_fops_write() returns -EPIPE.

Fix:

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

