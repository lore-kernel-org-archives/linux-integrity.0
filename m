Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788680;
	b=iD5JOdJrISfS/CXUUh7e+DPqLc1zAr4llRNrEcpdPBI0oA4evLFp4pW5b1eEeEmz/rSp
	 n3EWQovJTSVAApKEE+qD8n7woyrMjZ5pz2iGA8kBeGBzl1dbH2xtFBaEVFJ1tqmAmiywK
	 3jkpXF+/OO7uDsMA1NiX4RPR7tuoFitZuo40j/6frFHDVMbkq806Xp47N5ER+VsnAWmFa
	 XaRT5KPFB9mzB3Dv7zkgVMAFI7tNHM5u6o7HODGJz0FXt/t66/WrswEn/USZmcHO95hDq
	 2ufd6k4ilADEWbQHGSLZ1bJPZzMjSzT8lETEoSA9wAAh37WwMvonf9UzyJhDjVQkg5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XkpPDPBBHbawXC8nVmG78Rea6jnclPxK5cIm0Ud2+sc=;
	b=VUlkzPw2826m3GTySFQtopuNAjUHYdj7BhsNChnRSWGld2Xz0gCHKS9mejtVH1nl/6tX
	 o8h4g8tixDVKnNDDaq/A6t4rCEnNFSE9ljBd3guOEV9q5iwcIx4yKH5tXzX93hMQSv7+n
	 4R+d/CFk62P3ilqL9kiU3pSHJZPU9ylKQ9bU7Bwp7Bk57wIv+tTMArr7ocETVWHToT8u1
	 2MNN0gmMvXluII21h7Rn/7k5XjV+qOXq4omlcRS9xexTTUnlcxrgIfD/iGCqMUK9c2Vuc
	 LgTJWVKb0BZBTnAasz8zZ5OMDKthhaOlAmDtwhqru6a1jrsfqz5YY+wNg9yJ5G6w0vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRoFyzQt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5477F606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 17:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRoFyzQt
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A37C91F000D9;
	Sun, 20 Dec 2026 17:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797788680;
	bh=XkpPDPBBHbawXC8nVmG78Rea6jnclPxK5cIm0Ud2+sc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NRoFyzQtcJrm4GVFkPEQ6NqY5vSSXvOngjYai0JVDrWQGEKoR1Kspsus70wiE/Qkq
	 7F/0Kel2xBI7LP8JEdZ4O/wOEzYJYtkM6/0QRorrNxVYdH9XlLXZoAu8nauK5caRfN
	 8aMXlMoH5Amg9DnZ9FlGYfwjvBPEygJg8SqbE+6+vq5LAj+aVUwH2rM3Kbc1RCD1D8
	 bzB0FYEK4aFB582PJVMd7/3yPjv9kw95/oIgiQXeHVJmyydRXVBCQn45uSS0OI4gre
	 5lRsxyPzftezejrW0N+P7vid42tSGF/bfKeCR9ZzpcQZda+guozf3kt0svN4WD2N3d
	 PmYhPUWNIYe+g==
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
Subject: [PATCH v3 3/8] tpm: vtpm_proxy: Honor O_NONBLOCK in vtpm_proxy_fops_read()
Date: Sun, 20 Dec 2026 19:44:01 +0200
Message-ID: <20261220174406.2545901-4-jarkko@kernel.org>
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

