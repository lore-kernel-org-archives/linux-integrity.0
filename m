Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751483;
	b=NCJqj6o4TWOk1WICUgAKT2SCoPrr10Xi9ljspglLWq2amKjqfyLUsD9HUrfjzd1b47li
	 gb7YlLKxcZWF3kEPAOrzlfGmlIv+cH5KD0JQXkHJPg9B8T3x919BQZS6bG0+40BdZ4cH1
	 LoLTk6JCrmkmzMJ1mQzdaPELKsw7eXnRAcxumCIXO3IgsxS09cHeH/1GuKwCV9euHjHvO
	 B2DACaQrJZQso9gwJ9YX6zEWgle/skJuiczyJCigS24F9Pr7CkKof+KKYlKF8eUgntiex
	 IpZkEcX3MGT1Z2CcPhtMtiWQlw+RtL/XtuP+i5Fj6I6qfe6iKTlhXVq9umTRiGbIYYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ziUxpzU2aWAt0T32C6n+wZFhhjhIc4MdYOX1d69h9MQ=;
	b=Af08/vnIGflN/IBzWT55q0yZ9JSmhyfG8dy8g4kdP40g15lu0WGtewLnbm2vFlY+7rfQ
	 BqaFAqESqvXQ50zS3bT+DtPJuXq8pS4pW4UJk80QdKIPNL6JgxcwWwMey8UjWU5LE+RY8
	 7UXDCp6HRnwGES2yotlvWGwNTrXdvEoRuZo5EzNF+GEXm1TyLX8f2HjiAczidk82r1ErP
	 EYi9S8CScSHYXQZoHy5GkK7cK0IF0F2IeUxmFVipYAImRClmaPX8Z+5m6rZrGcBgsQ3Bu
	 9A7sYgBTr2EJiKLKU/6PLsQZQApasdSdXS5y4LhJ/OJTrpGjT3+5FAYXjdeD8n4zErg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vo7EnGGY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37564606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 07:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37564606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vo7EnGGY
Received: by mail-yx2-f6.google.com with SMTP id 00721157ae682-8b8fc002b83so47377b3.1
        for <linux-integrity@vger.kernel.org>; Sat, 19 Dec 2026 23:24:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751482; cv=none;
        d=google.com; s=arc-20260327;
        b=ltZhcjB465biegyankfOMbKHwDWLR8lJix1KshUh5483jnWGb7rVq40URP4xSLvB6a
         mZyp74roQwnG/1n2krkn/40b2t+mskF81vgu8ZgZsAqffjEmS2QkJEB68kXyTthqSF9a
         qMNGaOPP4iAcindXDXIxZiWxpbOgGW5x6euCd4WUVD+OP0kaCRYPg1ozY/FNE9yjt/I9
         tEioxDZV4HRuBx3ayd2FxnUP1i96Y4qyiuni2D7rOv8fW0S0BvqzJQ8VARXnqG9S9nDa
         gwvbjmG/0FtRUOAXwiiUM4QU+jCIPsX7LgiHKM7ZHzEwvHFKVf5L9m72SjdiPsGVmd0o
         JrKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ziUxpzU2aWAt0T32C6n+wZFhhjhIc4MdYOX1d69h9MQ=;
        fh=8F768ErTD8jE6MtFGkZ2mg8VMG/qNSe6QjvKvXDgxYQ=;
        b=ErhvfIlcOvFdNpYfNN2vlOzRUKjnFJ6fa9xN84ycgmDSdxV1STYASr0bYOpbg5gkim
         2p5yY4r2qZLZn6J02Rt9No+UWTQYMJl2jAJX0hEnDNAwsIrvpd7KybBzWW3nToqvRNyM
         GqMBbsp1iiPqYIsN9gU0Os6IOSJbJv8RM9PiUYrWBpYexyLq7rpoYo4Zkrdu7RbUhOdl
         hHXdYkE523S+otn+kNtakbP+MBKmO8uZPGP9Zp+AgLsHUhOnBAPtyM2kJloxMvLmZejU
         jj1ocxAOKLb3L6X6JFHqqIBcJcEpyEQ11aEVhZ8oMMFjR6qiVOg/g5w4jc0m2fkAN2uF
         p3hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751482; x=1798356282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ziUxpzU2aWAt0T32C6n+wZFhhjhIc4MdYOX1d69h9MQ=;
        b=vo7EnGGYrFKEm/buZxFtNXXUefHyDUgN7NbcdnE74JtcEIn/FmQX2Mk6Zl1hQKX3GV
         +vaY8gwTvI8Z8Y7miAFvRfk4+K4szzuCv1wB6NDM0ElfIdNgGy4Fc+ROxyRZAv14U4l4
         6iaqimSpsTNV1Uy7hK4azcHBvKHj1OKnLIuGQqXU4m6NoZuByXmeAvX5nDFpIXiIi3CL
         3IHb4/sMm8J5CyB0sTVgpm0+WSvptJAKVE3gUj12kxSSmffCkbSXp0pQnXICp6OEg7xB
         55on3awbiYnnASMhllRahaHFZ7Y0ORc8fpoTh5s9vXnqv+YkPKUbYZf7Nem+UoBHOuvr
         9SJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751482; x=1798356282;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ziUxpzU2aWAt0T32C6n+wZFhhjhIc4MdYOX1d69h9MQ=;
        b=wvgqsKmHIRAv4wxSIfU9e2SdrWzAS4k7Ecl5Ow28cSB64Pda5xPRTLPhE1nyEDPdzS
         KwSVg0h7P/lpj+VEhuODeK3i61Gj9p97wbM340ZDZkLaWsre+QAKDPI4tEFhbQfOf9ET
         KXIS4OKcfsuXK176QRW8IWuI0MoN4Z0I0nNk6mMH/3hA1GX18BqsJBB+Twf6KqGJFYnP
         opA/5QA2RNwPbLfxW9KztmCORg/nBK140wmQnwiwDbZHzANAQ0aPEMY/0guarcChtzEc
         J/bhG/Ff7jkQI/Etzlr2KBjFwRYaPCKbkIBEVkvef9WHCAKjEHegbE3maS8EqI8dXvJU
         PThw==
