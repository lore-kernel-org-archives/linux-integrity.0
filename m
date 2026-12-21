Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897379;
	b=BH617JwoEJsl5kw0QdM6v1xPzVzhnBvnjjYgKuRu3U5CznhQlE3WopTjMQSOlVIqXKK4
	 wIhA7zVVmVvXpibsxhh9LJ9jgsFWCzsVGmytMq5+vQee+ty3j3+1RsU3hKhG0yClHT0DZ
	 kz8u0VY9MKzSzc0Qwp/zVet3AiQvcSdISBHa0ymPUwpEhFuLqXfy5rgs3wMxpYhS/ndmh
	 nCeen8eKwb35O5XWPAVQghrxkWzMQC2p9vjP1bWgwZwjsZHWRAQRmQpHIqRGIuvxKcIT+
	 3k2BWd0crVVIMqmTcNSy9DDR5+ND0QDuUQjfxaOv8FrA3rQCBKO9ZQFOiERKQVR9ylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cen7euwG7DNQYtzRCQNBtweUDBIn/yEeca4pkqSxsuY=;
	b=0t4uzVmm+J5xh1Uvas0XC1S4zwG0IThq0Puzbcs2MY5ED8oH9BMemMNMXSGJ+1gQs6Q9
	 m6YdJPoaE7Jl++uqHyRavqjeah849RYEr0ipI1kPzPLpxwuwoeMoAZGZZJEdrBTZHp5tF
	 xTQa5YmoeG1vZzkuU/wXMgcXH7umVNQGkDisL1PWOSgKsFO9Y+JJePFtvfJGjkTHboaDi
	 AEJC3Zd3/6VCBgJYre54vmqqeUcwnbEEAegg/SEZVK7cejEn2L7Icopg+QT0PrXW123Ym
	 bRvnp5rrN3Ynsvo+4r8a3pO+wYB4mDr4qUNFu9KOMDnhYG1qw1oHNgVuZ4lKbQAwg8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvRJAPDT;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA4D606A333
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 23:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA4D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvRJAPDT
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-866744e30b7so163380a34.1
        for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897378; x=1798502178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cen7euwG7DNQYtzRCQNBtweUDBIn/yEeca4pkqSxsuY=;
        b=pvRJAPDT6o5fNiFnRH491fMK5XdEwtvMws+IJeKga/gAq9puKwO1BitpUdjHzEFRJR
         qNSbs8Fql9MTqBsctpbG6ZxN/XsDQY3c1YYMzsHlJuXpIjogc8vZP7/WZUufK2bbv2ds
         iegasxAo3/oNb+09oRnhdS7R+OiHq9AXKBshoQwa0hQ9a4P/n0kv1lrNnU3TWNPjw2e4
         txza/1cIwEXRH996Sfq5lS1RhID90JdeU1spSzQOm7K9dQIA836caU9B9EATz6CROevd
         2bQOnirh1nvYXFRqTGA7Vyk2f/qCIW119aIo28VMPNmokn1HTLtLF2/fgaqERbsa05vs
         imow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897378; x=1798502178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cen7euwG7DNQYtzRCQNBtweUDBIn/yEeca4pkqSxsuY=;
        b=e0xHlSeaxjcr8eGSo0+3+ecw2v6Bjx+gWxMtNVrm2F5a/VYBlJRox5ck4I8KbmsA6s
         h6uEfige7VfqUBjFFufGwKE6rvNWFwI/JJTYkro3D6iC2Zpb646ky1TVa6LeSEhtvZB/
         fzcqIB/ku20EzuWz1nE8+3amT4ZZ+3uNWyVL1P3kEXbIbdchgIIAvnBxCTzLlCPhi+Zn
         INkUHeIpoofs3EUf38C+0coZxH4JkktQH4cLmZUyeHD3Yku639MDX15T6WurU1qlKHSW
         MnTI99hNvxtWcVRCW97bDZWz/zuobg7A/OVMEbQ1DVjJi94TAIAgMsSZoA/h24j7XYWi
         UyIg==
