Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785203;
	b=I4PmByIy+soRv9oibzXpciMJOajR8PqCJ+9VbOyYT6wcaTu3s+zyT0wHRaYBjTwhiv2P
	 I4cTV298FRYo+yNXJ/aTvEfBaXwaatlFadtw/ds9EDyH7dAKZiLePBioxMAwmlqlsuXnT
	 AFXhmzow/AnfpQx+Rk1CIF4bmJaksuEb8Ib4JN2/QIKF7cWFM1o1hC1IpOaTgrxr04qam
	 yIID6pHtZFGUYxrOaFTCw25m/FE4meHc4VB0O0bCTKj68VRSsk9DVaTM87jQZS88a+Z0E
	 ftz4grfQ48ql+ucYLCx14QHueIcM9Isxsx0k6+200LCaHBccH/GUQjjFiVExZ5X9U2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cWN2kyQIj35NS+5tTMgB+DA+dT+G1ao53HxHlhDs7eQ=;
	b=tvVH7xYR2aWd1MkKsqxI3or+EWLbGwQEpam+XqpkjHg6Kbl5KFG49C3O3g1DTYp6o3qz
	 H2ndwhFmONZFZsWrFb4hYq7E3GMYBGSRusTRVVcgl0PIJGW1kT16CbGhK4PkjXW/GIw65
	 rXqEVp5z1zZxHU75t9Bw9+ya3e9YG/KI7AdzPy2DZ8fujMyGLi38hYjcC/S8SCMvX6i/p
	 oQdR4no3DMzKuS5uJQf7pVeQujvLTv/+hUXzf5sffYNhzzfa/Ei+V7184eySjbuBRAURW
	 Ooavg0yL/JwJZqRX3e4Ix2xgSHz3RtVYud6cJ07Apyl4m5BYt/IyPUgRPAVFHaG33Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eC6edEyQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4F9A4606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 16:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eC6edEyQ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8204C1F000D9;
	Sun, 20 Dec 2026 16:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785203;
	bh=cWN2kyQIj35NS+5tTMgB+DA+dT+G1ao53HxHlhDs7eQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eC6edEyQ8ohiYy5iN+B3p3fbVC4rADKTkDUyoxp5zErR+phqM3ULa6RGQJmx/7znV
	 y0o1GQLXCJmE+Gb8zoLMk9YSsGNG4PqbKyQiLbRblvtv2QcQViLxj3t6NVUG7mMA67
	 IeMaV47WItXycKy3W1sj8b04xTluBINRv9YZ9kzgH06gM9SJ0MTAIo/4hoABgEhV32
	 IzMW5aSQzEMhlXkLPlW6LkL3IBH4kTpmU8xNoy24OLE6EoaNrzYertw1Cp19Cn0WHq
	 sEPkS4KzvRhijSFzFknn8r/t5cmIIKxZliazkPHojzVVWofGH2YorF7p4KpFy+LU+w
	 Pf4QLrpe1uT0g==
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
Subject: [PATCH v2 2/8] tpm: vtpm_proxy: Allow /dev/vtpmx after -EFAULT
Date: Sun, 20 Dec 2026 18:45:44 +0200
Message-ID: <20261220164551.1836126-3-jarkko@kernel.org>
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

