Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814684;
	b=zISHKfaLll+f3d6+AMXxzt7HEcJEZghv0Or7Qfuk+9yYYSD8sKkEQUdTJPkhvkvHZkda
	 3EqfhBAkCMTGyw50NQwjUZB2HUAdcvuPOTsIzP88xXToA2OXMgV17+Yd5MTmLmZBHwYpG
	 SRSzXi/ChqSkKwT/XBB4tnlJJN46G0RJJhJJctyqSxvnLG+O3SMAeFR2sdECULo4WJq12
	 sG0TiUDgDcPHsu6neuW7bCakWRPkcnbiNrFoqZigdU1Av4APgoB+Me0ehFilMsncrtDTY
	 gYPsmcbUlSYr4sR90kAitidmsoDUmhXmUgcFsCLP6T/ZjKUDJFlFz4+rJ2H7AWCD4kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
	b=fUg5g74JHbM4Hus6HCcM9RhbV2bVqn5oyoM+Y0LBzFzyBzMSxkBWuH88A6w8Rgr4Hvt7
	 Vt65VHmagluJYY8qtAqA9lS64PGrZpQS6h5BB6QsfnQL/2VirKny7c8Y9zB6UGtLwImaW
	 oBpU0siZMl4LeNUfjzyw+aR8a4tQITEMs9yNqOk6Ni+YRwuT18ULPQSdAvh2tWY7+YIB1
	 NuqcQfMPsvNsmcCftG2e2Cf19YpB3o2gd9aqbjwO7GrVl3daSMUNdpZW8GZxES0I8VYki
	 JWS+T8VXfah0epIh7v0QBP8Y1VtPyqsYM5JhTfyPEPIxlR4pyCJ+UDcKfRwRzk5eIlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0kiBN26;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3EB606A330
	for <linux-integrity@vger.kernel.org>; Wed,  9 Dec 2026 11:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA3EB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0kiBN26
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so938744e87.1
        for <linux-integrity@vger.kernel.org>; Wed, 09 Dec 2026 03:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814682; x=1797419482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
        b=L0kiBN26/FEZk3Hn6J2euOx8HHTpvvusvNMLO9hsYRDB17GHD1SqpkgHvDU3Y6RY/4
         x2+9ihiAG/gLec4XKIVItCIC4UTMnf7gx/L5UjgG/EcEdanIYI4StMescaik8kTW4620
         oBmwOc51R7XZ+S/nxoqzFDWCQ7EnUgSLy4M03mU42Y4z6WwxDfeoRs2f+8uQhc/0yqfU
         QoHNanPjcFrmhd0WZiZdvjrt7bm38mqEhdKI3lpwNPJoHu597YJRvzpz3PF2yqIaXMsA
         V1eo1YEirl07vL3ZqBNcVi4oRsWqlnoxxT+4UHL7Y/VbS2brGfTDxlBU8BhsfzBmRu+/
         guZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814682; x=1797419482;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
        b=YuPlnjHnRGLvkeENWKwtnfwrgd38wiC1gNEMLbDB3F+efXMEwoQ9TpKHqY/UW9G3j6
         G9LJF05eHtH7Chm0tyXhsMAu/wUTCpTXBCiRDfydAfmFi4rHO4fu8zsjUEE9gRVtJk89
         PgmDzK9ufm6YEhqelPOM7UpehDR+GsGqerR6qwL+PX6DDPnCsOyBp5RioSSaij3C7oyy
         xU9ZW6+/Su8+hvJqJfIwJzjQbvhoOtIitQ/8jbh6sHKU/HAGb8FRVsLwJHrayV0WhFpQ
         XDM6EtM8YF2tyGBUxb3dYrhHN2hw82Ehu2gAEqH3iibdcdIpsVdZmD9IlaJzBEZ4ZXUK
         M22A==
X-Gm-Message-State: AB4q+uE2zpcv18/nYE3q0miyb1ylb1x75K7loaDMyXFognRrwYYPf63q
	aWso1k6IdAA8oJ6QXg0C4rH8i7K0cBm/rcjMMJUU9qBxikqnSFNGVLyt