X-Forwarded-Encrypted: i=1; AL+hErFOZmc8nkMUgXy8Okoxw/QcoiaCoXL1KkRlAkB+SXPNZ5icxLwi3t59D/0vS6nnUhKFxr62KzwTEE2VFgayW3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgtpL1XqndL3XmscfhndL7ieY5NvOyG3/U7ef2PFw1ZSO4IglS
	xEO40Mk6HyPYFKvYSl09GKGqiNkELIeUENIgxqti5pXZOUrvy0twmu5gWYIsA3MdxkNBXSLSdqn
	zunngE4bdSmZynytFvwpnlAhP1Z2+xSE=
X-Gm-Gg: AZFdTZfXoJQxGjhtRp9SRth8w/MZVjezDhPdP4fP7kFsfKKqX9HZKrIf/uO0PBey5PT
	E1YOq0rmxPpph32YJxgUlfcj5Nse2LH5Kv5rL38+7syvVAqR8cSc19t4ViIxJekrRA5FWp20a4p
	P+e9xKdLxKImZ8ZMEb4PuU2o1XFitxjgcOfvtXmcfQ81zRNaYjCM0tWleN40Iuxbk0ydBFq7CKa
	SOgIgH8S1wzQ9D+aLMcptYqWaPAyus5QawIo4TrmOrjj9SYtoWQGs2XJZ7Wi3LzYnm8XPFQLwbn
	z1QkHfqmQTjhVAYMHMHpRD5AWw+68l719R8yTjcVTkXWsPP4Fum4gYPBtUpE+b7XwDQfZDF9e8t
	Gi0GguBl2UKt4+rgw6iux8kYuyyLcvfzoPG5oN0svzOGew+YKTIRDR9+F0mE4jtDNtsPUj3ODgy
	4T4cek
X-Received: by 2002:a05:690c:f09:b0:8b7:f009:2560 with SMTP id
 00721157ae682-8b8e341f1b0mr12501397b3.24.1797751482455; Sat, 19 Dec 2026
 23:24:42 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219081937.720847-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219081937.720847-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:24:31 +0800
X-Gm-Features: Aa3M54p5MxT_elZT9Xm1-WzosD4gIJGsINAO5Ij4Qj-gxlnati3i98fKmwLFrIM
Message-ID: <CAAwbnpd+QL3iApoSiNM7gUDDuXRZFMOyiuJ3BcbOXETScHJFMg@mail.gmail.com>
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
To: peterhuewe@gmx.de, jarkko@kernel.org
Cc: jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:19=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> An interrupt can arrive after the wait expires but before disable_irq().
> The handler also disables the IRQ, leaving its disable depth at two.
> After synchronizing with the handler, detect this race and balance the
> extra disable so future commands can enable interrupts.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait timeout")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/tpm/tpm_i2=
c_nuvoton.c
> --- a/drivers/char/tpm/tpm_i2c_nuvoton.c
> +++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
> @@ -184,6 +184,10 @@
>                         return 0;
>
>                 disable_irq(priv->irq);
> +               if (priv->intrs !=3D cur_intrs) {
> +                       enable_irq(priv->irq);
> +                       return 0;
> +               }
>                 if (rc < 0)
>                         return rc;
>         } else {
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
