Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023837;
	b=DHp+R1ntMlDsYIRTPvrKQvdrilQEQOXxRBmlRxLq6cgFekkep4ZwwpPSwHmAAj76CNzI
	 IIfghN49sN5LhlkL46ohQwf3JP6N2DGW2hR0MhcF7JKUtDctAGfCyxd6Pw7kLG6vzjOz2
	 2U1z7GjtO1yM/yDuZ52iLMHQjTbYoIoZmpzOypqW5PuR/kgg7Js95IF+21hVMrSTkmB4K
	 opZrDcOMA/GRDSxmGR7yms3K2YuRzcb/tkS/LDV6e3knVOoI6OwynWBnvcyHaS8PdWVnO
	 ps2q3BMTqLYKpUZFDYYorwOZkr5gETh51t9UbG5Nb/0WPJrGbEUfe4XyoL2U89Q97oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=ZGb+V4wCk/cnnCMERrtSIA5Y6U0g2aKmmco/isB2ISQ=;
	b=jEDKH1V8mthbrh04vqPsqGvOqbRBVErN3fTvnWNS4amzyKsCZAEWJIWyhAZxu1QTlBHE
	 CxxlmQt4kR0YSlnTu0S7z/6TfWue/xy4K3IubOZMoJGuIbo4yH3XocrnkyStO0JEY3BAb
	 5orN6eEfFTMfind1ZywkXoqCl75uf9CptlqnnerJ0xhTZIA6OhwKpQz1bJJ8TvTALf2/g
	 KQcWVCmQpRIKIE/cQMYAoj+f4oqTi7BOJShgWUmWZIYM3St5V7+f45YrtzQqH6Cr9niaz
	 BQ6dSswcXxIodqNyGXLCRvf9QaEeingRjDC1JWSBWq5r4ufggK4av+hL3bQBMGMCDbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=owfhsN3Z;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF27A606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 11:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF27A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=owfhsN3Z
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8667f7b16d1so1596356a34.2
        for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 03:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798023836; x=1798628636; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZGb+V4wCk/cnnCMERrtSIA5Y6U0g2aKmmco/isB2ISQ=;
        b=owfhsN3ZiPKxHAwckjMVvVttwYXhME6fqqGjTg0DC4coa+nRVya4DaBfi+qakDGUvc
         dERCYAz4G2YLDF0DK3k+5arJ5w5U+bauY5XkqMeyzNSkRd7KC593lS5WZFvJFA2RZmd6
         K3u5f7huIP8I21nbJ75D5JeBvRF91OOT17qRaMFsPZ3o2PTYqoW/HzN/qsV5hu7mhLmh
         rv9WKp+/4wB/9uYAeiQs7xQ1YMIJkngA5I1TVswxck2c86fYLqSUd9AlP+K3AL804fkf
         +yzd0Y7FNpjpKvbPx22Uvl1eS1aFJvTj0vEQrOWLOlbaoVj3WwPcaqUsyUqFPVOxY1AK
         Yyrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023836; x=1798628636;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGb+V4wCk/cnnCMERrtSIA5Y6U0g2aKmmco/isB2ISQ=;
        b=AeqjhTwiDt23SpJIukeeexr/Q4Tjz7Nu2CWUGf2E4ysnCkj5g1YLTiXdZR2SLYXHOQ
         WBCcje9INVn08ZOPHgE0S4aGzlmYFrP32xsRu9kqwo/EM4W70kDvAbGs/0uIiapHA6nU
         kZb65Kp5X7SypW2fYIoZ/pSY6ogb/uU9Prvunejw1HUKy8i/QSO1wiYGHPQwD/eS99dA
         WWMhlW+KMT7vj5LreXofvZ0xB8m0lBnPfsmBa/ILkrkNXwEiUxVWqVQgkHy8KJAs8ToG
         y9b2C0+7lN8b9hYnAjvZFL0SpotTXfxsTIu1wd+GcOyTjl6PBZRwCxhXRMTc1A/f9BjR
         MmVg==
X-Gm-Message-State: AB4q+uEIWpU5fSMK1aZ1zWWymp4F7f5DLShomdb4KSz/JRtSZAWq8VIS
	6UavU+SU0BKaknGGT4lz0xAzkJ1EJpnIKnj1LHEXlSid/LxyxSP4ex86o9lwafW0eriKCaoKlgR
	I9O3eIqt4ZeUnDcgjsJYNJ205oS7G/aqoWVtU0wvtAN+xh9n02e9VbpVbSc5O/MR9uCEs8ds+EA
	tjHAYASJxlfndoOkWpFbK5t3kLsBo79WI2VfqSEd1qYxhaE1+IbPgOuT/OGKlINS3AVs79o+arf
	QIa44vs
X-Received: from ilben5-n1.prod.google.com ([2002:a05:6e02:5105:10b0:524:772:9afe])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6c88:b0:57e:3c4f:4b4c with SMTP id 5614622812f47-589a55b775fmr4403328b6e.68.1798023835288;
 Wed, 23 Dec 2026 03:03:55 -0800 (PST)
Date: Wed, 23 Dec 2026 11:03:54 +0000
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223110354.587783-1-zhenwenliang@google.com>
Subject: [PATCH] tpm: free the command attribute table when the chip is released
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-integrity@vger.kernel.org
Cc: Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>
Content-Type: text/plain; charset="UTF-8"

tpm2_get_cc_attrs_tbl() allocates chip->cc_attrs_tbl with
devm_kcalloc() on chip->dev. Since
commit 699fb50d9903 ("drivers: base: Free devm resources when
unregistering a device") it is freed by device_del(), which
tpm_del_char_device() calls before it takes ops_sem for writing.
A /dev/tpmrmN command that already holds ops_sem for reading keeps
using the table in tpm2_prepare_space() and when its response is
mapped, both through tpm2_find_cc(), and reads freed memory.

Allocate the table with kcalloc() and free it in tpm_dev_release(),
like the other per-chip buffers.

Reproduced on next-20261210 in a QEMU guest with swtpm and KASAN: with
four processes sending TPM2_CreatePrimary on /dev/tpmrm0 while tpm_tis
is unbound, KASAN reported a slab-use-after-free in tpm2_find_cc()
called from tpm2_prepare_space() in 14 of 20 runs; with this patch
there were no reports in 20 of 20 runs.

This problem was found with AI-assisted search for siblings of recent
fixes; I have reviewed the analysis and the patch.

Fixes: 699fb50d9903 ("drivers: base: Free devm resources when unregistering a device")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/char/tpm/tpm-chip.c | 1 +
 drivers/char/tpm/tpm2-cmd.c | 3 +--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 0be5dbfaa72e..db490659f935 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -222,6 +222,7 @@ static void tpm_dev_release(struct device *dev)
 
 	kfree(chip->work_space.context_buf);
 	kfree(chip->work_space.session_buf);
+	kfree(chip->cc_attrs_tbl);
 #ifdef CONFIG_TCG_TPM2_HMAC
 	kfree_sensitive(chip->auth);
 #endif
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index d58c306f7d93..f4ad7d4b75e4 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -627,8 +627,7 @@ int tpm2_get_cc_attrs_tbl(struct tpm_chip *chip)
 		goto out;
 	}
 
-	chip->cc_attrs_tbl = devm_kcalloc(&chip->dev, 4, nr_commands,
-					  GFP_KERNEL);
+	chip->cc_attrs_tbl = kcalloc(nr_commands, 4, GFP_KERNEL);
 	if (!chip->cc_attrs_tbl) {
 		rc = -ENOMEM;
 		goto out;
-- 
2.98.0.rc2.307.g244b56dba8-goog

