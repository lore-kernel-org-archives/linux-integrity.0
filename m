Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798580722;
	b=GWQADm1Nkj/A5ZCAvskOhdAloU0IurChzi6resEfDfOUJsu1MA+6IdfOV0rXoYfJNRpm
	 oDIHBVHCEqyl5IikwNzlxIDExq8c3Gy76SO9JzZJmW+1EAFRG1WXSZCTf1KZh8aBAS13r
	 Zb93XyjEAGE6ti5b6dPUP/yTNgPPj7f+AHRzI9WlVv1G+R+UIf/HlRPVPqGNTUW1DDQ2e
	 /Xd2sBvbG/xUTGUC/O7U2V5sRHH7y5Xo0wddHwqiTo3hQaeDDRpFZ3R4h+dIl0Jcu9v/5
	 9ZqShRbHp1RZwPmw/nJ4H1WiA5A0AZXfjSRyvtGRqiWgiURvxHx2+iZpIJXNpxUMhpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gau0JM5X6xqupdpmo2+SYkExQuNMcFGbqwt1ToYvLTs=;
	b=zVeO2ddgkaPOyO37KVRC+LJDygd143Z3gCD2PZbkBfeDrQtmBUIwAPOq8RpSNgJjrIEx
	 MRpb03mH2/VUVsz7rzDvvkPvt4vVTKqSbvsrkDxBvWOjJzbIsYSUEnVBTB8VDzNMU0HD5
	 cSDLlbrMA0kUhU9oEJJnPs98/4LIZUXFK6j80DZD0OE7Kc51uEEZHCd6qn4QHn32RoD8i
	 p0SI9THEuGB8agnynFBamgjbwWdpIxs3efAM8CpqxBW81HfQ9c1q3EAPQsU0NB63iuA/3
	 Qz7jDg2lmJ68XhUfMtEF2JBkmXt1nabDlcW5h5+GSpTTMggFejlLQXyGd2by90Hbc0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zT1f3yd+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB72606A31F
	for <linux-integrity@vger.kernel.org>; Tue, 29 Dec 2026 21:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zT1f3yd+
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-582f41d47d0so3849620b6e.0
        for <linux-integrity@vger.kernel.org>; Tue, 29 Dec 2026 13:45:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798580721; cv=none;
        d=google.com; s=arc-20260327;
        b=pHyRAWpJMe4D4TSx7nVtgmu7TByVHdhVISj4I8i/oqJqEuwJPT6GfF4WDwQ6G3cdTA
         XYF1kXH9u5SgJ7NHR3bLbK6FKdifDDjhG8F2GLbjkDDb/E2oTla7mi+KFc7dWmDu+d4b
         dKc8Sa5CDszaJ2k5j/+gy/UIAWtyOEEAKD8UmbJAA0r2B+b6MWBGIIp/X3RHIAHQaJcb
         KAIpTQYYpEPrFgndnUIZzC6Q3jx/JS99ykvi6XJEwrftsnXByTtREnHeJvLZJPp6qQiD
         UZr6nSdBkh9j+AYD8y4pkpZu5AR+7CRuqm7AVjXt7/0ZSbVgv8JqpoqqlST60KI+tcF8
         YXVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gau0JM5X6xqupdpmo2+SYkExQuNMcFGbqwt1ToYvLTs=;
        fh=TKtlEvspmBbuUWS3JGzLPYMe5lMLbYsU1M2TaCjvu6c=;
        b=HDLjZT8yxYp75m3kj5BJNPzaY5zUU7Wj37ovLREcDu8hSuTcKGgCaS3ARhZ8L6QL0T
         P9zjx/G1g03QWsMixRNT0J6CxkOKZlKRC0YLdgB2/egK0ouITsJLD04nfPyWuMxBBGdI
         KkdXrDXtzUQe5RgvJZY06VgCrq+rcSutR80mQ9JP7Oot9Zm6yQs4ln/RBS0lLHKhArlq
         W0dFzl9KJxoQd/V/kvJuBrgIdwZqfvtJzMpQviePnYkj8mXSlFqrImdW6F5EvFlb+YSV
         Qdi6Acxdo/9MR2xdZmIYFnIDQRIhqJlwNKYxer793V6DSE6N0S3PoedDTGuGPbQqi7Pv
         usKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798580721; x=1799185521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gau0JM5X6xqupdpmo2+SYkExQuNMcFGbqwt1ToYvLTs=;
        b=zT1f3yd+q2EcBUwBlDvlJY4iPZQBXcI4ezxv7hIBWqOACprWBrvC3981WQBKq4aAF8
         jk95+A+y0r0KLTxpHEJ7fiUhnWjCDy7yfnKxUsL7UlJdpWh41XRdiXiaJl22b9RWcSW/
         ztRpWX4WEfryTZleKwAXIjWG0DCzw5uIu2btUzzwgxeLmgoRRFR6xuhBF7cQJs63KQnX
         WFkNFzH2JCIdLzQ7nBxf0Z9KrwMlV8xg/fGXgYufGQmXkPZYB1buov69wrIQMVO1niaN
         qlqJUC0LBVeOYsKhVsCwtOBoCCygT6cAFUMJaNTYz27iOpdyrf/LfEtCBeGXO4/iuAuP
         QJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580721; x=1799185521;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gau0JM5X6xqupdpmo2+SYkExQuNMcFGbqwt1ToYvLTs=;
        b=eugoSeg8eetqYH5pOAcnjuxu2Uw88y4/mn+f1wb/z/rpUddO04JiIks7ffvYTeO5GG
         xYYYg96/CUy3vuDI+Jy5bS7kyWOudJ/Pml8Um0UD0pRw6N/FYLdh9IYv0DYMGeKPJDmd
         MASsW3z5PhDQvcaEZEEbEfUVmdNPO3mWZgAPRBi2Gl4BHNrdzDXAiUp24qiYghic3XzB
         cTVWdiAJ6TX240n0E3ajQZKp735u1ESlzJKssuRVepUo0M+evMnkm1GONvIMJPkkspVL
         I+FrlWHn2xe+mtWdnBK1EVyputrGYB6QXTaijxBAaLPQVRpPyWWvCUf2D0E1knePqour
         qwjQ==
