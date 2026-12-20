Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788692;
	b=0IJQMTxtuhR3XAHvk9hgvRKWWRkXy4Gfoa+9lXvG6p3iH7sHlURLU4oipxA5192WqQ/t
	 7s8l8HXztYbC6dMW9klc1mHvOI0oOEh+SV9rk7Ztil6g0slNojQiLwJMBA+I3mz/b4RrY
	 d8erl87YNcuHmJGqhUelmC4F3vMcHLESuRPg1iMjAcah4ISXovOF2NZkPREBvbTrSloci
	 9bGrCRFht/ZFATDU/kOM4xi6TuIj/pmWYQWCrtphIuk74wnubCe9eWVXA4ih0vqzJskob
	 uXP5++sA2x0krlFbDw5VBs9cMgzVwl+sC0HvJ7sQ9rJcpzjq7qTYVfMCgs4W3BswsxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788692;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c9+Ppv0uw1d4IhQXxIoaLMx5k7eX1I1yRbuokNb/Rss=;
	b=4x4FMF25a8hJ3czIJ3SD0RQPIu1IQ03MFwxBS7d43xSIMXlyJPFQKPlBtxDtKVZhpvaw
	 5yGJ3InVnU5cteFx8QtIkzzdshRiVEDZOIyVqbJ+crEusiGXNWHqwVLqDQtIApEKKTu3E
	 +HKxEuyUOOAwgy+jdnwND16w7UoAAZSkNGIpWDUdgsDDPzcb9V6aPBLd4lxK9XPMF4d8+
	 /w/8gMkQfRFjXFG9jlToYpUI7TfSD5bVewd6ogZWV0YLYdKdvgPMDqzNhVscARd73NvTB
	 m5UPM+fyesHttb/epnAIcWsEzVCtZla0EkmP/YhWTQw6137igG2dRbZ2Y6YqThqDjkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfrcG+S7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E04FA606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 17:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfrcG+S7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3AE331F000DA;
	Sun, 20 Dec 2026 17:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797788691;
	bh=c9+Ppv0uw1d4IhQXxIoaLMx5k7eX1I1yRbuokNb/Rss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UfrcG+S79dgS4QVr6axdg+qLbFVd1QipVBicMjWNOprxVRxeBKX2Nd0DiRQpYf24v
	 Z54i7EXkEinxCEL3HzHEV30wU2o/ddffy9AZFSJfnmSSzGlHBppgKq1yOgc7Oyvfty
	 AzlrpLd+jBweQ99FyM7xjV+6HnWLjicohrpdFcfxVD199i77aU1kAlKrfsM6omXwuJ
	 jT5UDojS/y+g7VN6GDsZP/Nt7cmwxFRzGswrOA+cacMaPSsl7+D9in7+JUMOGDMOel
	 w21nX20yA8B9kv+mJ2IYo600ciEC2lGzaOm7EDCbCnrw/GFunwbghOOqDtQJzaeODA
	 ftFYYs8YcCQiQ==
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
Subject: [PATCH v3 6/8] tpm: vtpm_proxy: Queue proxy_dev->work after copy_to_user()
Date: Sun, 20 Dec 2026 19:44:04 +0200
Message-ID: <20261220174406.2545901-7-jarkko@kernel.org>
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

VTPM_PROXY_IOC_NEW_DEV can start tpm_chip_register() even when it
returns -EFAULT:

1. vtpm_proxy_create_device() queues proxy_dev->work.
2. vtpm_proxy_work() calls tpm_chip_register(), which can issue a TPM
   command and wait for a response.
3. copy_to_user() fails in vtpmx_ioc_new_dev(). The ioctl returns
   -EFAULT without installing the file descriptor needed to read
   the command.

Move queue_work() into vtpmx_ioc_new_dev():

1. Queue proxy_dev->work only after copy_to_user() succeeds.
2. Call fd_install() last so another thread cannot close the file
   descriptor before queue_work() runs.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index f024eb3fd1c4..86e2f2d7ae5e 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -468,14 +468,6 @@ static void vtpm_proxy_work(struct work_struct *work)
 		set_bit(STATE_REGISTERED_FLAG, &proxy_dev->state);
 }
 
-/*
- * vtpm_proxy_work_start: Schedule the work for TPM 1.2 & 2 initialization
- */
-static inline void vtpm_proxy_work_start(struct proxy_dev *proxy_dev)
-{
-	queue_work(workqueue, &proxy_dev->work);
-}
-
 /*
  * Code related to creation and deletion of device pairs
  */
@@ -562,8 +554,6 @@ static struct file *vtpm_proxy_create_device(
 	if (proxy_dev->flags & VTPM_PROXY_FLAG_TPM2)
 		proxy_dev->chip->flags |= TPM_CHIP_FLAG_TPM2;
 
-	vtpm_proxy_work_start(proxy_dev);
-
 	vtpm_new_dev->fd = fd;
 	vtpm_new_dev->major = MAJOR(proxy_dev->chip->dev.devt);
 	vtpm_new_dev->minor = MINOR(proxy_dev->chip->dev.devt);
@@ -621,6 +611,7 @@ static long vtpmx_ioc_new_dev(struct file *file, unsigned int ioctl,
 	void __user *argp = (void __user *)arg;
 	struct vtpm_proxy_new_dev __user *vtpm_new_dev_p;
 	struct vtpm_proxy_new_dev vtpm_new_dev;
+	struct proxy_dev *proxy_dev;
 	struct file *vtpm_file;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -643,6 +634,8 @@ static long vtpmx_ioc_new_dev(struct file *file, unsigned int ioctl,
 		return -EFAULT;
 	}
 
+	proxy_dev = vtpm_file->private_data;
+	queue_work(workqueue, &proxy_dev->work);
 	fd_install(vtpm_new_dev.fd, vtpm_file);
 	return 0;
 }
-- 
2.47.3

