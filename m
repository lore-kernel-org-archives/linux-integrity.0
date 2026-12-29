Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519386;
	b=dU6hlw383f+e+Mt6cH4NjztnN8sTFgJAq9/XtuLc8/x/UFHkcY4nMjNhgCkTewKDU4H9
	 rT2uJgH+zGb0QaeNPCXsRxDDXMNpegrzeMNmXccP+C9B7cD2iSdtN6Z0hvP1zYmDn4dhi
	 y1kpaB7EoVHDuQhcp+LufPW2atBqjDKiv6Njlksvv9q+1q1OrJ9b9mscVcZe4trBfwIGP
	 WZGfTa4Fa+GGRYbmSepVtC6urvIZaJe8LeI6fEwmnd91pQdJNY0se6+DQK/x75xWDfUIv
	 SVyWAm1Vjuh/s2qjmldZMgTI658ajEtFNN2w+V6onmVVoGorgLeQ8rRtLtT3vGqiYew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cZqrPYt/LIWLbNKapJ96Yo45uPp5EqS/92iII+siF2w=;
	b=IQCm7vZzcyJy7l/GeE0AtlqkNlYVd6i0HBapkeZHS+K83LrE9oiu1AJxnsj/dsfij1c5
	 OqEqXslSts4xfPWLLW6g8+PJdQ8LUpP39hWz/tztKZL5anADrlIxSQnXxHHNZWINrzyEQ
	 g+zR3/iJhGE4oehVQc9ao0vQjSrBUeRyD1gws95wReUvkMX9KwAIvJJLsqN6kXK5KWdAw
	 Eq/9Z0Tsfi2NuErGtTmNwxXobCfn1xC8tdTDbMuCVkFquG1dUo+lECaojRsDvK6fL5cr9
	 LOMfyCGykRm/b7dpB2NYuh/BMVeRwH66sfc6YuLY1L0Mw1v/WS0BQBFLNtUmHme5H/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbNvKGYe;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D377606A31F
	for <linux-integrity@vger.kernel.org>; Tue, 29 Dec 2026 04:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D377606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbNvKGYe
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f72cbf9d45so40468805ad.0
        for <linux-integrity@vger.kernel.org>; Mon, 28 Dec 2026 20:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519386; x=1799124186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cZqrPYt/LIWLbNKapJ96Yo45uPp5EqS/92iII+siF2w=;
        b=WbNvKGYekm85z5aaMRg7wOIEbRdbrUgPRzzyd6DDrp5sYZDiJo+4jMw5E4OfKVvtdN
         83xtqB49qnOFCd7Fd//vFNgwzRTVm1F9L6imFMA3T8CVWZ8N7ZJtXrc778kqfU50JS3u
         k2snQtlvpDG+Am8jtXb5Ap0Y25Gu3ODMYNEW1V9Ws7P/h1A9FSXpHfl/s/Lr7JBO3ChX
         dTEX5o1by0r0sb3Iq48ZxLKe8d8r28ApXdlsep009PdboiJwrVroTzOIv3cs1oheNzit
         8cZVy/XLlJwGOqoemxXuf4pSIg5fFRoT73FjTALTP1Uri/VSWJ0k01vB4UWculgYHlgq
         fGLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519386; x=1799124186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cZqrPYt/LIWLbNKapJ96Yo45uPp5EqS/92iII+siF2w=;
        b=jsZKD8iBRVH6UrKUYI6XFfk9QY30j6IwYY13htxVC1fdO40eIoaUPpx5i5WC3iEMzx
         k4m3CJ/6pTR31ihDixRxrwBLg7ax90vxxSwElOB9Avdj7CZVS4kEBfzE/mswJt8gV17R
         72uKrk1KN+gIlavY4gPleiSUWaFvU+JjgpFfVBO5uYtGSKX8/eZlTJQKGVmWJXQ99Vvt
         1N+Ainj0tT8bOu338JqcKG567BzPy1rDwCYUVNpj0WOPycZD6CNmDBNOfsI9x9xEhriY
         G/ZJaJMOpsamSnCZk6DPKfJ778B84zJW2zUgVyJ5l0rY2kRcPgCbav3dpkKPPW5oZmZ7
         YfJg==
X-Forwarded-Encrypted: i=1; AL+hErGAl2h9ZpQVx56O6cWYT3HbfDnMkHYdLXdwTUOTQ+MjzzM+OmwCkS++TCblCgEwwrKvb+WGj4WPSvX4+tCAVoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmOvlhva5X0ly1C98MAKx/RBR8U0nI63T2lEYBKop8kMo6NchD
	PmvhdGmh7Khme/oU3glVDnlumlywsWO+Ne2SQy6WKz/y2zNoCoS07Fqx