X-Forwarded-Encrypted: i=1; AL+hErG7GDrrVRyUGdL3XMACJUsJBJjVgFgWVE+YmZ9jEBGBqQW4qWGpiVc6YP3Y/uJkuUnjFzeU2vszrBkU9tdVeoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSaGzClCnG9vDqli76tJb7kmxiB8b4kpXmH84kC6d5StEh4ABD
	uXp6FETlGAViJRdRo3xaLYAg6eopW3RqQwJTotwjSbfFRlVI7RvdU40/Ek0GLEDO9k2gl4yRAmT
	g5+YcJwCxIsTrFElX7jnTJiu5Q82kobHysr/eRHxkqQ==
X-Gm-Gg: AZFdTZd706LaG+IMe9TS1rWFtD1eq9C9KciY7F4d3o+cLroPvKZWcCOfF39xe+38wHr
	W9r2T9gIP0uB3LTGtRvMggkjz2MCHqw4QApDeHUVURS4p3o559QC7Fjozl6j+DPNRzTGsVmh9Zx
	GPei2PcPVcqeYOlhH2huQCxCibbP5j167AjkBPqt6Pv6Q3dS4634D/20g1Aq+d26/RUPax83tWo
	JHUpQvpFzv/+iJL7e3LMwyig3vkQvIjG3DtRyEw0RfU/y2tk++7KnA7RI+YjW+F0P4hMcIuxB7M
	H9EbdIm6rTK1STjMGrz70d8zRcPxWZKDoJN56TkThEfKInHtV7/Fe4zT8H/InNAopjRE1jtfLcG
	y0KKHid8I+/0g9pigItisEVA9CkAfSoiMxTYwo2O4XwjlRZLsCsB9wIq9KvpzvII7oLVode8/6l
	JN2Fyc6f07XXTutw==
X-Received: by 2002:a05:6808:c2d1:b0:4d6:93c3:3e8e with SMTP id
 5614622812f47-589a3ec2278mr19778360b6e.65.1798580720654; Tue, 29 Dec 2026
 13:45:20 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229044130.2930603-1-nandan.recruit@gmail.com> <4056f31cf52597187ca3ec525b86af1ee97bc9cf.camel@HansenPartnership.com>
