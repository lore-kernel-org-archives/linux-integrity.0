Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971586;
	b=odFiMvFi7LG6+Xv+UTXXY9X/cG0G7s5rzofqcSQa02ghsr1Xh9jI9EaVfat3kpWIL8k0
	 QPS9/1AnwP5XUBAeyVrqbuPCHXq8RG/ZJCXhJwnG3IT9NdSawI8G6a4NlMDceTIAHIzbB
	 ua4CxEKpiZ+cLVS7O2edK4Li4KSSsSYBBQj6Hcy8KVvOqGkWuMxo6a/T6BoFS2mgg8VSR
	 hRKTt16a4DtC2Jn9kxz3H4Ue0fNf97NP8EY673nraM14JPxKaOQ776p3f1v2yi/WzGGkR
	 t8MurKNIfEGh9cJqqLI6JlZEISS3S2uIpRbt3pZ2L2icGm0+23jVGpPPI4fL/KS7x/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Be80XnqCELdyWKkXHsclgLWBYrsDPbXQ11jSTFWOtx4=;
	b=hPVozAVniaA/dldYSPa2Q+3Q2mB3gIzVTxWV2AQDv4q35V8h7tjcuXntRZ0EuCPExPD3
	 9bl5UU+5u4i85oCGTFoVVQtdbaNWdxEYC9Cc7sm3Br1mFQjDhgoAH2PEJxWNz9zJJCY4L
	 TsIqTKszfCVnwO9WcMjvy/zIDGBL4Hl7ycb8vu4Q1ayJbaMwnYj/3l4vMFl58MiouXEjX
	 XSmxM3c1XlJTKuh5y29E08rYm2erYoE//AS49Y0idaeegRxyRhJyvNe2RdJqDImPTCjSY
	 STjsQ6FWfLLc2iN0dd+twd3EPR2wOjkah4tvSMuJQPYL14SCZaPQIqpAuvC4JxSAzfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVFaBXo3;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931E8606A339
	for <linux-integrity@vger.kernel.org>; Tue, 22 Dec 2026 20:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 931E8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVFaBXo3
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86672d0adb5so718341a34.1
        for <linux-integrity@vger.kernel.org>; Tue, 22 Dec 2026 12:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797971584; x=1798576384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Be80XnqCELdyWKkXHsclgLWBYrsDPbXQ11jSTFWOtx4=;
        b=DVFaBXo3Bt1UQopADjMbP/THDqUdmyYOQ/hBR13KgfRnxXB+m41CZlZ+tnnEdum+aQ
         orpLOMEJMRo2MPgNhVbXmj52u0skZVkLxBE9ckTwXx4KuCJzxfP2kuFQyUCREG6nVsnP
         ITfA6nRNNDqeEzLnJ3Ca67mP6foTwvAmODy+4Wd4ILGOtcFOww2Wl8NkyJUuL3qio1b6
         rrywpczc+51B0ZMOqOLpNrAVw1q8w+RdzquXCWGQWjGV4XPeSh8nmrccKUDjiDVlCF9U
         pcUMJTt+ewLlsWxrmYli/rvbpbvT7kadK1PcxP+/HLU5pGJJBFcmiBRLBaVwhhP4FalG
         rIRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971584; x=1798576384;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Be80XnqCELdyWKkXHsclgLWBYrsDPbXQ11jSTFWOtx4=;
        b=EpUTcJ7WoaPPp28kkAX425Y9o26wnpPYAEbZ2RbIhUJqRMhG0TsQl2K7xL96oV1e0X
         EhdnxDbKxzzy1eXkQdAyZJNlwlphtFf7Ad9hyk/14n15nykd9DX9/pe3Uv4Q9amrZoLV
         gJ+VKSLWwE0XJ5JjzJ7Er/+JKZk2imBM7YUOj4RzZzjlgySdmOYof41eiYV8tdcT27Uq
         GjRIA8XegaA9i/HYfq8fN8uCEkN4k6Wxq75JJxF7QRoRp2Xo1soq7PZjLhoCEdjLDnww
         fv/CLbxEV8qN+nr4+0elJ8sHp3R8BUQZ9J6jtrwItfAKvPFORANopljmBP3XfdAFX+ej
         yYLQ==
