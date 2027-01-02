Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894262;
	b=TZiSoEpLymbq/hUGlQ7lrqgyKtYTKo031nFLyg0G8nm1K4fmp+NLo4LhTSE8Dca96aq5
	 7cvVALgCfced6uUHmoTGNz9ZtbrkzPEjdlJMsRg9CXYsodhp3D2LQk7geixbxAuV+/oKn
	 N/FnmNPG5/mOjty0vZ+gddNgp6t8N4qxbe8g0MWNmASOnSm7hAffg0P7kerrUbgRaJHzt
	 jRaZnRRurNtFLbUa0xAH6a+lUQPLWlFrB1vsUCzTVxy9P9kb9fRm3ttougHeX7457qkkH
	 RKvHGNr2tcTPOr42LYAiivwHYXon8Umf7f0UNcMtbYilMX1oE12JCXT49pqpGXbWauA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c9+Ppv0uw1d4IhQXxIoaLMx5k7eX1I1yRbuokNb/Rss=;
	b=RconKTGPnCYHbtcidDjZE0GOen0zU3Rmg0EAOZlxH4l3g1AH+VQMGJZ44GmmUYNLinxZ
	 2diwE2cCricHbLtk9bsvPn52DkMe8+yVfgjH5wyzpm0BgBi70OJEhJzcfIiRuTyMqLGrr
	 vgVshFB9d8ocT54UXMZKwozgtUeBqCdMGxmgW0SNv65s/GCUcpRsHJPI/ZKi7mlLn+vau
	 J2KulyJv4MHc+svIVkYD20Os81z9t2vNkY00X4q0Gn0i0907Y+FN4JVi03CbmpR0u4/h5
	 wsoum0bv6+V8tY+1xmbRqjgVSm7LK2MfAz0vqTlXZq8X2qDtx0JWwcMNSNquAmwhIYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/r/zPCp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A1477606A683;
	Sat,  2 Jan 2027 12:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/r/zPCp
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 59B811F000ED;
	Sat,  2 Jan 2027 12:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894261;
	bh=c9+Ppv0uw1d4IhQXxIoaLMx5k7eX1I1yRbuokNb/Rss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c/r/zPCpMTsUMljy02qi8oKktINWsI2ad4Pu/kgV+Oxk20bdiqkId6/8FCksMpncq
	 6ewHCMgvRbdKK+HkUhc6R/bDQjHVLMNWnm9mPk37LAkljKy5VwCIDrmH0hQ9z9w1e6
	 sjyv/dW8PY6OJem91pI388sp1Zbqu7r9Nba/G2qVcoSoS8+B9ZqzuIWyi2RM1/jcV2
	 jyFNd0is+CHsOHRMR3o3uiIoSDfwElFHmYzVAxaiWaBwAwYB656WENBjUgt7eYd/DF
	 uhYRs720WyALXglTrhlhNSi7r0E0+5w9cigCbV4uKMI1YFpoGN+z/5gWYwCnwftGev
	 CqkeEiqtdfrDQ==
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
Subject: [PATCH v6 06/10] tpm: vtpm_proxy: Queue proxy_dev->work after copy_to_user()
Date: Sat,  2 Jan 2027 14:50:23 +0200
Message-ID: <20270102125027.2306243-7-jarkko@kernel.org>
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

