Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390648;
	b=quhv7d2nnhBc6FykIFG4Vo1NuuQyBDRsJlcRQrqStUOEC/Cp5HBp4xzyFhKNGWLJjuLb
	 5sr1++Xf+ANwfEagaWDxi7fSM6bmD0xe2MX3J123KH+vCveNH93b+hxc+39LXwlpvWSZx
	 okk1ReOBrc/OGhH/XzJMVrXTGFBD60jtto+1NiqwaR6k0fMEF0Bz+KImoxnOIbV12n+oW
	 j0PnxENb6VICCw3urJMy+yAi9w1wrYGXSvbOv9FOtYbHt+VzEyySbAwkm72LZQIsnTtUy
	 IkcjaogRPNsK/ow+o+HRxHuGpIkjamIdb+pjbMd9hf5UwfLrFhfvm3PJt1eEXgvBXdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U+B8zJt6s2EGqKJFOj8cIhSlDHxM7jc4f2NS4Enwa98=;
	b=usfIUDvBgClQyLP2MsmHWvjdFZIYSaZ86fDRKst4dBrCzcZobWhifrUTXZeYx39f9Wde
	 ApdjrmxseAciWYNrk907aOmvnTPY5ukiUzC9c427jl24RYvUK5UUrp6KncV8/I/LNBWfO
	 FYeL5covKNkACwcH1bgTfdD63+TejVSbKVI6kskX7fExj7v7Z0FsD3wNcNXTdFVoeuyv0
	 WwWa3UQSYa/kRg3vhPETtO47Pf8nTyrxzpkTeJnMy5q0kwCFIGHTjmsSX24PuX69/yBRK
	 zrlFayIQ+nKXAB9Slvt/O/8WjWcQh1CCN0IRgUssaSddjPestf4wzDTVl9pAL4f+XEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZkcOiwf;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C074606A337
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 13:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C074606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZkcOiwf
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso1286605eec.0
        for <linux-integrity@vger.kernel.org>; Fri, 04 Dec 2026 05:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390647; x=1796995447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+B8zJt6s2EGqKJFOj8cIhSlDHxM7jc4f2NS4Enwa98=;
        b=TZkcOiwfpsoFmJKa17fyoftmZqc9E8y6EK6LQrT6PKFt+pmcrHrIZnmbZ++51fzeVN
         AfiOAKQHAvr3ACxrHifyjgIrfwPXCCszWbqPD9lZCE8TSCuBTdoI4AxnxxklSNuYkvqg
         1hbPHrINk99L5L3zZhdDo9VHUQwgN654+h6ztCqumF1CtsBr0gQbzOLae3JrUvj84jLb
         T0EqVvWEIZ8MQYjrbiR/lJBfV8NX3NTAOsCq6w3nslWOkYxU3jeNsAgLtVRokRCzKUS+
         hVLU/KH6/Dj2W04+QUcmUKZw6GhYVqpsMl5mOoPUjV0i2mmfuRiq9di3WJc7oKXDkzs/
         l7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390647; x=1796995447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U+B8zJt6s2EGqKJFOj8cIhSlDHxM7jc4f2NS4Enwa98=;
        b=cSddonaGw6z4gqBUXs5LpU56xcDtS9ZmflOZ64EqR5cHJdDewGLlLluOwSHYmgNCu/
         jexX7KzuDjsVvzQ8llSz9ZXzwDWMMyUmixhHsMhB4NdJyuy4rfQGM3FhFRI2eKLerUn+
         gestWkEu4OJ7GAL7dQovgZB515ZbeV6ML71G3Y7kzww+NX3uYQXig+E2k8OSWhj5g4yC
         XdFummIgimk29mOxc3mpisYCR6i9vSaxWMyJwQrlhgOGuTShOQsPUeM1TNbpeRQIpKRi
         tniH2n0yp8XKXowSxkyaEF5WAKZDDbKcX4+isZXUIp4HgsgqnFqj6tn08HK+UFujtTxJ
         UkPw==
