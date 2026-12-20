Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788700;
	b=BHYgPDQzIPi2Bu6HATILAC3LpT+cZwuEg2nWRroYXl0b1HV89lktWTuGxbhlBOqhLPeO
	 trr7gH6rNdDbG7rFuKgV8d0nDV6f7wr8YXJkd7FSDGQZd8Uguc13S3pxRQZUo7VrKbKpM
	 5U6aVMY4w+0cY8PNDKVDW0y5vhmOb0h8BcQ9+5Tzr1CiB6gqZZ+7hPg/1yhh2rYKcJm5Z
	 MrcFykOBnuIy9stTSQF+47Q0vNNqiT6zcOTRWwBYDDR6jDOx+Dl503oUsbZ6BXqCXJiyF
	 iSkcVaZoDQZmKKJbcYNKe8hb0xPOMWD9wAXxFNzB/+w9H2URi3jNIROXawhwvY+Crtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+2HELTGqRBhv4IrQjRIrxNJ6ETcgRshCq9y0PuDCdzo=;
	b=ZyDHE2wmuvLM3DIWUwMDrHYME2yWjs9mH6/3bPnhsmV4N4VpvlOnpI0s7jwFUWIpdVUy
	 q5GL9UgBVfg5WteINZva2DGq3DTqVi0sNor89LeLcvjX4DgJPvkmV7mJZpSjfsksZKbqO
	 Q4wrFY/0yev3O6jplycVjNGAi0Hs6YAtpW5QMdbsFX4lIv9msOlY2Zy9bKnNDPgJBNvKX
	 XyMNaJN+dHW2+6l7evSWjfvo4hciGkCNZyNa81Xj7YKGpUXcdzcL6zM6eX1HE1IvfeLw2
	 tdPrqmWxtngEQcyIVJvL1oF4GVmudQzFsjBBsK8FK9GTArHLn7tKydTLUhVbFf3OX0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hYaD/vI5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E7EEC606A333
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 17:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYaD/vI5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EE7CB1F000DB;
	Sun, 20 Dec 2026 17:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797788699;
	bh=+2HELTGqRBhv4IrQjRIrxNJ6ETcgRshCq9y0PuDCdzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hYaD/vI51J7N4IpMN8m/y8jrxFJcfBiRfG22ybSylw6BJBD6Vgr6bKku8t1qqsi7Q
	 +Yj6RMK2juCXBrPf8fpJKY2npCi3z52kXI8OKSHXtzyiTLQTHF2Ki9hFWjQ2l31hbC
	 TD4p37alxUyWGnekyx4D07VwBOLW9F5W+BXGSC/2okvVL1ypyGbsqGbfOq6yng/3Zb
	 hCvIPu7Wbvfp+elW2nvYPbOMnJSxRqaIeeEr9G3Z7s8Xqaxp7CwkwkW6xYhM+GHCEP
	 i51rPniNn2GQ2vZ70krTYe/cawRd66aWoOgSoVzsYJVUGRB8qYuOtrUVz9pyZCs4T7
	 xdaVnCKsfKxQA==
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
Subject: [PATCH v3 8/8] tpm: vtpm_proxy: Queue proxy_dev->work on a dedicated unbound workqueue
Date: Sun, 20 Dec 2026 19:44:06 +0200
Message-ID: <20261220174406.2545901-9-jarkko@kernel.org>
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

create_workqueue() allows only one active work item per CPU. While
tpm_chip_register() waits for userspace to write a TPM response, other
registrations queued on the same CPU cannot start.

Use alloc_workqueue() with WQ_UNBOUND and the default concurrency limit.
Keep tpm-vtpm separate from system_dfl_long_wq since, as Sashiko noted,
stalled registrations could exhaust its active slots.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index fddc79e917fb..0a0a15a4d1d9 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -52,7 +52,7 @@ struct proxy_dev {
 /* all supported flags */
 #define VTPM_PROXY_FLAGS_ALL  (VTPM_PROXY_FLAG_TPM2)
 
-static struct workqueue_struct *workqueue;
+static struct workqueue_struct *vtpm_proxy_wq __ro_after_init;
 
 static void vtpm_proxy_delete_device(struct proxy_dev *proxy_dev);
 
@@ -577,7 +577,7 @@ static long vtpmx_ioc_new_dev(struct file *file, unsigned int ioctl,
 	}
 
 	proxy_dev = vtpm_file->private_data;
-	queue_work(workqueue, &proxy_dev->work);
+	queue_work(vtpm_proxy_wq, &proxy_dev->work);
 	fd_install(vtpm_new_dev.fd, vtpm_file);
 	return 0;
 }
@@ -616,8 +616,8 @@ static int __init vtpm_module_init(void)
 {
 	int rc;
 
-	workqueue = create_workqueue("tpm-vtpm");
-	if (!workqueue) {
+	vtpm_proxy_wq = alloc_workqueue("tpm-vtpm", WQ_UNBOUND, 0);
+	if (!vtpm_proxy_wq) {
 		pr_err("couldn't create workqueue\n");
 		return -ENOMEM;
 	}
@@ -625,7 +625,7 @@ static int __init vtpm_module_init(void)
 	rc = misc_register(&vtpmx_miscdev);
 	if (rc) {
 		pr_err("couldn't create vtpmx device\n");
-		destroy_workqueue(workqueue);
+		destroy_workqueue(vtpm_proxy_wq);
 	}
 
 	return rc;
@@ -633,8 +633,8 @@ static int __init vtpm_module_init(void)
 
 static void __exit vtpm_module_exit(void)
 {
-	destroy_workqueue(workqueue);
 	misc_deregister(&vtpmx_miscdev);
+	destroy_workqueue(vtpm_proxy_wq);
 }
 
 module_init(vtpm_module_init);
-- 
2.47.3

