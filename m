Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044989;
	b=E63+5ib/lr+G5C3HCto0boz/9TEWfKNzQBImA8sHqsr1HNh3PzFbGmPeHgRbBa7wHUdG
	 quwrKsNc4hLlPiqweRkAznnby2QEhoxLMU3Y+Ph6tvQlD9D2L8G4gUwUpGHiNuGTqitmz
	 AbwEcFmMkZzzsvOPax+XozIJVIxbUEErFHMskGXzaxpT/Na0tH3ddBFVEsOjfk7Jy/g5q
	 FsUgiZcI9i+Qz1o3fdUkJTSGyrFY4BCTGkPNM4pxqu/G/gLapjhjY6ZUGJ/wIITHTzVtT
	 aNRjZYT+rFdl5cCUUr953tljzlFKRqoc6kvwNXDsY+l2roON0j8JaTledMqa75VoBaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/X1e/2SStPzP1B3uktYR+H4bQBICgsLTtf5O30BVE1I=;
	b=E/m3hElBc7qemrEuTcsOyDJIL28xc9+qaYTJ91qxmO/mx+PnADM7blDJA2DUQr3s7zzl
	 sN6xR5O+n+ypFgucuZj97T892ske4865f3aNTzyJ1frmPzMDpuwQl7+kq853Hl8fh+1T2
	 ApiLkyXJXbdktneGY+KIOD39tvnVIhgngdHEg95IHWdRAZHjqEnPyf4kUnxRBEuiu8K2P
	 Ig8W6iWXxWZfRQ6/7pMH2Un2psw9iUeDPKkXLWx18iIJIhzplCvp2Y3DXNKJA0IHeCmju
	 qGK7hbX1IP1o7AqLMtbXVyMAadTGHNTcvBr7dqPcwdHfUZa1vjNZPywkyHNSYRwW6+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlbixtuJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BC0606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 16:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47BC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlbixtuJ
Received: by mail-yx2-f6.google.com with SMTP id 00721157ae682-8b8e5ebfc0bso973227b3.1
        for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 08:56:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798044988; cv=none;
        d=google.com; s=arc-20260327;
        b=eBN0e8hNcudQw6dZE4oaJY1oIqIHE1JlESqSdHrH5ZqpWvEyIMVH0M4BGITxPlSqRR
         Q7HM8zJvlju+O1K5n7ZNY7MxxLTYmavbXsVaNW6Eh4l3VzrS/gETNWkNWuurTvR8R0Jm
         AQTrF4xiNXrI6SkkJ8BI/s5NYWIlqYCTujqCBde16P+r/2GaM4aZPtA/rw1/kEEf3VIi
         TbGv3TwcNWn3st+lbZlZPmGqw6YEAseCLfftdZdSgK+AFp5Lcjr41Tt5JbZQ/1uY3Mbu
         EtQsO7mk3dJzE/YZxNd0c4la4p7Qk+ZbqLZIINh/A+IW/N5cjivtfAVNvV0No0nKKWem
         ZOPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/X1e/2SStPzP1B3uktYR+H4bQBICgsLTtf5O30BVE1I=;
        fh=saHkoBd/1C19xboZ9vw9b/yeHDTTiRD9L6lGivSV8KM=;
        b=WZ/M6TvBYB/wG+SKt5UiHD8sJKHIYclQLKHk+ncvB3ZzLRAfbFA0Eqg8+uQzklJQER
         87u5T4rZMU3i/SVVflUN2/LhbPOez82OEb77UCxsFsLO1PVye0MECwneB+fLzIHqw1fK
         mgKUvhn+CebQMyzE0LlwmR/EHS/A2mwskuJNFvzAP+MwZxOpnQVKvDHAVDk49oGORQJt
         QRQ4Kh5Jx+3O/l9qeO4QWaI+QX0WN07h+YkSPP3OdpKM6C0qBL5ck6tRSYruIANwZTao
         pom0y1IAdsPRwt43LW0vQqkTkwGEVuRKac2gAwasu7+3pW3avg+FNX7AL8iFoPxzosPp
         9vUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798044988; x=1798649788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/X1e/2SStPzP1B3uktYR+H4bQBICgsLTtf5O30BVE1I=;
        b=nlbixtuJpbn8dy2nrwHgu+iZsvxFfnAn8Ll9MYJF5qDWczwJxhe/Zwmt03/LHSx5T1
         43pOS/iH2be/wcTjkprYel/Y9dXAge9jiOyF+AQNdVpc/g8s0+SfWBy/p55PuirQ5bM1
         CoPGnccySQLZL7FVxLD3q2POgmExkvDXBLXs62EHd6srs2uT/Wz4NSZ0NMUhHMmAayYa
         tQo3quEP3q2WvjQ6boOAsjUfMIPrsCkLRBxmeXmEpJam08crY4wyGFgoMG9D0HVfOwMF
         4VXaZQH4jZ9T87V4w3d0Vk9mckx8rJ0EHbzwytKAX4B74U5nhsFwIpjf31JAm1v0rO8p
         pQaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044988; x=1798649788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/X1e/2SStPzP1B3uktYR+H4bQBICgsLTtf5O30BVE1I=;
        b=IkXk+tcvbjVPibYi9bguIwnbNJvSEOWMK2IOcQbnwOyBasOHJaS2e86Hz22bR9um7I
         sF0iosLmfvFPbmu+xnh5iNwlaHWT5lsfRyeYqW1IVZKr/IEQeOErB5PBazvUNSbhvuVl
         gPuXIVIBmUum7iobTXTiRz7WPVb/RXzd7Pyfys3GCc9Zhqw+sMwn00bArPZF5nG40aEZ
         jRvdM8+XgSv6olsIicAcHGwKILLFXNQNjDAPk0KLDvsp5Fj4JwgeOl9cpMRi8tTFi7Dm
         6hgJWarfrViP/knjIk1nIvbVds5MJW4MIl6NdwvIWyi0Q27WarwMMi8jpnxscl+3nzPi
         pr3w==
