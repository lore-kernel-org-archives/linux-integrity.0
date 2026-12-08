Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720130;
	b=VMOsCCtS3iLC19zYf7dGGcZvNrnacrG2opoQdJt3FFnLU/wVqNAwwNeYSxJDlIlU+UTy
	 Bile8JGzVJqULXaD7ZJfCaSCGgk1KHE4d6Heq1ut0tF3RB22cA8/eFWfoV6BCVZIAWSPj
	 NH0uNAYPijGzg7yAbgqA1Ss+B57BqGVV3ZKMfr01eVT6DILng7c9LkOklEuMyjG3SdMHo
	 1jTdbY2Eph0V5r17hg2rFudFq7cYFEJ/jQsMumDFNwHffdxRvDCLaBjIDBfEmVRabB0TA
	 s7rHyutwUTCzRdikklG6R9yx5H2PlOyN4UzO8JmRHqgG1FaJw8DL+DiFftyDLLdAK/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=U+GC+6VBWbYyLTbtvpR23km7KRUPjmSjR3owIgXb7Ayu3vpvJAw/DWx+OsNLO5+05k5s
	 vwPICgmGAaQNgjsOICCzPiFfqqa99nZMPNPqjl8zW+P7/D4P2TmVnVx1WsaWYzNyiFJXm
	 FE9vVrPQt7wEIT5WTEUY7j7Jm+1lAcAfnRHXIxwvtGWeOuZ/bzPCSkqhAHadlYeTn6Vl9
	 lb89LKrZOIgzIS6WtLuXANIgRfraxJ3SA0w8ahBGEAUVJu6ZhYeH+EETLNX8eePvd3+Nf
	 dyLz69btfOGfIry48RbFMa3Yj2ReVxQGy4wT0Xt8u1XgkqLkxS9Fw3VHmUQ/W0DbhXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CB6606A335
	for <linux-integrity@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CB6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso7682449eec.0
        for <linux-integrity@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720129; x=1797324929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=q+AwdVHRius8tDAeVKTyjmaYYOGs1/SlmITZMuKKrxG76yuKt+WUEEZpfDyHKFoTlQ
         h8Yz+NfHAX9xHa1lqB9kqZFSh8kulZBHDBNsqfLWRjbuBYc35zwMQbbmW1fnpQXnKg9d
         6darqmRZKdPt/1zg3x6tp2V4bHSGgrghs1ERuMwKpdeMPgfzIb/GtesW4Pri8cPCo9Jm
         +55RpzqkA04J4VAdTm2Q98DC/2sECk4W6jXgVWIDPZnrpQZSPK4oLCwTJhLFRALpPkOf
         9a4BDRXVs3HLydE4lWlS61WXLhjs6VxyzHbAciUJENpycG2hPEypVJd5TtYRYNwoLy32
         BC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720129; x=1797324929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=dIdYFEooo1ni/6uGbiAfKE9y2vUIZ6VkuFozxw7O/xogkNE2yi1c92rH+7LLuwwY9Z
         Ijyankal81gp/YtxHo1SvIQwI8O1eN+TXI/+Fixm3JmU8BN8OfByKWw8cITEUAE2Al7Y
         TSWIrZiCl298e/kLIRgCVhssFVEz30bH0iBBgNThiRo8nyqhaVhA4fXzHQ5WVu1E3b4C
         1z10vrPQ3j1jWPrsZ8wzDaJcO6QUNcS5BwTpdi4MI11yuO/K7muPieDx/8hsCfm2tTvx
         /6ui8/Xy8opqjZRw3+wAgq792fm+7RjaO3Drn8+Jjix07kIs/Mw9Tgt9KY3xUwrTclpv
         Hj8A==
X-Forwarded-Encrypted: i=1; AL+hErG+p7HL1v8AZRJVNsR+j3U+7pydGBBgRWSYRN5JFh8rgx18AAXMsEq5Xnhj31V0IKY9CRpg3E+J1Cnnjr+MhjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwxobbg+Ysx6piVIvZmMYZ8rhBVTsMlY0SMGLE6X9SI5lpIQi6
	9gep6+bf5eTX0VixhUZe5neGvdHki8aeExtDKHEovK+NRig/q8/ibFU=
X-Gm-Gg: AZFdTZdMzirX7D2Vdcs0D5PsoOzQZnvjve7yQx5eLSC/Wpv4kwsJ5FF6P0OtvIgI5VA
	OBQJnT4KZSmU5PPRsqr0GtmuwyXHYhjwUgkFLWFLK5C3uqIB3u8tmIEwC9vmxrcBUeEJ5Pm8H7Z
	ikTR+IuwIs5hwEZgnmUwE+w8aEl78npHXS73w1SmhG0uA5xec0u3WBpxmp5NYXW9+s6/UEuOTKt
	uAxQnMBpO60fE3LgClG4KpBXGNdj8KXxbF7Uip+aVG6ylAnokNuXJQ/KqxeXmIpXYRS/gMSIJkF
	Fnqj9UpJD4pE/Gq5HHUFHr4/k3Mu2vL0f+npzUc7E8z3FCcGuwzZlUv1ttZ9VsqF+kkO334xFf2
	z9HMdLdh/4NEDBH3Dt1lbZ+NkXNYNX4rSc3KdwoE5bhnJDLWKCd0KES2GN38O37hXLGtiQPOoe+
	lu+X2H5dAi0kxbGvR35JzO6fI4F8vucPQC3C+AwmQOTV3o/3qgKJ5qg8YINAZtBxxC1laiifrFP
	04fZQ7SPDkByV+Bk/5Uumd6bwT+25ZCkJrwKE8t9ibRlETR2535A3CP5Jh9numegh50g+U1CObl
	RRZ1V+50ZabD7N9MZbdvVyzpnd1URGfk+lzHbsP+WH45xivZpckHcxHuBrP3mj2aQA==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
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

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
