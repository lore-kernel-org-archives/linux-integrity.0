Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798049373;
	b=14OhsgT2huVbhPdbAE3/hi/tmfuOM1cPb/HsS5EgzwqhVAlVVycCemYah3/IVKrTTCSc
	 xcyj/tUzTHTcXJSLQOuPev6fN7O3OUDdGshPzagQSl389jCa6ygYN0V3gqA3jCF8TQkv1
	 mdDOqU+XAaltwrQp4oR/9aZpEpyv3kaNxmdGLTfXjCM1WYQkUmzz4pTLyvrVDBtigUOCY
	 vx2JLSf+ZMCvXrrHgs2EcHMDVrcgnBnHAacxmrmePdKerOZA8s9jIkMgdBaMEvYZIrjwp
	 tBhYJoj6naHeY7Jf3qoLspu2JHgpiWCsaA13nx4stmvRcvn09JSpsZKZzUGSxJFQzbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OEaQCQn+b9vQbdCi20qjY2vakDlH0TABimStwbhYcXQ=;
	b=3X8lgqVeB7JUGgX+I5GOQGVm4qZcM2xAlmWXIxEOKNFzKKKkz+Hir4h8RBM3S/9a7jgX
	 FnEONfBiP/Z6E56wzr2OWu5mOjZkAXZihNS6fYijwQ6Qnq/Sc36sFhggog64+OkXfxZlC
	 kHOYgW3nqEZ4iY/Qbh/QE5tsdLjLQM5h7tSpVWYWrAzlxX9c4V9qcEzjuuGvDCl9sfHUP
	 /6eVHeovSPY7+HHm/SDDg0mEXReaMr9kr8VQMxgnMm4TCYtAYk4yL98THywd236n3kT0f
	 0w6MR9yOdhIsaRYSuHC+wqQZvmzmtQYv0Z3KK3BIGvAn5iPcqdypmx2Ubi2ypTRegiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKx0x1Ve;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAF0606A334
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 18:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AAF0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKx0x1Ve
Received: by mail-yx2-f6.google.com with SMTP id 00721157ae682-8b8e5ebfc0bso1155127b3.1
        for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 10:09:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798049372; cv=none;
        d=google.com; s=arc-20260327;
        b=P5sAf0Yav883VeycQKm+2w0BgIWfqrfhDZHStqow5C6irMoO0wJM7llik8FD/Asp7m
         1EiB4xBHX/wCflOOB0bQbvXiHA2TIBtGJFWCE/IjOFtdDvlv6LzPfBJ9eO9U9LcbwiH9
         90puzNn72Sn9NjyZ2Fz+9AgJopi6m4z3YypiiCfOWMmPlmBuNtPxpe3HNFzOUDxjEmVn
         2lGV5AGwB4RjOu1Vf43bKAFtr24tHwu4LuoGsXlo464dlquZCflXyvdQlbnFBGEoj1Uj
         3OIwDM2qA1QnJn+2AggnxlXbbM4Yd3OexYtq+DMsKmp+JANImbp8ydIetrGi7wrwPUaq
         +8Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OEaQCQn+b9vQbdCi20qjY2vakDlH0TABimStwbhYcXQ=;
        fh=8VX84iXscFauW4tnkCWJnpLyB5B6Sz8vm39LxcvecXE=;
        b=WrecFPYQDi2MN+3GO1eUQjT5O+quL8gDFxRuB3fOwxBVA2nfz7N1beDKdgb1m5U67M
         UFNDWM+kuU0ETh8sGThf1lgA85igqw01nAqWRg6ZJRwXN4qRGWjHP8vqpPdXB5L5nTsd
         kWLcqd2QL03/Cbv/g2g+Xrv0YHE7PDYdFY1j5eF1WoRPVasDc9SkxT2r0+hQ6k3Ch5Zl
         yxlX0qkTtWcJu/TOO7s8HwdYaMANSo6n1S/Xg31tfnTpkkK6JOK9AJss90UUytOZraeU
         4l8Mkjw0cqcpxYne6AUiii/k0eNOGWIOllBAXLOk0gIAa4wjdex6RfWWHhuSWBwFjamf
         ARzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798049372; x=1798654172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OEaQCQn+b9vQbdCi20qjY2vakDlH0TABimStwbhYcXQ=;
        b=aKx0x1Vet52ib3Fig1g5CXHMHf0uaCiwf/ljIe4TTIVivtFqAWJejx/sgc5pMT7YZO
         GYDPOpfdvDk/NfC5IDB3eU758JevLi9xd64biH1viV3dWhK9x1BTzrGiANPIlqwff0vX
         Ara4TW3gXs+cwysZOm5OuCtZrsdjeksldvpsCgSQpo8hYKoDYuZa5n4kLUfUDU1VrcHP
         9iK2+AgQZDEf5Lr66t46uksecVK0eLA7fhbMYqLHVWsguZGouNnLrKXQjrtP2w/Yg5nu
         4BrQ3UfOS3UYd0WbTI78au9WYYJUpP3Nc5BGAuPCB5XcO8tS2gQ/4utghjo+PSq9lLeb
         VX7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798049372; x=1798654172;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OEaQCQn+b9vQbdCi20qjY2vakDlH0TABimStwbhYcXQ=;
        b=HD6Coo8i1SZ8PLSTceSHTbvbwKAmiuW4PK+u5KjTLAJoe2YnlLmkOMkvACfAhbO4yi
         cp9wLmSGof36cWWpNUZd0vTYtSYNokwUGsQZ3icT2Mya5PkIAwut05aWm56hyg1kJko2
         co3Ij0OIxV2wimusGeEZNxWjXjnsrcfQJFgSmb8V3KTaHTFnZL9W6JNcsDZariPcyNqk
         Myx6fQYuQK9+QSxHbHlwxNpg9wnLjeD4wswhxn1/NToMbAMr249finrI3QTy7AC9jbdy
         fZ/46AhSCndGVtriT+3FfOLLdTZnwR8iPTNQtrfKW+LVv+yCEBQGNWd3nCae4IGZoCwM
         SLkQ==