X-Gm-Gg: AZFdTZfuK6SldJ06w6T2pU5j+sMSNEJe0qT/duQE9F4l4RRksT7jM8E0exsr+U1g45H
	u2rQqFRf4LGUM1xiHvhcSOLcYgq67q9PRtBcNh0ZLDeXzZVGuflF+ALTieqhlhtuY1GRmP/hZfc
	hqKJFKEEQRzSpTdNpAGF+jWX8KZMvzRP55HtZb79OQXw/o3VDt13agTuCKj7Gyvh31GV9Ir9s3v
	26dJbDEyUroFpjnvyloolxTyqlHvnlo41+DHj5SmK6fNzGf+Ha2VfC2W5/NWY6+yzJdDmFa2/oW
	PZhaQCMGVhiDr2hQbfWa7u5WkrLSYt6ildxaMugPizongJUdQiFs2uS4fA3kJdzzRE3rQv1Ai6x
	uxqhZYkG/0OKIDUVd1ljcxcDsvtOjPkbUws1lN+TnQaxjNSmHWPXfgtX3jTKa5HM4RsjzXJEE2b
	0ebYBaoEMwD5iW9jsgUK1GkozqegI3E9T/wT5AxzBVvbVkLsoMeE4NT3hWr+N3Gr5U2F5yUY7F7
	GL+AmAeAb3u5YXbPFdzYIYPaGiquopG97QBAV+ZPH/kf7IjCjZ3Y5qgljqnCOlzxHPeCdZHmY8R
	JDIo05ZiDJ0KsGSDYGNacz9mhxr5K+uN19zxwc2/BpkTK4F8d/7HoZ/01xiiuDfengTEmg==
X-Received: by 2002:a05:6512:308e:b0:5c3:a326:5e70 with SMTP id 2adb3069b0e04-5c3b4ba7d24mr685520e87.11.1796814681737;
        Wed, 09 Dec 2026 03:11:21 -0800 (PST)
Received: from fedora.domain.name ([217.218.153.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4595e4dsm484037e87.26.2026.12.09.03.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:11:21 -0800 (PST)
From: Muhammad Mahdi Amirpour <ampr.mhd@gmail.com>
To: dhowells@redhat.com
Cc: linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	bolyki@bolyki.eu
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms in pkcs7_get_digest()
Date: Wed,  9 Dec 2026 14:40:53 +0330
Message-ID: <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailer: git-send-email 2.56.0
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have now independently reproduced the stack-corruption issue on
mainline commit 0fbf78feb38a (7.4-rc5) using UML, GCC 16.2.1 and
OpenSSL 3.5.9.

I generated a harmless test module signed with ML-DSA-65. Its CMS
signature verifies successfully with OpenSSL. The CMS signed
attributes contain a custom 600-byte OCTET STRING attribute.

With temporary diagnostic instrumentation immediately before the
memcpy() in ima_eventdigest_init_common(), I observed:

    digestsize=735
    buffer_size=201
    offset=8

The following operation therefore writes 735 bytes into a 201-byte
stack buffer, starting at offset 8. The UML kernel subsequently
panics in ima_eventdigest_init_common(). Register and stack contents
contain repeated 0x4141414141414141 values from the test attribute.

The guest was booted with:

    ima_policy=tcb|secure_boot ima_template=ima-modsig

The test module was submitted using finit_module() inside UML.

The build had CONFIG_KASAN=y, CONFIG_KASAN_GENERIC=y and
CONFIG_KASAN_STACK=y enabled. However, this particular GCC 16 UML
run did not produce a KASAN diagnostic; I am reporting it as a
reproduced stack-corruption crash, not as an independent KASAN report.

The custom attribute produces a "PKCS7: Unknown OID" message, but
execution continues to the vulnerable IMA digest-copy path.

I can provide the complete reproducer source, signing helper,
module source, build and boot commands, and full kernel log privately
to maintainers. I have not attached binaries or private signing keys.

Regarding attribution: my November 6 v2 patch identified the
underlying incorrect digest handling for data-taking algorithms.
György Bolyki subsequently independently identified and demonstrated
the stack-overflow impact with a KASAN reproducer.

If the final fix uses a different implementation, I would appreciate
an appropriate Reported-by attribution for my original PKCS#7
finding, while also preserving György's attribution for the
stack-overflow report and KASAN reproduction.

I have read the proposed messageDigest-based approach and am happy
to help validate the final implementation.

Thanks,

Muhammad Mahdi Amirpour