X-Gm-Gg: AZFdTZdXII0Fom7P/b+c6Gk/dayKJ2GrGr9/stfZ2M2acFgYUNMhJ2tz8TS5a3UFiok
	R6TJ3fHDHLKI5PsCwc2pgUeQTWsGsSTmAe8SOZBFnV8Y3N1EZiv4AySYQwApgLPeCtjHZ8m3rEN
	HCfwZAdfUQxSCTicuFHZ7IP6QypCn8zMu4jC+1gJ7dDZQSfZ12AnQzqUZD+lrnChaveEgQXdvfH
	8DG6v5LwEAV0MBIQy2+OwUb7+rRVvmD2K5uOb6CFSKW60WsAW8dMZ0QueWsrtb6AJwp/Jm3IkXI
	c3ZrrN4u2ob1Bqk9z2UHxnaunLuMrws+XCy5oZtfRK5t274rNenMynUPe7Q/MnXVlwuuubOMlOx
	g4kxPtKaaduXmw5UZkw4WGV4Th2gDLQFIwhq9SSMTKjgAgdiwtmlpWPZ4ZYswysdBz6ZH2xXWwO
	Mchz9MPDFBXClDkWTKnQG49zkODo7MHhNef8pnLUTxfRyv1eaUZ332O6NodYbXReuj50FuOziam
	LugpWINdIBO0oIoGaUEqp5URjY5mloJJfXvGI7nwIET3fDdOGYQZLNXbP1/5d1I3t3PCCZlNq/Z
	CYT7/ovk/GJkvBhM3DIgDbSX44Dpn7CuMHTjWufd/r0MFU+A6qzpnykWoQtbgYWHRjUR+EdDLYw
	vvEiXzPnQQU+dI5FUDnlVYHmIMeL3zUf6hrPqXQpRxxfCdO+R
X-Received: by 2002:a17:902:ef4e:b0:2f7:6f9a:34f3 with SMTP id d9443c01a7336-2f771d44023mr155502215ad.3.1798519385755;
        Mon, 28 Dec 2026 20:43:05 -0800 (PST)
Received: from nandan.localdomain (174-21-67-124.tukw.qwest.net. [174.21.67.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm196774535ad.52.2026.12.28.20.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:43:05 -0800 (PST)
From: Nandan Desai <nandan.recruit@gmail.com>
To: peterhuewe@gmx.de,
	jarkko@kernel.org
Cc: jgg@ziepe.ca,
	linux-integrity@vger.kernel.org
Subject: [PATCH] tpm: Fix use-after-free by delaying character device removal
Date: Mon, 28 Dec 2026 20:41:30 -0800
Message-ID: <20261229044130.2930603-1-nandan.recruit@gmail.com>
X-Mailer: git-send-email 2.43.0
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

tpm_del_char_device() calls cdev_device_del() before removing the chip
from the idr and draining operations under ops_sem. device_del() then
releases devres attached to chip->dev, including the TPM 2.0 command
attribute table allocated by tpm2_get_cc_attrs_tbl() with devm_kcalloc().

An operation admitted earlier by tpm_try_get_ops() holds a chip->dev
reference and ops_sem for reading. Neither prevents devres release. If
the operation is waiting for tpm_mutex while the chip is unbound, it can
later read the freed table. An asynchronous /dev/tpmrm0 command queued
behind a long-running /dev/tpm0 command reproduces:

  BUG: KASAN: slab-use-after-free in tpm2_find_cc+0x10b/0x130
  Workqueue: tpm_dev_wq tpm_dev_async_work
  Call Trace:
   tpm2_find_cc+0x10b/0x130
   tpm2_prepare_space+0x142/0x8a0
   tpm_dev_transmit.constprop.0+0x7b/0x260
   tpm_dev_async_work+0x11c/0x230
  Allocated by task 1:
   devm_kmalloc+0x73/0x230
   tpm2_get_cc_attrs_tbl+0xb7/0x610
  Freed by task 85:
   devres_release_all+0x10d/0x190
   device_del+0x5dc/0xd50
   cdev_device_del+0x1d/0x100
   tpm_chip_unregister+0xa1/0x290

Move cdev_device_del() after the ops_sem write-side drain and clearing
chip->ops. This keeps the command attribute table alive until admitted
operations finish; later attempts cannot acquire chip->ops. The chip
still leaves the idr before TPM2_Shutdown is sent.

Before the fix, the reproducer hit the UAF in a KASAN-enabled QEMU
guest using swtpm. Three runs with the fix had no KASAN report.

Fixes: 58472f5cd4f6f ("tpm: validate TPM 2.0 commands")
Cc: stable@vger.kernel.org
Signed-off-by: Nandan Desai <nandan.recruit@gmail.com>
---
 drivers/char/tpm/tpm-chip.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 0be5dbfaa..4b3f1a524 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -394,8 +394,6 @@ static int tpm_add_char_device(struct tpm_chip *chip)
 
 static void tpm_del_char_device(struct tpm_chip *chip)
 {
-	cdev_device_del(&chip->cdev, &chip->dev);
-
 	/* Make the chip unavailable. */
 	mutex_lock(&idr_lock);
 	idr_replace(&dev_nums_idr, NULL, chip->dev_num);
@@ -419,6 +417,8 @@ static void tpm_del_char_device(struct tpm_chip *chip)
 		chip->ops = NULL;
 	}
 	up_write(&chip->ops_sem);
+
+	cdev_device_del(&chip->cdev, &chip->dev);
 }
 
 static void tpm_del_legacy_sysfs(struct tpm_chip *chip)

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
