Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885020;
	b=ThSd70+NYmW+qKQpVjHtaHO6MaGd59eZDJmPOVeFvxbHrS1VvSnnIMKULgRDT4KZiRcd
	 6eGJVyomcazSBvJ3k+VAz2he95KwWJUppp4vDHFKKNLig3pjY3RsiARk5Wy3A7BFi3inW
	 YkiekNZhuK69L6rE62x6PgHxed1QFGr0MUbCEmOWptick7aOBFnMp2uVDnxyEqTzgdD69
	 uifyrMBVHI8t2GtsBtINIEZd3lX9j4jNJezJIS+iQrBolNNeMJ4EMsu84G9OqtgbfNn5B
	 uAS0VnsBeCV5e6c9zO497Jz5QtMWNY1h3qdpqbg/pXvNZhNLj6nphsktz/ZRKz93D/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c9+Ppv0uw1d4IhQXxIoaLMx5k7eX1I1yRbuokNb/Rss=;
	b=QGZpaXnflHNC8kE0Ypi+qEe3xtxs9UuDTcdzkel2e4IXUKWbFnowyHWsVod6IOKdlle4
	 LLHBXMocPUkSSDWb60GEAnVUf0fwkwZDQh2oueMc3q33WQi8LLizjow4HjxT1cK6S6Vn4
	 co3m1u/+lID392w+TRihZcuO/dgkIsGJvou1Bvt7KAqV7EEsKkDLIPquFcNHou9CCYaIU
	 hF5DSD18RK9Yu4m/oQm8gT+nXFgslTG7rucAK5BrBL3Xbk3DoMQH0G+WSsltPR6Zw8H3r
	 mqkC1dy3Ic9lpHb8riU5CeHPgV+YtpO4dpAhBEZhJ6Ci0wyi9wqcTbK6JDvAz1ScH5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ss4qAd96;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 147EB606A68D;
	Sat,  2 Jan 2027 10:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ss4qAd96
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 669511F000C4;
	Sat,  2 Jan 2027 10:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885019;
	bh=c9+Ppv0uw1d4IhQXxIoaLMx5k7eX1I1yRbuokNb/Rss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ss4qAd96Uhi/PxKNxBa+sHfFOP+hYMmntv2iEWdhhDrqwyYgbx0uu86CH9otNi2H0
	 83vfNv8//3XxWkG93dTK4Imvh/DpoGt/GKABMJBn+/T93Zr8GWr14jxQNEXR+sShe8
	 DaeynEMyp0WPjAHd9z8zaVx/zXBssB4QyLLRhWlPnuvlPpdElDWVkQtv/rfan0rt+T
	 EbBLk6wTceRvJu5r3jxz8Q3Nf7xcNSJokzd+9LDfb7ppX82Ug2QxSNRT+n7ARZ+1XR
	 ARIWFBvtZJoT6J7dQozgksYorLDGHUDXCe5tYH+f4wYdKj2S/b3/zFerx1AiQPTF/e
	 FOUsGF2Jk/3Kw==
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
Subject: [PATCH v5 06/10] tpm: vtpm_proxy: Queue proxy_dev->work after copy_to_user()
Date: Sat,  2 Jan 2027 12:16:23 +0200
Message-ID: <20270102101627.2103016-7-jarkko@kernel.org>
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

