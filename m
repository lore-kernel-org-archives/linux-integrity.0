Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797069088;
	b=LFhvPiXDEBTmXkAUwyzJ3E1E4Sccrhtv9qOIPfoCyCb/sDShC7l8kEE3qmylZ573uD4C
	 kyatgHuJy9tTt1UNnvuXNV+TeLd6UzY+gelB9oe0W6acnuH/CY2PBNzkieAwzF7rA+ves
	 sHRxxr54XWbQPRaFLAFU1PScxKqh+wksFG/kTaFvgfM3gZm30q/3ACVKol1fRkw1e6A/r
	 DQvrTiMDhHWxcwuDLUx+3i5PHdDjh3KiTRkY/6eAt5+YmyipCPpw2rWwVwDz3c4t5Gejo
	 +nxvx0W1HOFDWiukp14xeyUT+Kdq/Xe3U5kX3Uuth/IrN3Mwj3bmNYf+a9zf9cxWyVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
	b=eZYJx5vWaDq0FPGHY/7HBmqh03fsc2QrRk8XxbMTaOy+vGWEDDveN+ajUKZ1nAgJS0nf
	 JGWDozbu0VkIDmDIKNACn3SgvXs7NCZEMjVsSn8lgT/U2Oes2ooBYn+nBgyFX8CYWp6uC
	 AcO6VwAxtFRLpGAkmvALH9A8drS/fn000fKnjxiqg+1FIke2KbROhFtRpQAtNvbTMxKmw
	 X2+pL+1aoxL8jw3mp9mj5E++nQxZxibEiVG4QL308QCPHweoUjSyLPteY6JFPgoBexNmL
	 aKNtRPTBQdpHb75iNl2ymclmcXwaOEHIl/f2PK00H//dMp0ZFWa91krFCSDcAYI78Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=p3RTVPXv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56E8606A329
	for <linux-integrity@vger.kernel.org>; Sat, 12 Dec 2026 09:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B56E8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=p3RTVPXv
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67da7d18f2fso1869160d50.0
        for <linux-integrity@vger.kernel.org>; Sat, 12 Dec 2026 01:51:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797069087; cv=none;
        d=google.com; s=arc-20260327;
        b=Ipazx0SbpkHn8GOrj61lQRcMe1UTr8PCqOXkl8SwzA7DDB+NYcLnezOmaQi19K/PRt
         pWRrf8PoHM0lWgo5kG/uNRBApsSBV1lSB+nt0VacroJmVDGXXtfQwSEIvmBCH/otvaLu
         cQYQxV5EtoQe6krr0FuFI56xjcR0hlljU3Ak/o5u7lrjV3RJHs9Pbz4MqHKIdn46SZQn
         5j+zaoWmKm5ii5kgfgDleFCN78YiFdKz+e9dNQ5nV1zSVeT1AjrdJdO+/hfvdAt6R24J
         32kR/9/tT/0BgFbwcJgDcQ5EcSpCbiqm7CFwa4ZQMO7s3UiKx0FlsXamvsUrN2UgMmy7
         gweQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        fh=IpN8kpkLwBgxiZuHW/x/VR9lgXMpx5RhI8HDFqfEvxQ=;
        b=BklyuuHE8w7BRC7/JGSJdQoDwYKDvWjdYaUa3x8G6JZlHRPY8H8Gc2ZtcXOQLfiVVx
         OAxccXPi6Xnw81GPdYwlXgOv3/5s8qOmQvIs+nZIpuZj1WAou3DClD16yaONTUq4ebrf
         5GHzxwvmEsuAr1Jg2Lp4SyhQudxplC5PnQbuKDreNzJASvlUBHIHNQwopTUH3oiwFDpI
         HU2suc5eg/JxDzyDRuF9LsRLdAMOTg9rlFaXs8HyF7dj85sHh5v993vUDo3uL9eNjE+E
         aAoujseD0pgS2+eJ/sj1rkFeLfJDtE+xxm5nG/VKMsFTgoEGXeCWvvoNHkaihYRefuGC
         1rIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1797069087; x=1797673887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        b=p3RTVPXvyXn/4j7alxh4PsNUAFOQTXhPlw3LWpUrN0ZrlGK5wyqWMNJcF3hYwFITQC
         5z81V3vrSnQrx/209k0L57LldaHjfVyke5dIRjgAQnaxW7dTyXyA8dk1Y2J2DrytBB77
         BSDv4X4wyDus9rzvE1ED+4PNsba+BmODWpGvqm+orohcWfQEYHXO/nDiBIxsk4+novwg
         SL0IMmE4r/QskwDaeyOonkfFef5SbvJuU+7Otd2zHoH6kn+OhZxz2Kv/iyux10EjRih4
         W7rhCD7QBGvK+hApYAMkHTwARWfDhnz1U/dgo40yuw/uF4PHKyCAlvtcXoSrIWkK6AXi
         EGHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069087; x=1797673887;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        b=orOsfdbVQRdtFykBcZ+lYmS50EjTr28ac3DhBkaMtwa6R+/QCmYwAKZc+IVjWpvYBZ
         15I3wAJrYqjGR1lXvSPDCh8eIW92q+RROj7M8SSoK1gcudw2knfAOcckJCHnxadRyMy6
         J3ggez9A6pj0fdWRI3gO1F89g4Ii43TbrTFg7PoucO5aoHoQ41DP/1MKox7k0jL9PgE2
         syY4kpV6lAndz/Zll5A6mqF62ZuZnWeYGXSdfeP9/iLTEb6izCrx9JU22E5X2EKPIKgC
         sCTcxN9yBFpjMkAdpHhJUoD/OKnzjYqPsTo5o0V0J/LvHjcHLAgvqyVYa+mnPGPGENmG
         0XTg==
