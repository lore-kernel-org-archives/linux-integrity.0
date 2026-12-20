Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782131;
	b=CdpsnxwGrY6LrliOf57ikwAF3LLM/AYbbVK/2hXKEsingXX2Wib7I5sRbpJaEReJJYLl
	 y6U08nC6Oyhyz+px0exULm49EdSziLTDEqnRLEB+9rh0GvFItGVjEKHx16juMaXWiGHIC
	 Wq6jc3UT14ou9Kg0+IlZxFH7rwx0T/i+DluKdrLb2iwnhV645Bw9lGlhytr4dWZND6kuJ
	 L5NOrZ0pfOM1DCh9+nZOPBXcvre5xWxLE1TmMGy9nCWenhvuAv48sFTNdLTIcYT/9dA4c
	 LN4Q6HQJxpTV+/kpiSRa5aDnC8SLN0tDeFgQdfLMTkovsJyRtJb5iwVRbwH753415cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mfTBBxoLeCd6YgxgGCj/g5nPm9PnJDLXbrn2MeZXB2U=;
	b=tNmWaE7R1llxyvCdlRVitm2k2JxQMRvAvgi5vxrzGiS1AO6XQyWWWqZXJ/6ENdHP1wvI
	 CdG8VcKS3tPu+/aoiD0HAMWzLoL3j0j6IhtU5g1YH5II8KNZRf7WkVXXy8cbm11eLIstX
	 9fvBTpiQdQA8JuaXm1R4G9eiiXbl1BsNYfjleWEQI2+ZwhINycAiSHsxwqmaeJBOS2MRS
	 18I7nXGltup+giJhQz0+WSCuZf/IrZHHSHSZnoDCe/3REwcUzbtFFLlUc1oSA0BGhbQBb
	 XWu05Yt+boS2fuKGlDPePgaXYtu19qns10t60YYFi9YBxQR3DDI2BpYKY/1rFnn393Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YS8SdbjR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3328E606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 15:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YS8SdbjR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7CDD41F000DE;
	Sun, 20 Dec 2026 15:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782131;
	bh=mfTBBxoLeCd6YgxgGCj/g5nPm9PnJDLXbrn2MeZXB2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YS8SdbjR3tlnMC8uTXMFJ8wv5YulddW/bwI2J/a9PYfnkJ+E5sW/XsO7TMnE3Vdir
	 ar0dCYSg3cfvVOf1gTAbPDL3oGpvu079CSK0tizXwmM9xKOe7IUbU4T+ofzxcbgC3/
	 g8eK1AIBA0QOZus7IFV0comxLABnHKghpuUrHYg0ObrOuFAIsO430Gvlq2ViEnrBqO
	 NkMkFFJ2iSH9i2YMGoNY3ubbmezxdkKwIHS6upwlO5rQN9K3r209aMAB4z5y0n/0Ql
	 x3TyzgeqDXfWmNYusRkPcFDtTC8NQP+3e/6vCMwNGRD25qJ4XtFyOyOXGDZRVCNc3y
	 XsmaydrzFHw4A==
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
Subject: [PATCH 6/8] tpm: vtpm_proxy: Queue proxy_dev->work after copy_to_user()
Date: Sun, 20 Dec 2026 17:54:55 +0200
Message-ID: <20261220155457.1497298-7-jarkko@kernel.org>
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
index 1e541b64cb89..f251c6d24393 100644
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