X-Forwarded-Encrypted: i=1; AL+hErFQiirs+EyYV9xx05UNt4uu7BNetxHXT26RHqmt9IKOTGj05cj/bGzXi4N9+x8LOrVq3uKl+n1WP2DDvrZyXGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+mHg0KLKDsL2NypM4qxsWnXOPZXfcFjXJzdP7Jt+X9mDChK5m
	QmMDDH2LqFfH/+dt4Jua54KvYAuJlMwLjXBL+zX8oJ/JZPOm28/C+LJupMMDy3nolkBxDjmfPEB
	r+aY0UKHlFB4jqnuh0UI2YhImFPRicAo=
X-Gm-Gg: AZFdTZefbi4WUPf7yJtDa6ELKlGrT8HtMYQDjwpkWNXxVOP8w1oO7RRONj5lVO2z7Q3
	lj57CsJcfJ82JZGiqENheb191kOQPUJYJWnMM71ZrfVAw4ALymd6IZ5vck6RoZKqnMg3Lbamm4v
	O3PtotvfR6v2Id4Np9dmuH1XFUQcSRl1gZsXqBEuOxO2AzqU8xFftxdYMwfp3MYVTG8yRabVxpj
	a8Ze9SkbR3MPlcgioNvifrpZSv13KEJi3CjW7N7w5Dbt7gAPd0X0Es3Buqahgg7xB0p4dVE8vkd
	pZZdV9eJ9sabNjbWGfDh4dtUACrlBoH7gvWc+ChEAFQoG5r5BGpCAhxkFpNeMJg0CQa3/DE1/W+
	Uxqvjpkk2Qts5CPvsjybo6aB+y/lEXAKvlgn4mDj4GSLrQKeXY26go1AXwJDm4PsZROBMim4eH/
	xkFVR7Aw==
X-Received: by 2002:a05:690c:a20a:10b0:8b9:19ff:355d with SMTP id
 00721157ae682-8b919ff36f1mr10919847b3.70.1798044988015; Wed, 23 Dec 2026
 08:56:28 -0800 (PST)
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
 <ayvxZYWqiM_gV4GK@kernel.org> <ayvxpTCxC6f7Onhx@kernel.org> <ayvyR6vufmwkMiyb@kernel.org>