X-Forwarded-Encrypted: i=1; AL+hErEmYsfBbCOx9RD/+3/fBkVk058+nIg3f1Lwf/Ni3zn2z2OpcnWsLEO/B7nsvCR0W88kdmFD8br7B/xEABBHLJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjvKnMbX8xRyAAiHmIzeWzkq+7OHOAtENX2ManezSJJPokd5Jt
	OaigxDCN9582HSwK2mloAgfOZgSHz1tXFZjXsNXnbs5Z0YWM+GGr940=
X-Gm-Gg: AZFdTZd2NbBnYv4lAVXgw0Ym73fdppQnPBEo3wLw3MMatZudapcaJQc5AmP/tTnhLrC
	fqqubw71CVGjYyf26f+QNnUxTIv697hrETq53Xhm69EFJvqs1GEHudL6DonY6NoNaO9xSK0Rrys
	tJuua5/nzaFAAPH+JnPz6/z7mO3iKPFDRpWLdqglqUDLH7cGANFj+/Kus17O7n379bJYh7kMFIM
	O+fK7jB2nKb6gwiZbKpv6xdqrvQg+lm2p1agbck9ONI1C9EEaPvKmNfH1i59ay77m4vjSNI1FbM
	aQvr4op8RqBUB8MrTfGfoEjdUwJUhstthxk5j0K84ZBD0+ht1LwezF7cUDLgjJGs5MG8PVBM3kr
	gIMzqHq1TDGLgi6bOWgCpmtjv5G5a5y0KvJJPjpKPBLaLzWR/0qEouTbOuYEr5W4CKF2NPLQLPu
	sWuLkZCTpTfVsNdmyX+G/Jir86Sm9lWSw0qd1wCSajd3umwPsRf3Zw3RcucpTvNrGVYEGGp/wPa
	rUocNfCO1TZMqnWsE8gchPu5Iss1IQLijGydHzhexaaWj7DVX5++0I1VsXSHqeH7ClvGfThKMXf
	GyDZa50TzZaqTM2FPdv5GKEqibZobncnhKuOVh2htBToCxVdgoNsyfaUabrBkAY=
X-Received: by 2002:a05:693c:83dc:10b0:386:c3ab:ab7d with SMTP id 5a478bee46e88-38751fe20abmr2126645eec.3.1796390646330;
        Fri, 04 Dec 2026 05:24:06 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:24:05 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 12/14] hwmon/macsmc: add more types
Date: Fri,  4 Dec 2026 08:12:52 -0500
Message-ID: <20261204131619.5059-13-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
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

SMC keys come in many data types, and Intel Macs use a lot
that macsmc-hwmon couldn't read, such as the signed fixed
point types like sp1e.

Add support for the common integer and fixed point types,
and allow writing fan speeds.

Tested-by: Ihor Odainyi <pv4k@odayny.com>
Tested-by: Antoine Sidem <sidemantoine@gmail.com>
Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 drivers/hwmon/macsmc-hwmon.c | 310 +++++++++++++++++++++++++++++++++++
 1 file changed, 310 insertions(+)

diff --git a/drivers/hwmon/macsmc-hwmon.c b/drivers/hwmon/macsmc-hwmon.c
index 1500ec2cc..14b68cf8c 100644
--- a/drivers/hwmon/macsmc-hwmon.c
+++ b/drivers/hwmon/macsmc-hwmon.c
@@ -221,6 +221,313 @@ static int macsmc_hwmon_read_key(struct apple_smc *smc,
 			*val = (long)ioft;
 		break;
 	}
