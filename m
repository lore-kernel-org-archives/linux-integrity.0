Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894246;
	b=mSdEnky5szRUaCpEaejkVzN+3aqHX4WwgfF4V/7eUQa4VJ17ExZQU2TU35NkvboSyHSQ
	 6xD1+lcvsr38x9ieXWU/wSa+c3Wj08BZDfAYuT0UAOYWpZGMpaOZrP1s5PaUR7vaqm5hM
	 ahpr3MVZn4hE3CSaWVm0/5KY31HywwkUXy4LqH3/bOfEzTyatm6IFqKYQ9yuPmO6O8c1G
	 gwj7uEme6YN9YR+aNkFRH8+IWL+6CYssh6pReAoA3zk2o7B6XWTBp1tMQxQPpzUnewNjo
	 M5/xF+KfUGHp4O/VyTmxidf+W2Gkk0TWMez9jlcGClMkl5IAasH07eXKcDcN+EDDyVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oZpxAbxggZx0V/p7K3zum11myDq7p66cEksDfFz0MNI=;
	b=GuehpTl0k9kklzo6FLIiH3bY1NtoaIMfgCeUCZawX529ZNPLcYJUBLRAOgJxoLYb9RmI
	 RSGIUcKfHrt5DoLglZko+PyYa78fRPWYf6LrIlLiha2kGCVu0UYyGxnFTPPtUKvJMOCM0
	 yUPFw26Pvs7c8l5YUx0N7iApCEgBpEj8PTflnY4RrY1DTK9lE4pcndviAouGIkcQkJnTw
	 Sul4ejJvqE1rgc3cFAzENJOoC9127p9RIbR7DCBs3VmiN51yImDjeSfWtXsn4/J7A7CsO
	 EiMGM2DPPA1srfbEtRAECwwA2s4uleAnuK60KcBF670YPxHuuVYObLXcdiJybRGL1Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVVr9RZZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BA237606A683;
	Sat,  2 Jan 2027 12:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVVr9RZZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CF9B11F000D2;
	Sat,  2 Jan 2027 12:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894246;
	bh=oZpxAbxggZx0V/p7K3zum11myDq7p66cEksDfFz0MNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kVVr9RZZ2SCIOVxF5CbEm1IwRnDvxJBgCoT1Z1f62NzYAkx2IMS4Nce3rXZNcLIK8
	 jwMhvJ7t1qm8uyDtZSFJL9MJeWo2H6oZgRcg1Sc+iN0Oo/OaYUusCwgQbLImsBVzYv
	 kELTPpPB0bCGHSgyQhhTJ31T6Jxxcrfj+k5RbcbNQTAjIu3o5N91ZOVnaeVDbexbkZ
	 7ueVsr7xsPWdWQo6m33GCDqmyCjZNGMG9kDd8W9KU0KRgtRKaoEf9/OPdzZNL4NUtd
	 B+0P5j72Jd6dBh1OUrUB7FqcBIhh0r4fpcz2x04lS5Gvn5IoJBDo8mHqHIdP7fNol/
	 WsW878drjJT7Q==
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
Subject: [PATCH v6 02/10] tpm: vtpm_proxy: Allow retrying [vtpms] I/O after -EFAULT
Date: Sat,  2 Jan 2027 14:50:19 +0200
Message-ID: <20270102125027.2306243-3-jarkko@kernel.org>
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

VTPM_PROXY_IOC_NEW_DEV returns a file descriptor for the anonymous file
[vtpms], which the emulator uses to read requests and write responses. A
failed copy prevents the emulator from retrying the same request:

1. vtpm_proxy_fops_read() discards the request on -EFAULT.
2. vtpm_proxy_fops_write() rejects the next write() with -EIO.

Fix:

1. Keep proxy_dev->buffer and proxy_dev->req_len intact if copy_to_user()
   fails.
2. Keep STATE_WAIT_RESPONSE_FLAG set if copy_from_user() fails or count
   is zero.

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