X-Forwarded-Encrypted: i=1; AL+hErEDLH7JBvDeRrV08rjEv4ZpfYw68A+xg3FDJ/40yqOlR5A/qzL67wG89ZqLG6YiUiG1GXjdAfx/WpyglMKj1sA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6JDELEx6qzHB9PQu/cvueYsMzvCcFlCvMfNoZmVGI04gs8c4h
	tZF18Qhm/26zn7uxrLpFSXt4QOB4urWxxYQXCwBXauJh+n7XMnsnDFxl
X-Gm-Gg: AZFdTZcFZZqwhUkjuElqatHJy1JIzB126TmbX0G4kV2c7tqWLCVah2acGszVqMkq0su
	F5w4eOhaPA+pnP02D/KShk6Tb0f/FuBOi0KRhFOVOqk4DY+5f/xYz49LtK6lZV7oePpVkf95bUX
	0wnEkTttSvJGAqwcHSQqGxxXeIhk3PJ596V3MYFsBbUevXXvLQKKPwCoSA+hdmaTBmyqzXFlb9I
	TS32aJv8wG4rdTZUzgzyEUSKl5B7ChtODMza5Inr1eTJ+xN5GHJSdUbMCpQjIpP/xDgH9slkClw
	b3RvhkVcfAmU1P3I0ppJysTy6b7i0+PoLBGJ4NRLKdDg86JgeUr+gjlhiRFzH8QGU0cJWh1FczD
	fNlY17k7i1zF6whHnQvS0niQ6Q1fbZTHsq+52sgTCSjU0D2UwHZZohf8PyEAVlu0kwakNN+j/GN
	zs8xkifIk5rvbCtIe8fWLTXVP+OBRLBW4RrpvfecrO2lLHwmj5I+x1JHoZ2b9DM8K5CP3aLMm11
	IIkbOIyVaCDSINPFyvl4b/LuGJ3gCxKSIOR3QQFCyETHaVSbcMj3pPErlw+np2tlQeFsFGFvH+t
	OypRDVEVqhP71Vill9p3ximJibvCDcLsbR5XSeNos7ftqd0fW41XcFXUkr/66v2vB55vv9Cug1L
	HUteu/GSVMtdFQE/W9OTFTpcG3vZBbI2AyhY4HDw=
X-Received: by 2002:a05:6808:6415:b0:580:4df0:4650 with SMTP id 5614622812f47-5899c7bb2d9mr2834572b6e.17.1797971584488;
        Tue, 22 Dec 2026 12:33:04 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669e8674sm7621590b6e.13.2026.12.22.12.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:04 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] tpm: tpm_i2c_infineon: Fix locality leak on registration failure
Date: Tue, 22 Dec 2026 20:32:52 +0000
Message-ID: <20261222203253.2452010-1-bailuyao1997@gmail.com>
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

tpm_tis_i2c_init() requests locality 0. The error paths after that
release it at the out_release label. The last step, however, returns
the result of tpm_chip_register() directly. If the registration fails,
for example because the first command times out, locality 0 stays
active until the device is probed again.

Go to out_release when tpm_chip_register() fails, like the other error
paths.

Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/char/tpm/tpm_i2c_infineon.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

Changes in v2:
- Rewrote the commit message; no code change. Thanks to Jarkko for the
  feedback.

v1: https://lore.kernel.org/r/20261221235609.1020626-1-bailuyao1997@gmail.com

I found the missing release with static analysis, and an AI coding
assistant drafted the code change. I don't have this TPM. I tested in
QEMU with a test module (also written with AI help) that emulates the
chip on a fake I2C adapter and makes tpm_chip_register() time out.
Without the patch locality 0 stays active after the failed probe. With
the patch it is released.

diff --git a/drivers/char/tpm/tpm_i2c_infineon.c b/drivers/char/tpm/tpm_i2c_infineon.c
index fffa235068df..55b9e52059d5 100644
--- a/drivers/char/tpm/tpm_i2c_infineon.c
+++ b/drivers/char/tpm/tpm_i2c_infineon.c
@@ -655,7 +655,11 @@ static int tpm_tis_i2c_init(struct device *dev)
 
 	tpm_dev.chip = chip;
 
-	return tpm_chip_register(chip);
+	rc = tpm_chip_register(chip);
+	if (rc)
+		goto out_release;
+
+	return 0;
 out_release:
 	release_locality(chip, tpm_dev.locality, 1);
 	tpm_dev.client = NULL;

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

