Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387262;
	b=2765eeY44HQlTZM1oScpT0XvalpQ1pf1JPVvj7/ZnzgNX9Ae03aSUNeQBOlQ6N9lBnni
	 0/MTafHA3JcNzsCrDm47ecc0zCW6NISxqO56CJMGd/02y6Y0xBKJ4A2raugkiIMt52sMO
	 33XWRNfe3OF0oxINbWKRRWPuKU/XGjLx+7YGCwWxkfvfQXarLfuwigSBkO9AfY4n98sm5
	 a14UxKBvVvbDctFCLj8MZ/PIKh0vmUPcQyCudYC5ay+vGBHv8MB5HeYPTaXhkqwDPb8fI
	 pkYGI7SE+zL81+jzcQpMI0v/+yMDCVfqsZfgfRG+6E4viCxY0ddTG2ponqk0lIypYeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EDETF8r9nxsGTN5SXXT6bJon8vwVOKZDrF6v7JYoGck=;
	b=DWgrec5LZowifLtoay3IxeB09cCevJIX1ZRAjfvIagHBWLD+zk0LQLWAe2c7RnPQaw/n
	 rp2YxrLVygrscXcDjKRzIMw4zZT0+CLvT6xBDyI7iZCpN5MKGMeBdzNmx7pngAutihJnI
	 K+6hyt4ScWQGxvv0KZJlpoYkJDjHJspkGZ7aRINRVHOyATx06hnTjc7P7jawwMXXWVrPk
	 5NAWyYuJ59a0LHl5DZHbFKq1PnfYCacdP2d0UJmAFJ8OXZmhpJ2DxE577QU+nLf8CXTpM
	 2ma7BKgu4JGJxzIFJmDD/PnKIbBapUeZC6HVNck2Nvcaqm7j7ioRlCZb2N6/jmLSa6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOHFFxGC;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE1F606A321
	for <linux-integrity@vger.kernel.org>; Wed, 16 Dec 2026 02:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE1F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOHFFxGC
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b7a47e4595so18034227b3.0
        for <linux-integrity@vger.kernel.org>; Tue, 15 Dec 2026 18:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797387261; x=1797992061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EDETF8r9nxsGTN5SXXT6bJon8vwVOKZDrF6v7JYoGck=;
        b=SOHFFxGCw5a/pVSfqx6D0Rv8aJ0H6wesL9LQfOKASvk1Nz+5sgF5D3aCmAmb2dNC0O
         AmJwdnalKdrKdlIt6FecW2PZymHpphoUudbjpsO1O0XSRfFz/Srfh9Lx5UifFZNIrncN
         CmFZsH6+6tg9PX5F4FluVYXtZ8z8hG28Bw8zaTdncvd7OGcM8SgVECbiK9to2ZDoCcc0
         ArYaCrdmJm8Zug7SNFp3Bgx20icPdTyxmlUq3gew4ETvhiEnH8ztvrNdPWhzPycJ04p3
         SPV2o3zxCqbsMgYW6A5N3FbmZahlLcJZ7xyRH+KNrIT0TiMJ2qQkQfswVte/TW9YONqe
         EAWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387261; x=1797992061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDETF8r9nxsGTN5SXXT6bJon8vwVOKZDrF6v7JYoGck=;
        b=rgiSS3aUIzatcsI8xvtc9OW8unkFytqUfoyC3v/qEuQy/SK7QdqnYsOVi29f73YB+J
         n+AmScTrDQBg06TSaon4dEVDtbVz0+AsRLkylGLhIooMs40cYcYrFMRwDwrAjWxLpaXS
         iJGpg8F/ySoTtm7//Eh08pT9fz3DgHDS5KW4nEUlGxNCqEvytA3p8UgD1ZoIfBl3LGCA
         KPS19uhFShc6zOBOcHBreUefuyYWEpqLyjRmwSjLWsTMpPnkkil7SGPzn+Mhyoxy6Ebj
         6+fOywTVCjy1a50HGhk0NTgxng4qksmX9XDOm/sx/4YRnyO6HjSOH6bw64pNdsnZT7zj
         Btww==
X-Forwarded-Encrypted: i=1; AL+hErH+N9yCFXaqGj704Kcgud/HGlLifw9an/W+1SOzO0uDAR1IKXuktjUAnFL1Gk4JDXnuSAEx7hLsX+iIjZjZvvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEapWNfqxzsShQFjW3k1/ls1MShzx7ZxbvsICMFEO0VfIHeyuMv
	J26s8PRC9c5W0CVSz1cnWHVrOMMZhg9TiQXxoxgDpRYDu7rxB+nGSVTct0jncQpTkpE=