X-Forwarded-Encrypted: i=1; AL+hErEmkQwP+nvFocCRFZMynKsNGWZskQQVfVX+ENcz4A717C6gVMTT5Boc3F08r7o5GgvO7a8jWzCpTT7+f6SW0yU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUFBMnMG6jJuvAfTriFCVKChJVVppX9yHrtx6Virrgu2gbEoF7
	ASL180+J1hZOpVHh5/3QLugndBloG+TKsbrcZxEgu/qnLZc+3nCuGlFW
X-Gm-Gg: AZFdTZeYC4HJ9hvLF4VzwTb+GCdgI4m5LNQvs+PG5D3eraGU+mZgvmJW0H+H42wRcks
	TebWBRMmZcoc8Yd3OvG4xqwhgUUP/7MVQdl9R4+fiX78FVD+XIiIVESSp0jtMOh2hDUJZy19Upm
	VYB3Pkicy6H+BRqfruvRZSnBT7L1/B7occ1+lTiGvU7y8lh4IirxPOlUTByDht3DDF0mXWtkC2B
	s6ZPF97PfDm2/N6+7y0piCmiPcM43MhvTMvYBMbSnY9NXbES3NUNn4YsVvVd6faspzhnszmeTuL
	oLphnKsdg24mydCoiz542txKgocpcJk0SMjuPQTt9lHxIHSq3Q+KZ2VyZHU+97oL3tBlxfH4wQr
	hhLXbd5383RBwNSdgWtu7iIR6ZLamjYIqkdotQdxaL31UtPadoJg8s0e5078x/9+w8acAy1Ddfs
	IzAwV7qa4Tns+noagzbqyYSZLBS0K/cduSr/qt17ABanoZTDPRjlAzv/5ewJhMOVpeElZYrq7Hl
	0e4EF+twklgXfv3YLgbv0J6Jxmalq1OYmN1k0OliiveyZinQL5EnnkObrX1rxhxbh2OBg3ZTpkM
	4PkzWiRvpLKIsQkq1gqBXcHAaSXAlFSQkGbFMhz1q2OzPU+7yUqwxZW0cDwW6wIerunZCzEx7rM
	VO1F7qI2gmMr6ezhIlouo/Slb65ehOiu6/SdnDv4=
X-Received: by 2002:a05:6820:607:b0:6f7:c0ec:1a66 with SMTP id 006d021491bc7-73ac45c5cf5mr291322eaf.29.1797897378162;
        Mon, 21 Dec 2026 15:56:18 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm6565976eaf.2.2026.12.21.15.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:17 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tpm: tpm_i2c_infineon: Fix locality leak on registration failure
Date: Mon, 21 Dec 2026 23:56:09 +0000
Message-ID: <20261221235609.1020626-1-bailuyao1997@gmail.com>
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

tpm_tis_i2c_init() claims locality 0 with request_locality() and gives
it up again on the out_release path when a later step fails. The result
of tpm_chip_register() is returned directly, though. If the
registration fails, for example because the TPM does not accept the
first command, the probe fails with locality 0 still active in the TPM.
It stays active until some later probe of the device: the driver has
no relinquish_locality callback that the TPM core could call, and
remove() does not run after a failed probe.

Go to out_release when tpm_chip_register() fails.

This was found with an experimental script that looks for probe
functions that return the result of their last registration call
directly although an earlier failure path in the same function releases
a resource. We wrote it for a research project that turns review
feedback on earlier kernel patches into search rules. The hit was then
checked by an AI code review agent, and I confirmed it by reading the
code.

I have no Infineon I2C TPM. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c with a test module that registers an I2C
adapter without hardware. The device on it answers TPM_ACCESS and
TPM_DID_VID like an SLB 9645 but never reports commandReady in TPM_STS,
so the unmodified driver claims the locality, recognises the chip, and
tpm_chip_register() fails ("A TPM error (-62) occurred attempting to
determine the timeouts"). Without this patch the driver does not write
activeLocality to TPM_ACCESS, and locality 0 is still active after the
failed probe. With this patch it is given up before the probe returns.
Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/char/tpm/tpm_i2c_infineon.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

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

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

