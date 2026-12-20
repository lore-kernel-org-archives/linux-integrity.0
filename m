Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782127;
	b=cpCb1ZaWucAVtv4A0YnU5gj3zYjxfjXOSHWEiWpSdrEGhM7ZfAcPfncRLmnc58nr3taI
	 sEE0Un+iHE4OwFfe+TCl7obuKaSCamW0tXmz0+IAtynygr6baRckjtTtQJMs2lFg46N4H
	 AibgsLHR5HEWQ8EP+GyNplxP9vHXLp4CAx5LNdHoW3HrEl4U0bW93tZ/Qz1zKK3i/a5UK
	 RzQwfiS1ocB9V+Wew+e5JKHojSqlZtRNhxr5ejysrBd3jcZKRA93rg/hBJROLr8N1AfW3
	 la7BBXrv2lD2tEnqaNoYbvKPNBvJ3JbRcw0FSK+LXHt1kbQ0E7vsme59iUL+BuM3E0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C0Dzya3yE4C6t5BcQ/XFfXu8rIoZ9UKtymieX68h8ko=;
	b=KwOfj3IdeXr6DeVCJw/iiFTEldk3Zncb2c4dxLUntJSPYrKXl5wwGgfXDU7G0zQ9CdF1
	 WpA6FLsM8vn1BMKbuARfxMPCmFbgOBJp0GjZiMs35FvHCGHcWnXWfcTk1KFLcEdCxaeCg
	 /xUCYuuGU7KMXU+aN7IWVs6gtGeKj/FKJ/JaTDxilWfIk1ARmuF4TK1SJk2MS7HJwuQz5
	 mOODX9lnTGxii6zOAO509aqNycqvnHvQxx0ypmFhDJPJzU9ntPgAAmULXh7UhNNabScer
	 fcAmn33BINYWHvNHr2rejdDlQFjr0whWKJgJRFCpaarpPxYb5hO2bclZY6sTN0LUlyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/fctGD0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2EA18606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 15:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/fctGD0
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7F33B1F000D9;
	Sun, 20 Dec 2026 15:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782127;
	bh=C0Dzya3yE4C6t5BcQ/XFfXu8rIoZ9UKtymieX68h8ko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a/fctGD08Qz+vyo0Jrwa6KdjMDmC50Zn3LKUBGSALscZDs0Lo7Ylt9/s+wV5B5ljQ
	 GawWX4p7emnOc0JldaWbuSI9HHHHWDlUg2spWbUKXkSZR75OjcPy5USuU7Pb7VpZAT
	 5bA/8IDvhGlV469CUJk3VM5dLfUDlIau514JhESkunAlvwZxQmQD3s+BWF5CPku7Ay
	 uP1XjVLrnzeJ0WDlCpfxglaAKfdrnr7JROQTTAYtHKK6o7POsuwTlf3tROTqtIuStQ
	 bhpFFC1W7GsP5qMqTw5eDZKAETRODM8elqs3qeK7L1gDi69N3ZDCzBQzzpY5rNPjdX
	 aAwiIp2e4alzA==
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
Subject: [PATCH 5/8] tpm: vtpm_proxy: Cancel proxy_dev->work instead of flushing it
Date: Sun, 20 Dec 2026 17:54:54 +0200
Message-ID: <20261220155457.1497298-6-jarkko@kernel.org>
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

Closing the file descriptor returned by VTPM_PROXY_IOC_NEW_DEV can
call vtpm_proxy_fops_release() before vtpm_proxy_work() finishes:

1. If proxy_dev->work is pending, flush_work() forces it to run.
   tpm_chip_register() then issues commands that no one can read.
2. If vtpm_proxy_work() is running, tpm_chip_register() can be waiting
   for a response in tpm_try_transmit().

In vtpm_proxy_delete_device():

1. Call vtpm_proxy_fops_undo_open() once to clear STATE_OPENED_FLAG
   so that vtpm_proxy_tpm_req_canceled() reports cancellation.
2. Call cancel_work_sync() to cancel pending work or wait for
   vtpm_proxy_work() to finish before testing STATE_REGISTERED_FLAG.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index 3a0fa87bf1fc..1e541b64cb89 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -468,18 +468,6 @@ static void vtpm_proxy_work(struct work_struct *work)
 		set_bit(STATE_REGISTERED_FLAG, &proxy_dev->state);
 }
 
-/*
- * vtpm_proxy_work_stop: make sure the work has finished
- *
- * This function is useful when user space closed the fd
- * while the driver still determines timeouts.
- */
-static void vtpm_proxy_work_stop(struct proxy_dev *proxy_dev)
-{
-	vtpm_proxy_fops_undo_open(proxy_dev);
-	flush_work(&proxy_dev->work);
-}
-
 /*
  * vtpm_proxy_work_start: Schedule the work for TPM 1.2 & 2 initialization
  */
@@ -597,14 +585,13 @@ static struct file *vtpm_proxy_create_device(
  */
 static void vtpm_proxy_delete_device(struct proxy_dev *proxy_dev)
 {
-	vtpm_proxy_work_stop(proxy_dev);
-
 	/*
-	 * A client may hold the 'ops' lock, so let it know that the server
-	 * side shuts down before we try to grab the 'ops' lock when
-	 * unregistering the chip.
+	 * Wake up anyone waiting for a response before waiting for
+	 * tpm_chip_register() to finish or taking chip->ops_sem for write
+	 * in tpm_chip_unregister().
 	 */
 	vtpm_proxy_fops_undo_open(proxy_dev);
+	cancel_work_sync(&proxy_dev->work);
 
 	if (test_bit(STATE_REGISTERED_FLAG, &proxy_dev->state))
 		tpm_chip_unregister(proxy_dev->chip);
-- 
2.47.3

