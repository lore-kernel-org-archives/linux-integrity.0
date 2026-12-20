Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785226;
	b=tZrjSAiLc/8Zd1SED7e8ebIrymskFYnmtuYIclmLBG9ZGiZylWg3TFEmvqzuJMGMKsUm
	 BmQTDqXiY3HL3fqxll/BJSafXx8+yf2d0HrB/E1V0nIsfKYV/tB+2LarI+sKJPrtkWnvl
	 JH6PDgfT+gRMpMR/DMyKlze7+vhZ9HM2bvjIiXc3JsRngruceOQBS444hKDiA5zW0Rp9P
	 BBBSryA7XHAg+6rD/5tqb2UOBZ7dqzjmvNg0yoCIgz6FcVJAFeKad9T01wMI/Tah9jwPm
	 kCTJuLyll0mSD1E77bB6oic76EFN/+iMxzBvLs6M6IFQR9ruQCFaO5VGxF6c9qm4O3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785226;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RcJnyFjOR23r8g1aICALyK/jqrqbCmpsusYi5vL76O0=;
	b=D80iTvmzt7XEMb6J/rhHXCDkmBeUdJFZbRR1x3p+EUZi5efkllHr2ub2TT4RXexhZdJD
	 2bp8u7u8lZ0am4b9SpOvd7eIkasuOky0mpADbhLd/SziCJ6j+3D/9sOJccbtUJ2Nz3SEd
	 ET9xPKnPrWReotYVmmPwhGxrEhJg5C9ItcsBghxgqxs43/WCRahKYp6xCWB868kvGwezA
	 aOWG8VNFnKXh4esfJFnxcHWdeb2gWeQ6U5V2UYkPQBTRfF4H3evWBF+WnemkPjrsZrMse
	 3dHCsBTJOKkKofwjesH2ra2LjZEWvhyaAKfCH5WFsYRcJQRWNtFXQPlu46MPSFCQhrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0DpM5Xd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C61B9606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 16:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0DpM5Xd
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1FD491F000D9;
	Sun, 20 Dec 2026 16:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785226;
	bh=RcJnyFjOR23r8g1aICALyK/jqrqbCmpsusYi5vL76O0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O0DpM5XdBvf7TlPROg1FRDmnVJCGXl3nUxCpCu6TySi+rJ5UnmOyEtUxS1pUnTG/v
	 kRYgPf6nH53j2QTrsiDEBQ4OXw0RzX0S2O89pj4iO8CChrju4t6hKaF0Njm5m96B/x
	 R4HifPLM2J6hAGtvqtFObSI8Awb2rJbzPxJukQIzyKBKxNwwIqphfL0tYUDg6nU9p2
	 NPvAHmc6os4r3rYZr85+HEOKTHQ4C+rhz8elU1WRTT4iw3VqQOb97QKT1bDiDB9lud
	 8a6yWys2xhgId7eKpcvp87O+SmiZXaVfsvra8sRmeeJ3CNq64y1woIq3GZF5qJS+ik
	 f8BIJF40Dh82Q==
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
Subject: [PATCH v2 8/8] tpm: vtpm_proxy: Queue proxy_dev->work on system_dfl_long_wq
Date: Sun, 20 Dec 2026 18:45:50 +0200
Message-ID: <20261220164551.1836126-9-jarkko@kernel.org>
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

The tpm-vtpm workqueue only runs vtpm_proxy_work(). Each call to
vtpm_proxy_delete_device() already waits for its own proxy_dev->work
with cancel_work_sync(), so vtpm_module_exit() has no work to drain.

1. Queue proxy_dev->work on system_dfl_long_wq since tpm_chip_register()
   can block until userspace writes a TPM response.
2. With create_workqueue() and destroy_workqueue() gone, replace
   vtpm_module_init() and vtpm_module_exit() with
   module_misc_device(vtpmx_miscdev).

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 32 ++-----------------------------
 1 file changed, 2 insertions(+), 30 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index fddc79e917fb..f3d52bc49922 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -52,8 +52,6 @@ struct proxy_dev {
 /* all supported flags */
 #define VTPM_PROXY_FLAGS_ALL  (VTPM_PROXY_FLAG_TPM2)
 
-static struct workqueue_struct *workqueue;
-
 static void vtpm_proxy_delete_device(struct proxy_dev *proxy_dev);
 
 /*
@@ -577,7 +575,7 @@ static long vtpmx_ioc_new_dev(struct file *file, unsigned int ioctl,
 	}
 
 	proxy_dev = vtpm_file->private_data;
-	queue_work(workqueue, &proxy_dev->work);
+	queue_work(system_dfl_long_wq, &proxy_dev->work);
 	fd_install(vtpm_new_dev.fd, vtpm_file);
 	return 0;
 }
@@ -612,33 +610,7 @@ static struct miscdevice vtpmx_miscdev = {
 	.fops = &vtpmx_fops,
 };
 
-static int __init vtpm_module_init(void)
-{
-	int rc;
-
-	workqueue = create_workqueue("tpm-vtpm");
-	if (!workqueue) {
-		pr_err("couldn't create workqueue\n");
-		return -ENOMEM;
-	}
-
-	rc = misc_register(&vtpmx_miscdev);
-	if (rc) {
-		pr_err("couldn't create vtpmx device\n");
-		destroy_workqueue(workqueue);
-	}
-
-	return rc;
-}
-
-static void __exit vtpm_module_exit(void)
-{
-	destroy_workqueue(workqueue);
-	misc_deregister(&vtpmx_miscdev);
-}
-
-module_init(vtpm_module_init);
-module_exit(vtpm_module_exit);
+module_misc_device(vtpmx_miscdev);
 
 MODULE_AUTHOR("Stefan Berger <stefanb@us.ibm.com>");
 MODULE_DESCRIPTION("vTPM Driver");
-- 
2.47.3