In-Reply-To: <ayvyR6vufmwkMiyb@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Wed, 23 Dec 2026 08:56:16 -0800
X-Gm-Features: Aa3M54oF2d2-iJR_hz9qUJ1dsoiXBTucJZHiaQ7r-CeeqC7RAQLaRH5Odov_2os
Message-ID: <CAAwbnpcb5ziEZ1p4ae2wKX_+qxBi=td-sB4xjO-gAWa_1t2SvA@mail.gmail.com>
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jarkko,

Got it, sorry about that.

I checked your table against myself the code and it is right.
The last enable_irq() is from the next wait. It only gets the depth down
to 1, so the IRQ is still off. That wait times out, disable_irq() puts
it back to 2, and it just stays stuck like that.

With the patch we undo the extra disable right away, so depth is back
to 1 before the next wait and enable_irq() really turns the IRQ on.
disable_irq() already waits for the handler to finish, so it's safe to
check intrs after it. I think the patch is correct.

Sorry again and thanks a lot for looking into this, we learned a lot from i=
t.

Yihe


On Wed, Dec 23, 2026 at 8:09=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Wed, Dec 23, 2026 at 06:07:05PM +0200, Jarkko Sakkinen wrote:
> > On Wed, Dec 23, 2026 at 06:06:01PM +0200, Jarkko Sakkinen wrote:
> > > On Wed, Dec 23, 2026 at 10:46:01PM +0800, Li Zao wrote:
> > > > On Wed, Dec 23, 2026 at 6:27=E2=80=AFAM Jarkko Sakkinen <jarkko@ker=
nel.org> wrote:
> > > > >
> > > > > On Sat, Dec 19, 2026 at 04:19:37PM +0800, l1za0.sec@gmail.com wro=
te:
> > > > > > From: Haocheng Yu <l1za0.sec@gmail.com>
> > > > > >
> > > > > > An interrupt can arrive after the wait expires but before disab=
le_irq().
> > > > > > The handler also disables the IRQ, leaving its disable depth at=
 two.
> > > > > > After synchronizing with the handler, detect this race and bala=
nce the
> > > > > > extra disable so future commands can enable interrupts.
> > > > > >
> > > > > > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > > > > > Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait=
 timeout")
> > > > > > Cc: stable@vger.kernel.org
> > > > > > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > > > >
> > > > > I checked this through in detail because your resource manager ch=
ange
> > > > > was unconsidered.
> > > > >
> > > > > I think this holds but this would help:
> > > > >
> > > > >   Caller                       IRQ                    IRQ depth
> > > > >
> > > > >   enable_irq()                                        0
> > > > >   Wait expires                                        0
> > > > >                                priv->intrs++          0
> > > > >                                disable_irq_nosync()   1
> > > > >   disable_irq()                                       2
> > > > >   enable_irq()                                        1
> > > > >
> > > > > Also, check that I got it right at first. Did not spend enormous
> > > > > amount of time so mistakes are possible.
> > > > >
> > > > > > ---
> > > > > > diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/=
tpm/tpm_i2c_nuvoton.c
> > > > > > --- a/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > > > > +++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > > > > @@ -184,6 +184,10 @@
> > > > > >                       return 0;
> > > > > >
> > > > > >               disable_irq(priv->irq);
> > > > > > +             if (priv->intrs !=3D cur_intrs) {
> > > > > > +                     enable_irq(priv->irq);
> > > > > > +                     return 0;
> > > > > > +             }
> > > > > >               if (rc < 0)
> > > > > >                       return rc;
> > > > > >       } else {
> > > > > >
> > > > > > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > > > > > --
> > > > > > 2.43.0
> > > > >
> > > > >
> > > > > Br, Jarkko
> > > >
> > > > Thanks for checking this. I agree with your analysis.
> > > >
> > > > I added a deterministic runtime reproducer and testing notes to ver=
ify the fix.
> > >
> > > Please keep these to your own.
> >
> > Because it is totally irelevant piece of information.
> >
> > I'm never gonna run it or read it or do anything else with it.
>
> I.e., please find backing for your rationale from your own brains.
> These LLM slop reproduceers are only code pollution. That was the
> whole point.
>
> Same goes for AI model you used, Debian version that LLM and QEMU
> etc.
>
> Br, Jarkko