X-Gm-Gg: AZFdTZcq1w3lJ3C7Kj1BD47G37tmmY40IW2S/Dtg4qqy0zY5sAGFqr5xy0zLacPp7E6
	sGB+iMKD6D0RcaGhaDtJthRVIbNjl2mjj1TIGzaD449iF1SMUfApVruWATCH0TBP+FZA8Fxr2A9
	COOTkhHTXnAWPWYBysQhAPeydXnSUJa9zu2wrCLn8hr78G8fTxL0onlmTe6r1FZ/xxo1LeSobjo
	rS8TNLU2n8F/MzXx6y17MqteA1D1nGViaj0h+ODGzUaxagQGQqwl42sMSuUaLDcYlW/FwmsFPSb
	p3gwbobmssyGOWPf77uAPIEhhwzh7ZidCtrRyfteQXzOEuDJXo4DfRX+bKAjyPBF6Vqm89vIbSm
	8iMQm+XgsUQxUDZomrMGfw3V1YbWHf1AEqFVJEKEObr1+lE+HqTpkHWf/hhLrqEIgNGku9pGaWK
	SpWcXNEHWaYEP6/AAdhEuSIuWYB23j8iWWqIN6VmkKyvKsngHtYsN8bSy80l8i+N316xwltDY8n
	M+b+rHRvRGbXBpITwpgScOpbsFAgIUobX8+36dOKWK5vog8YY6ypK6xJwDM6WoAS95VO9HFBfjr
	rLyuCBKZLaYt3ZXbKt3+YNA3EM3DRvvoUzKNwKr5Q3zPQCqOwWfAWZBAo4tuWe0gMp0Vfp+ZyYS
	53/6Nhl9COVlMDr7jnsnCfTyNFcSXvLh1ti4o
X-Received: by 2002:a05:690c:698b:b0:8ae:b617:712d with SMTP id 00721157ae682-8b7bf567129mr2297947b3.13.1797387261329;
        Tue, 15 Dec 2026 18:14:21 -0800 (PST)
Received: from cachyos-x8664 ([186.32.200.69])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8463192sm17653717b3.31.2026.12.15.18.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:14:20 -0800 (PST)
From: Snider Calvo Quiros <sniderquiros5@gmail.com>
To: rafael@kernel.org
Cc: lenb@kernel.org,
	jarkko@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	Snider Calvo Quiros <sniderquiros5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ACPI: PNP: Do not claim MSFT0101 CRB TPM devices
Date: Tue, 15 Dec 2026 20:14:14 -0600
Message-ID: <20261216021414.9895-1-sniderquiros5@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Commit 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
made tpm_crb bind to the platform device created by
acpi_default_enumeration() instead of to the ACPI device directly.
Some firmware, such as the Gigabyte GA-H110M-H (Intel PTT, BIOS F28b),
describes the TPM with _HID MSFT0101 and _CID PNP0C31.

PNP0C31 is listed in acpi_pnp_device_ids[], so acpi_pnp_attach() claims
the device and acpi_bus_attach() skips acpi_default_enumeration(). No
platform device is created, tpm_crb never probes and /dev/tpm0 does not
exist. The same machine has a working TPM 2.0 on 6.18 and none on 7.3.x.

Do not attach the PNP handler to MSFT0101 devices unless the TPM2 table
selects ACPI_TPM2_MEMORY_MAPPED, the only start method that tpm_crb
rejects and leaves to the FIFO driver.

Tested on a GA-H110M-H (i7-7700) with downstream CachyOS 7.3.8 and
7.3.9 trees. Without the patch /sys/class/tpm is empty and MSFT0101:00
stays on the PNP bus with no driver bound. With the patch tpm_crb_acpi
binds it, /dev/tpm0 and /dev/tpmrm0 appear, tpm_version_major is 2 and
tpm2_getrandom works across 11 boots (cold boots and reboots).
drivers/acpi/acpi_pnp.o builds without warnings with W=1 on mainline.
Not tested: the FIFO path (no hardware; behaviour unchanged by
construction) and suspend/resume (the out-of-tree NVIDIA driver aborts
suspend on this machine).

Tool use: the root-cause analysis, the acpi_pnp_tpm_is_crb() helper and
this changelog were developed with AI coding assistants: Antigravity
(model: Gemini 4 Hydrogen) and Claude (Claude Sonnet 5.5). Antigravity
read the kernel tree and produced the patch, starting from a helper
outline proposed by Claude, which only saw the dmesg/sysfs output and
code fragments I pasted. I asked them to trace why the device stays on
the PNP bus and to propose a narrowly scoped fix. I reviewed the patch
myself, built and booted it and ran the tests above.

Fixes: 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
Cc: stable@vger.kernel.org # v7.1+
Link: https://github.com/CachyOS/linux-cachyos/issues/1200
Signed-off-by: Snider Calvo Quiros <sniderquiros5@gmail.com>
---
 drivers/acpi/acpi_pnp.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/acpi/acpi_pnp.c b/drivers/acpi/acpi_pnp.c
index da886923b008..f3d5a4e8be4a 100644
--- a/drivers/acpi/acpi_pnp.c
+++ b/drivers/acpi/acpi_pnp.c
@@ -339,9 +339,32 @@ static bool acpi_pnp_match(const char *idstr, const struct acpi_device_id **matc
 	return false;
 }
 
+static bool acpi_pnp_tpm_is_crb(struct acpi_device *adev)
+{
+	struct acpi_table_tpm2 *tbl;
+	acpi_status status;
+	bool is_crb;
+
+	if (strcmp(acpi_device_hid(adev), "MSFT0101"))
+		return false;
+
+	status = acpi_get_table(ACPI_SIG_TPM2, 0,
+				(struct acpi_table_header **)&tbl);
+	if (ACPI_FAILURE(status) || tbl->header.length < sizeof(*tbl))
+		return false;
+
+	is_crb = tbl->start_method != ACPI_TPM2_MEMORY_MAPPED;
+	acpi_put_table((struct acpi_table_header *)tbl);
+
+	return is_crb;
+}
+
 static int acpi_pnp_attach(struct acpi_device *adev,
 			   const struct acpi_device_id *id)
 {
+	if (acpi_pnp_tpm_is_crb(adev))
+		return 0;
+
 	return true;
 }
 
-- 
2.56.1

