Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885005;
	b=o4Vy/Yz7TM/4xVmPC5YPthD6mjwh+10ZzeyoBEgT2imxPsV/iuu+piTht9oknPeYLkbY
	 VQCQFrh1EibvjNmpZGOHyCGPHRBaEXe2FvAL6HhMOVsyXmHRqpKvL35M/xsU9pDbxV/Sw
	 jQf6MFVL6I5+vXc5hTo8VmbYXIwVDfRHJlgdFrBCt88wxaGhD8xodNrWKgRhf5SX7MpPA
	 OXObCdn5C6c+eTwaMVn6HrRURqPrbt/VTKbe5SsUbVyjYXiKfc25/5kOlF4F7r8IF/Jrw
	 8a5nDYYFgw07C7nB+jzCG0UK3pKb9EwiDAaB5z+ZBIkBioKBO9CQcFLpYs3OXDVYkgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mgggDqQbuvi3fdjLHycv+sgUc5xFDa6vrph+2kbu1Os=;
	b=SLn2WNTApD4McWU0Csdq3TiYQK5EIioDmmv+ZcANaW4wQGRufPWOTUSompofWyzWjoAe
	 0RKFsMBt7632/8dUvtat2lyDg017dgnF/kmTKrKn5XpjLygX/G+ZMFvhzynut54wUA7p/
	 FMTj3c7ZTkyLmXypr/AeBSx17xLx8/tep0Q/EOGtoeLnS5ygBz6wDoBfrclUhM0A4LGGe
	 1NJGLWCCAnt/17YwKAHcPpQ4IS6dzjLF6/SCQRyLgcg8kuzK8sAViDw8dIkTcisRgxxmP
	 /RPp5QeYk0oV8+Q2uyUD98evd8Rn8m1JCKoa0xf7JIe3iIult3Zv7RYa2l7hVaTc5YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIJRGOLU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4DA6A606A683;
	Sat,  2 Jan 2027 10:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIJRGOLU
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 487621F000CA;
	Sat,  2 Jan 2027 10:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885004;
	bh=mgggDqQbuvi3fdjLHycv+sgUc5xFDa6vrph+2kbu1Os=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DIJRGOLU2grWcScIVCAtsn5H7zNcv6+wuHvT6Gnyp+o4MiNm1PaC7bbXkS9LdVixI
	 i2Ov0/tpMqtSjtG0UkYF+M7vNt9Yww5SedPlC/7VRfF+DwfDyFzSBpQ/jiwmed1D/A
	 pKeMwiAz2Hcbg8qZGhb81LqGYfhkIqJuChvG57jZ9RoitCuS9AxjTlwU7LSHH0gcLq
	 TRd/RP7ATbkc3TaKPtUnJairgLl8Hvg4lznXTK69hnQ9ehZpM7gsVsNBCwi4oWD5me
	 k1O86qWWmrdb4kW8SZi15qIQh76pBRx38E0LIE/8o1nm2i2jJxPMtZ4BRT/2djaf2F
	 TPIPGNFU47vxw==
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
Subject: [PATCH v5 02/10] tpm: vtpm_proxy: Allow /dev/vtpmx after -EFAULT
Date: Sat,  2 Jan 2027 12:16:19 +0200
Message-ID: <20270102101627.2103016-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102101627.2103016-1-jarkko@kernel.org>
References: <20270102101627.2103016-1-jarkko@kernel.org>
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