+	/* unsigned 8-bit integer */
+	case __SMC_KEY('u', 'i', '8', ' '): {
+		u8 ui8 = 0;
+
+		ret = apple_smc_read_u8(smc, sensor->macsmc_key, &ui8);
+		if (ret)
+			return ret;
+
+		*val = ui8 * scale;
+		break;
+	}
+	/* signed 8-bit integer */
+	case __SMC_KEY('s', 'i', '8', ' '): {
+		s8 si8 = 0;
+
+		ret = apple_smc_read_s8(smc, sensor->macsmc_key, &si8);
+		if (ret)
+			return ret;
+
+		*val = si8 * scale;
+		break;
+	}
+	/* unsigned 16-bit integer */
+	case __SMC_KEY('u', 'i', '1', '6'): {
+		u16 ui16 = 0;
+
+		ret = apple_smc_read_u16(smc, sensor->macsmc_key, &ui16);
+		if (ret)
+			return ret;
+
+		*val = (s64)ui16 * scale;
+		break;
+	}
+	/* signed 16-bit integer */
+	case __SMC_KEY('s', 'i', '1', '6'): {
+		s16 si16 = 0;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &si16);
+		if (ret)
+			return ret;
+
+		*val = (s64)si16 * scale;
+		break;
+	}
+	/* unsigned 32-bit integer */
+	case __SMC_KEY('u', 'i', '3', '2'): {
+		u32 ui32 = 0;
+
+		ret = apple_smc_read_u32(smc, sensor->macsmc_key, &ui32);
+		if (ret)
+			return ret;
+
+		*val = (s64)ui32 * scale;
+		break;
+	}
+	/* signed 32-bit integer */
+	case __SMC_KEY('s', 'i', '3', '2'): {
+		s32 si32;
+
+		ret = apple_smc_read_s32(smc, sensor->macsmc_key, &si32);
+		if (ret)
+			return ret;
+
+		*val = (s64)si32 * scale;
+		break;
+	}
+	/* 2.14 unsigned fixed point decimal */
+	case __SMC_KEY('f', 'p', '2', 'e'): {
+		u16 fp2e;
+
+		ret = apple_smc_read_u16(smc, sensor->macsmc_key, &fp2e);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)be16_to_cpu(fp2e), scale, BIT(14));
+		break;
+	}
+
+	/* 3.13 unsigned fixed point decimal */
+	case __SMC_KEY('f', 'p', '3', 'd'): {
+		u16 fp3d;
+
+		ret = apple_smc_read_u16(smc, sensor->macsmc_key, &fp3d);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)be16_to_cpu(fp3d), scale, BIT(13));
+		break;
+	}
+
+	/* 4.12 unsigned fixed point decimal */
+	case __SMC_KEY('f', 'p', '4', 'c'): {
+		u16 fp4c;
+
+		ret = apple_smc_read_u16(smc, sensor->macsmc_key, &fp4c);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)be16_to_cpu(fp4c), scale, BIT(12));
+		break;
+	}
+
+	/* 5.11 unsigned fixed point decimal */
+	case __SMC_KEY('f', 'p', '5', 'b'): {
+		u16 fp5b;
+
+		ret = apple_smc_read_u16(smc, sensor->macsmc_key, &fp5b);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)be16_to_cpu(fp5b), scale, BIT(11));
+		break;
+	}
+
+	/* 6.10 unsigned fixed point decimal */
+	case __SMC_KEY('f', 'p', '6', 'a'): {
+		u16 fp6a;
+
+		ret = apple_smc_read_u16(smc, sensor->macsmc_key, &fp6a);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)be16_to_cpu(fp6a), scale, BIT(10));
+		break;
+	}
+
+	/* 8.8 unsigned fixed point decimal */
+	case __SMC_KEY('f', 'p', '8', '8'): {
+		u16 fp88;
+
+		ret = apple_smc_read_u16(smc, sensor->macsmc_key, &fp88);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)be16_to_cpu(fp88), scale, BIT(8));
+		break;
+	}
+	/* 14.2 fixed point decimal */
+	case __SMC_KEY('f', 'p', 'e', '2'): {
+		/*
+		 * fpe2 is only used for fan stats and fan control
+		 * so precision is not needed
+		 */
+		u16 fpe2;
+
+		ret = apple_smc_read_u16(smc, sensor->macsmc_key, &fpe2);
+		if (ret)
+			return ret;
+
+		*val = (be16_to_cpu(fpe2) >> 2);
+		break;
+	}
+	/* 1.14 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', '1', 'e'): {
+		s16 sp1e;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &sp1e);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)(s16)be16_to_cpu(sp1e), scale, 1 << 14);
+		break;
+	}
+
+	/* 2.13 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', '2', 'd'): {
+		s16 sp2d;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &sp2d);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)(s16)be16_to_cpu(sp2d), scale, 1 << 13);
+		break;
+	}
+
+	/* 3.12 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', '3', 'c'): {
+		s16 sp3c;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &sp3c);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)(s16)be16_to_cpu(sp3c), scale, 1 << 12);
+		break;
+	}
+
+	/* 4.11 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', '4', 'b'): {
+		s16 sp4b;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &sp4b);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)(s16)be16_to_cpu(sp4b), scale, 1 << 11);
+		break;
+	}
+
+	/* 5.10 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', '5', 'a'): {
+		s16 sp5a;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &sp5a);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)(s16)be16_to_cpu(sp5a), scale, 1 << 10);
+		break;
+	}
+
+	/* 6.9 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', '6', '9'): {
+		s16 sp69;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &sp69);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)(s16)be16_to_cpu(sp69), scale, 1 << 9);
+		break;
+	}
+
+	/* 7.8 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', '7', '8'): {
+		s16 sp78;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &sp78);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)(s16)be16_to_cpu(sp78), scale, 1 << 8);
+		break;
+	}
+
+	/* 8.7 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', '8', '7'): {
+		s16 sp87;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &sp87);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)(s16)be16_to_cpu(sp87), scale, 1 << 7);
+		break;
+	}
+
+	/* 9.6 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', '9', '6'): {
+		s16 sp96;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &sp96);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)(s16)be16_to_cpu(sp96), scale, 1 << 6);
+		break;
+	}
+
+	/* 10.5 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', 'a', '5'): {
+		s16 spa5;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &spa5);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)(s16)be16_to_cpu(spa5), scale, 1 << 5);
+		break;
+	}
+
+	/* 12.3 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', 'c', '3'): {
+		s16 spc3;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &spc3);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)(s16)be16_to_cpu(spc3), scale, 1 << 3);
+		break;
+	}
+
+	/* 13.2 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', 'd', '2'): {
+		s16 spd2;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &spd2);
+		if (ret)
+			return ret;
+
+		*val = mult_frac((s64)(s16)be16_to_cpu(spd2), scale, 1 << 2);
+		break;
+	}
+
+	/* 15.0 signed fixed point decimal */
+	case __SMC_KEY('s', 'p', 'f', '0'): {
+		s16 spf0;
+
+		ret = apple_smc_read_s16(smc, sensor->macsmc_key, &spf0);
+		if (ret)
+			return ret;
+
+		*val = (s64)(s16)be16_to_cpu(spf0) * scale;
+		break;
+	}
 	default:
 		return -EOPNOTSUPP;
 	}
@@ -263,6 +570,9 @@ static int macsmc_hwmon_write_key(struct apple_smc *smc,
 	/* unsigned 8-bit integer */
 	case __SMC_KEY('u', 'i', '8', ' '):
 		return apple_smc_write_u8(smc, sensor->macsmc_key, val);
+	/* 14.2 fixed point decimal */
+	case __SMC_KEY('f', 'p', 'e', '2'):
+		return apple_smc_write_u16(smc, sensor->macsmc_key, cpu_to_be16(val << 2));
 	default:
 		return -EOPNOTSUPP;
 	}
-- 
2.55.0