X-Forwarded-Encrypted: i=1; AL+hErFyYp8/gJLXD8MZBiJ7KKFUoDwfol+O0ntcPoW6VK8x9xQMDeHU6c3HF+Q/yCokVRffLaQmAMrnXQY3liFcmCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uENCy6FDkJd27dTZRNEA/ojsQdTzCmmRiQKw8vkT5SH9eyxvftQ
	1DeeqEgV3YFatIpZmh6l1hz7GvHNW9fPi2UHzxmZ0bd9iKJkICuwGGmwvOJJd8GNEke1LsXd1ff
	nkOXYwmtWVcRm6EpPI11jctM2y4O4rtQfpM29C++Sqgg=
X-Gm-Gg: AZFdTZcjPCkTje2fWd+uiFmdxHuS7pEZn2EMQpKW1aGhCRqGqCsRqmvHfbiuHGdGuMl
	w1HaANhqXjPCHLCIcOUDvVcfU8UDJ358PZ2fogxsoo3dbtaKzoaPhLh0KNB4iLR/NX4o5dIxxwd
	66puFg6Zd18EU0ESWj08FoOh33RUZ1tPpRFKTrkFUJSws6/WfSuQe6PKXw5HzWrXIqqesANKlyi
	liV6l/z9eP2CzAbqhL55rmn1XPOzOeJ/L1QiqoNQdPIfpiXvUh/1nXWIS+Qsqbu7C2DV5duwX7s
	yGzw7XE0PlEbYUMfnQxwn0mqADCWkfd9uYc4e48Qkcx0vMTNYbIWTF6LS/TD4FJYqr3uGpwQ/cL
	gy4AKHfkKJD0M+xWOKTNKjBf1+q8LH0prubr4KXzTphSaCGm7QdyREKCZDCf9WbBm/TZwMybUXN
	3SDAAXjU+6xQInuYxxnrTf7/k7uEKr3ZUIPQHyRA==
X-Received: by 2002:a05:690e:1c1f:b0:680:2dbf:4f0 with SMTP id
 956f58d0204a3-6805eaab753mr698957d50.1.1797069086680; Sat, 12 Dec 2026
 01:51:26 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 04:51:26 -0500
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261106200423.37769-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 04:51:26 -0500
X-Gm-Features: Aa3M54pKtOGZTXCQEYVH8oUrQPM1sGJ1rzkeZr3pByhRTTLIIu0LoeGHFwXyRiM
Message-ID: <CADaX-_Z6G+kN27BXVMye82vaXn3RmrXe4KPt5jjnATa4ZtvPvA@mail.gmail.com>
Subject: [PATCH] ima: do not trust the digest size returned by pkcs7_get_digest()
To: zohar@linux.ibm.com, roberto.sassu@huawei.com, dmitry.kasatkin@gmail.com
Cc: dhowells@redhat.com, lukas@wunner.de, ignat@linux.win, ampr.mhd@gmail.com, 
	eric.snowberg@oracle.com, bmeneg@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

ima_collect_modsig() ignores the return value of pkcs7_get_digest() and
stores whatever size it reports.  For an ML-DSA signer with signed
attributes pkcs7_get_digest() returns the whole attribute set, whose
length comes from the file, and ima_eventdigest_init_common() then
copies it into a fixed 201-byte stack buffer when the template has the
'd-modsig' field.  The measurement is taken before the signature is
appraised, so no valid signature is needed.

Accept the digest only when the call succeeded and its size matches the
reported hash algorithm; otherwise leave the modsig without a digest,
as already happens when pkcs7_get_digest() fails.

Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever
digestion it wants itself")
Cc: stable@vger.kernel.org # v7.0+
Assisted-by: LLM
Signed-off-by: Gy=C3=B6rgy Bolyki <bolyki@bolyki.eu>
---
This bounds the digest IMA accepts from pkcs7_get_digest(), so the stack
overflow in ima_eventdigest_init_common() is closed on the IMA side
whatever pkcs7_get_digest() returns. It is meant to sit alongside the
messageDigest fix David is preparing for pkcs7, not replace it. Tested
under UML with KASAN on mainline 0fbf78feb38a: the reproducer from my
earlier report gives a stack-out-of-bounds in
ima_eventdigest_init_common() without it and nothing with this patch
alone applied.

Also, my reply of 10 Dec on this thread went out as HTML and was
rejected by the lists; it only reached Muhammad and David.

diff --git a/security/integrity/ima/ima_modsig.c
b/security/integrity/ima/ima_modsig.c
index 632c746fd..d8d8c1254 100644
--- a/security/integrity/ima/ima_modsig.c
+++ b/security/integrity/ima/ima_modsig.c
@@ -114,6 +114,19 @@ void ima_collect_modsig(struct modsig *modsig,
const void *buf, loff_t size)
 	/* Ask the PKCS7 code to calculate the file hash. */
 	rc =3D pkcs7_get_digest(modsig->pkcs7_msg, &modsig->digest,
 			      &modsig->digest_size, &modsig->hash_algo);
+
+	/*
+	 * The 'd-modsig' template field and the blacklist check expect a real
+	 * digest.  Do not trust the size reported by the PKCS#7 code: drop
+	 * anything that is not exactly one digest of the reported algorithm.
+	 */
+	if (rc || modsig->hash_algo >=3D HASH_ALGO__LAST ||
+	    modsig->digest_size !=3D hash_digest_size[modsig->hash_algo]) {
+		pr_notice_once("modsig digest unavailable or malformed\n");
+		modsig->digest =3D NULL;
+		modsig->digest_size =3D 0;
+		modsig->hash_algo =3D HASH_ALGO__LAST;
+	}
 }

 int ima_modsig_verify(struct key *keyring, const struct modsig *modsig)