In-Reply-To: <4056f31cf52597187ca3ec525b86af1ee97bc9cf.camel@HansenPartnership.com>
From: Nandan Desai <nandan.recruit@gmail.com>
Date: Tue, 29 Dec 2026 13:45:12 -0800
X-Gm-Features: Aa3M54paI-iui9YlmF8i-kGyp1C5RWsFeDineSf4TNm9YemoxN4mlKiQud-0TEA
Message-ID: <CAPWkg35K48ALaPVYPU0Yh4rk9OJgcNUK7pq16u-eUd0xjo6aKw@mail.gmail.com>
Subject: Re: [PATCH] tpm: Fix use-after-free by delaying character device removal
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: peterhuewe@gmx.de, jarkko@kernel.org, jgg@ziepe.ca, 
	linux-integrity@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resending the email in plain text; the list rejected the HTML version.)

Hi James,

Thanks for taking a look.

> Hey, you omit a critical fact here: the cdev_device_del is only the
> final put of chip->dev *if* there's been a final put of the pdev

You're right that cdev_device_del() need not drop the final reference
to chip->dev. The observed free does not depend on that final put:
cdev_device_del() calls device_del(&chip->dev), which calls
devres_release_all(&chip->dev) regardless of the device reference
count. The command attribute table is allocated with
devm_kcalloc(&chip->dev, ...). The KASAN free stack is:

   devres_release_all+0x10d/0x190
   device_del+0x63d/0xe80
   cdev_device_del+0x1d/0x100
   tpm_chip_unregister+0xa1/0x290
   tpm_tis_plat_remove+0x39/0x60
   platform_remove+0x5c/0x80
   device_remove+0xc2/0x160
   device_release_driver_internal+0x333/0x530

I can make this distinction clearer in a v2 changelog.

> this doesn't fix it because all the driver resources have already
> gone because the devm removals on the pdev have triggered

In the tested platform unbind path, tpm_tis_plat_remove() calls
tpm_chip_unregister() inside ->remove(). The driver core calls
device_remove() before device_unbind_cleanup(), which releases the
pdev devres. Thus the parent resources are still present while
tpm_chip_unregister() drains admitted operations on ops_sem. With
the patch, that drain also completes before device_del() frees
cc_attrs_tbl.

> The correct way to fix it would be to make chip->dev take a
> reference to its parent (the pdev), dump the devm triggered put and
> do the final put as the last statement in tpm_chip_unregister

A parent reference would not change when device_del(&chip->dev)
releases cc_attrs_tbl. Moving the final chip->dev put into
tpm_chip_unregister() also needs care: tpm_tis_remove() uses chip
after tpm_chip_unregister() returns.

Is there another removal path you have in mind where the parent
resources are released before tpm_chip_unregister() drains operations?

Regards,
Nandan


On Tue, Dec 29, 2026 at 6:39=E2=80=AFAM James Bottomley
<James.Bottomley@hansenpartnership.com> wrote:
>
> On Mon, 2026-12-28 at 20:41 -0800, Nandan Desai wrote:
> > tpm_del_char_device() calls cdev_device_del() before removing the
> > chip from the idr and draining operations under ops_sem. device_del()
> > then releases devres attached to chip->dev, including the TPM 2.0
> > command attribute table allocated by tpm2_get_cc_attrs_tbl() with
> > devm_kcalloc().
>
> Hey, you omit a critical fact here: the cdev_device_del is only the
> final put of chip->dev *if* there's been a final put of the pdev
> (because of the trigger in tpmm_chip_alloc does the put_device matching
> the one in device_initialize).
>
> > An operation admitted earlier by tpm_try_get_ops() holds a chip->dev
> > reference and ops_sem for reading. Neither prevents devres release.
> > If the operation is waiting for tpm_mutex while the chip is unbound,
> > it can later read the freed table. An asynchronous /dev/tpmrm0
> > command queued behind a long-running /dev/tpm0 command reproduces:
>
> If we actually care about this race (long running commands racing with
> tpm driver removal is a bit esoteric) then this doesn't fix it because
> all the driver resources have already gone because the devm removals on
> the pdev have triggered and we'll likely trip across a use after free
> somewhere in the driver regardless of what's going on with the
> attribute table.   The correct way to fix it would be to make chip->dev
> take a reference to its parent (the pdev), dump the devm triggered put
> and do the final put as the last statement in tpm_chip_unregister (or
> simply find which driver it is and make it call tpm_chip_unregister
> before the final put of the pdev).
>
> Regards,
>
> James
