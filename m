Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782139;
	b=WZxPySmrizX/XA+Kj3O5uZd6E0EUbZF9DtsIZJs6S/WWD2fzEW6yPvUXrbMpyveXDyy8
	 5vAQOxdrvWjEIwng545RO3itjKaqrs1VwOeePgqitmAYarMxwPtGr/diE5dRmrhI/hn6z
	 BS4R6VXGwkg51etD8r40Bi6BWRDBzEQXjAohEpow1u8oGFukXYovHy4fvveK4Xn5jym3j
	 uisAfwJ+KY1wG4wYO2HX1LNKRtUfH9613+ukB1wURBuLV1xgJk/5n+vEcgXuM2ljZ0wLw
	 v7vVTfeLr5PThiHzZ35ZuUS5Es8lrupwz0rod5jn7uHnuqAc59PpLsKx9lSBdHPcwLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GDbZxvJd+t4nQQ1OyJbA+D4t+pW3LXBgOyiQ5Qrp1nM=;
	b=K/QK65PZJ75XsBy/HivnajImHzniteyKLv1/d9HL30ZRqovvjC9xfxDIZflzlwUGz91O
	 Huviw/YT2aqQMwUaLtMvYC3p8RAfrW7N3mxbwkj1FBP36vPxaV1FKWPjlijUkUc5evpba
	 V/DJ14biYEcGHk7plnFACzNOCDrHKY+e3JIMpW/gKu8FEiGCtC51GCiKJinfcKPx4RKhV
	 btnntYEbZ6LokNzUhq5gGwfLE2INQbrIIujkBuUOKadKdPUvEfgqLl8C5mdXjtNuXSm/e
	 6STAFnsR4vj4ZLIGlId5+osy8e6nTy7bzxjSSHmfAedeQz5pzKC++RljIowjpQjpQXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EG28iLJ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 02F44606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 15:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EG28iLJ3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 55E3C1F000D9;
	Sun, 20 Dec 2026 15:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782138;
	bh=GDbZxvJd+t4nQQ1OyJbA+D4t+pW3LXBgOyiQ5Qrp1nM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EG28iLJ3xf8lXTqao9eeYBhGIv5l2Ed+CHLjMJv+CEo8NI3KWD9AiK6BaRvKakPxL
	 3O1U7Lm7NmRlHxZtT4PAesaDNMBzWQOxwOBM71YVMLYJaMiDN2VdTwmoJDD5Iztq0t
	 QonkfGmmDwB+kWeIm7yo5033hW99gLH64LBfkK7CKNuiI6b1SM8gDs1e8DTNA4Xg+a
	 thdkzw/95jjeBzT9GHyAByt49n9LZTn53lCtPUoWurt1bHzd0e2bky6v1CERNagdbN
	 55e2zlBxZeHRFX4sNXoQzz9hCCZmuPNFEccZk5pPBZQvcUtDLkn96byXIPBM0Ui/5k
	 Z8Fx2u+K3PYxA==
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
Subject: [PATCH 8/8] tpm: vtpm_proxy: Queue proxy_dev->work on system_dfl_long_wq
Date: Sun, 20 Dec 2026 17:54:57 +0200
Message-ID: <20261220155457.1497298-9-jarkko@kernel.org>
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
index 8c3bd1071863..42f64a158298 100644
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