X-Forwarded-Encrypted: i=1; AL+hErH6/cKid1/tONmOr7Hv8+Ap990dQb5iRhWSQPpHnIEXQlgrpLzChhlQhHpzx3HBuoqYZmGvRoMiPqrMk0weWS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBfz//pze551V2EhEQZualFJKGOYKIpdHMGvxQi8oWclMgKX7M
	C4IcwcGD7kuILdvXDGASSzgf7QkfP8lNUJ4wPlHsLbPqQKzZcZFcSHkCAjL98sRqIpkxYCq74AC
	Pg4IdW/nHtsAQD0HZ8zxwPQVEaI7ZxKk=
X-Gm-Gg: AZFdTZcwaGk82XZFFv2z7FLVEjwmixiL2jROLRHrbKq/jS4sARN6kyhU1of/6Nk+m2O
	c0JvAIv9PfCCjxjkwl/yFgDB9mwjWoT+03rIeyvG4MvS48V5tVP9slqxSV0jcPZn128eURQJbGs
	7LRwJHB9Mh6lgEqERGEoSfaDmbP4ugUc2Oq00vflzxd/Q3opgDzhQTSh8KgSZ0e5gd1a04dVAYL
	y32e7l3VwqSI9HHI759q6YRAfTpYBIVnAwiVHAfaypSR/uqFCjPv9ju8t9ibER0zbCvsFylcGwz
	lHJEffN7n/WkA6emiaQWmXhL0kxnvIUCubgHyRglQ/jXaamNKMcKnFxNC4bvAIYzSWMkMQFs4GY
	3zo6JfE1619Dx1GRgCnUSq7ZaTyEi/C8uqf4FWvDqtqpCWzrFQAUMVDrK9jmRQ/nad1FpEjBFAG
	0snREkAw==
X-Received: by 2002:a05:690c:4cab:b0:8b8:ff78:a8cb with SMTP id
 00721157ae682-8b919388764mr17347587b3.80.1798049371965; Wed, 23 Dec 2026
 10:09:31 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219081937.720847-1-l1za0.sec@gmail.com> <ayr5VmdfX23zpobN@kernel.org>
 <CAAwbnpfy7H6x0ZSpE6bGr3-fD6KWk+Z5BxiwYSLu4ZmHqzR73A@mail.gmail.com>
 <ayvxZYWqiM_gV4GK@kernel.org> <ayvxpTCxC6f7Onhx@kernel.org>
 <ayvyR6vufmwkMiyb@kernel.org> <CAAwbnpcb5ziEZ1p4ae2wKX_+qxBi=td-sB4xjO-gAWa_1t2SvA@mail.gmail.com>
 <aywKwRC94oKFdpMU@kernel.org>
In-Reply-To: <aywKwRC94oKFdpMU@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Wed, 23 Dec 2026 10:09:20 -0800
X-Gm-Features: Aa3M54p4nW1fuPy7lkCh-Q55KJD3aGqDnXlDCXaY85NxlYPqMyAok70IEEHuRPk
Message-ID: <CAAwbnpcaajhtFMADxt3DA6tFHbm0pz=P=01GWVSFYzrUsEC9fQ@mail.gmail.com>
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks a lot. Going through it by hand really made it click for me.
I'll get our team to be more careful with LLMs.

Yihe

On Wed, Dec 23, 2026 at 9:54=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Wed, Dec 23, 2026 at 08:56:16AM -0800, Li Zao wrote:
> > Hi Jarkko,
> >
> > Got it, sorry about that.
> >
> > I checked your table against myself the code and it is right.
> > The last enable_irq() is from the next wait. It only gets the depth dow=
n
> > to 1, so the IRQ is still off. That wait times out, disable_irq() puts
> > it back to 2, and it just stays stuck like that.
> >
> > With the patch we undo the extra disable right away, so depth is back
> > to 1 before the next wait and enable_irq() really turns the IRQ on.
> > disable_irq() already waits for the handler to finish, so it's safe to
> > check intrs after it. I think the patch is correct.
> >
> > Sorry again and thanks a lot for looking into this, we learned a lot fr=
om it.
> >
> > Yihe
>
> Thank you for the contribution :-) I keep a brickwall what I
> can cope and what I don't. I'd like to also believe that in
> the end of the day, some deamnds also make you by yourself
> appreciate your own work.
>
> We're all learning how this LLM works  for the industry.
> And this is how it the "define" part is executed (i.e.
> necessary friction).
>
> Nothing personal.
>
> Br, Jarkko
