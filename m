Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785219;
	b=mcwYrNNgmPZv5Hf/cGXYCEtcCc2p3pwAI7ZDZK9jNy6SyBKtvf7jzihCBI0eGdUTqZ89
	 o4etZCZlre38WA/WSXsK63INkz847tjP28T7z5TKe4l74O9C8fUHZx8MoTSmMBLB+9FF6
	 wAFUUn9xRZzK0U41cKZOGosG692o3rjoyjYmq9WQY93O9Bp5vYbqw26pPVcvY+3xVyI4k
	 sWp9+Y9rkSJDIEjh2I+op1qV1adOWUGPvK31oVS9/kXRKijIKAxQQ8TBYeTlPataXAIEK
	 bkOaq8yDCnNWpbjuXuNk0dnOdjutbjbmQdSyVft9EPaJmCIkb1ToZMFhIEfr2U7kswQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c9+Ppv0uw1d4IhQXxIoaLMx5k7eX1I1yRbuokNb/Rss=;
	b=2j6P8ATDrcPEQJnjGgxNM6aK6+mXQhIH4DfxjcD0PEwP+NjU8HS8SeaQqVA0ZMhOLJ4v
	 xQlSwFl0fTuMo11TTwa0yCf05d4hYoXC2aGW+fBE2BYm3URwkQPrFYdgSxtH77O5Q0NYb
	 GSmHXwRWN68VcvuFIEVAsvvrTHDOkgdOy1rRCP5kIx68e7cF8NeHI35k/LGCn8c4xzyI8
	 00Aa2KNDThj6J019uYYjqLmNS4XeCYzynCrwG3J3U4TInxmQigP9O1V0vg6E1qc+EnrXt
	 T1XT0kcfc+Ny6NXvKGtgHfTXNn3pn2ZTh8t6A3BTHv+kn7QfX2FER5DzZAT7itjTlXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfNTAXm3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1D998606A325
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 16:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfNTAXm3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 702251F000D9;
	Sun, 20 Dec 2026 16:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785219;
	bh=c9+Ppv0uw1d4IhQXxIoaLMx5k7eX1I1yRbuokNb/Rss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OfNTAXm3PU7BrtL/XMlZIsYMO9vQVogF+sga1ncsSBo/6v/U6n//vzvPyYPrTYn9B
	 afv2ULH4Liqbs42Rpfs7RCxdcjeXs7hAdxIZTppMPPXIkyJfNJSBccr7mO5WGGe28X
	 +r4gFjchr92rjdA/sBSUo6Kq1csUJz4e3VoBfe8WZjbX9PC/PeQa0ccmGSodMYZer1
	 FJrzkXQyL5Tm50LqbooE8g7x9ULCLjsjQLM8b5VDghDqSppFYAyNiKpfoZIz4pEAEQ
	 hRvs5WOtBack/NI9uPVwHk5O4Mpz+0Ve9UreZKPAp9aHyMwJsxJgtxvQeO+v5TnUkI
	 9ajtV3aVp7Q8w==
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
Subject: [PATCH v2 6/8] tpm: vtpm_proxy: Queue proxy_dev->work after copy_to_user()
Date: Sun, 20 Dec 2026 18:45:48 +0200
Message-ID: <20261220164551.1836126-7-jarkko@kernel.org>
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

