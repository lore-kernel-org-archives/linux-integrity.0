Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041961;
	b=gI22E0COrN6oGhWChniqkKbrG0id5KjrPe9eo9nEiLibpsMr+qb7RJtyuyaHtDOhGHXr
	 OC46vc9fd9tTA3l+2wE5rw7VrJ8wpolfSQfv7CJh5nOJXip2QmK2fC4CRbKSq4DgfUAnP
	 30rymjLonM7dRvbQSs0pIqepDia21YNA7dKkrZFIQ6dUeWOP1c3KHLZRHRTMVgi5kuD+3
	 zjf89uEhIMF9yluSHF31pEBdtSrQ8vX2Di0E0xxr9/5iah2Fj3mM0D9DsxUtQ/D8mEjVB
	 xqz08rjiLm0jU3GHKZNCXHCa/oBhzl4uNdgijJVGi8XbwjCRL4WJiR5mXBhVxTIWZaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041961;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=WqdPu1HhlSd874tR64Qf+bxsT2SARQ0IgDzPypu51h0=;
	b=1U6hhva8lXeGL45LB1xD55Fpy9U1AazKQhowMulJxbWpxBnIrf9UOZ0CXri+WhmljTu2
	 Ob0o8aj4uv+/q1QJEY/Aa6wldrLzopW7HTO1Zkbqj+SDeOY2Ikb1WmZJ/2P1mLki1T55s
	 5GnUR59wfO99fZc/Wag3PhPZNscyBB4mSNBWmL0+R8RIKGP5Vhe/gVjVgiJhZzLFHNj8n
	 drE9w85ya3YdMWwthzl1n/J989QRh2VAH1AwT41gZA6lNUH4jBe1rjofnKTuqG6Yi9R/d
	 R2RILnoOy1vyjuAOf0/BQNUTTAftwH3sXRSRyJqazShMqtTQRmh1FeOoO+lDXM679eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHXZVfh7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DCD58606A31A;
	Wed, 23 Dec 2026 16:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHXZVfh7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E27BB1F000DE;
	Wed, 23 Dec 2026 16:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798041961;
	bh=WqdPu1HhlSd874tR64Qf+bxsT2SARQ0IgDzPypu51h0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mHXZVfh7PS/FUoHg2wYsbnxTVU5DeqLn/cf9VDMgNHZ8OwGReBV3XY9l1wYYjEvqB
	 s6V76X3hdCv9myXaJYw2wqFxWjApR2/CJdw+WaCrzhPmBRAQbq7oB4/MaTtyw0iAup
	 IrG7m8cwUBoqwnzoXO6rcclvrVUTIt+ZvMbZdrc2uld9kwNSw9zWXxMj/OhxYZoqW/
	 VXuWt4dz5Mj8oAPLZWckKZycYYqLm3uuSEA3pv6R3AFJdpFAI2Gk7sO6ZKqj1UOqk1
	 KmN2KKA9Co92opoXXnTgoK9fEfgJgB4Tb6C4sK7mq4Im8Far5HlOOQKD7FQqjZ+rvN
	 PPIvskTtNGZPw==
Date: Wed, 23 Dec 2026 18:05:57 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Li Zao <l1za0.sec@gmail.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
Message-ID: <ayvxZYWqiM_gV4GK@kernel.org>
References: <20261219081937.720847-1-l1za0.sec@gmail.com>
 <ayr5VmdfX23zpobN@kernel.org>
 <CAAwbnpfy7H6x0ZSpE6bGr3-fD6KWk+Z5BxiwYSLu4ZmHqzR73A@mail.gmail.com>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAAwbnpfy7H6x0ZSpE6bGr3-fD6KWk+Z5BxiwYSLu4ZmHqzR73A@mail.gmail.com>

On Wed, Dec 23, 2026 at 10:46:01PM +0800, Li Zao wrote:
> On Wed, Dec 23, 2026 at 6:27 AM Jarkko Sakkinen <jarkko@kernel.org> wrote:
> >
> > On Sat, Dec 19, 2026 at 04:19:37PM +0800, l1za0.sec@gmail.com wrote:
> > > From: Haocheng Yu <l1za0.sec@gmail.com>
> > >
> > > An interrupt can arrive after the wait expires but before disable_irq().
> > > The handler also disables the IRQ, leaving its disable depth at two.
> > > After synchronizing with the handler, detect this race and balance the
> > > extra disable so future commands can enable interrupts.
> > >
> > > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > > Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait timeout")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > I checked this through in detail because your resource manager change
> > was unconsidered.
> >
> > I think this holds but this would help:
> >
> >   Caller                       IRQ                    IRQ depth
> >
> >   enable_irq()                                        0
> >   Wait expires                                        0
> >                                priv->intrs++          0
> >                                disable_irq_nosync()   1
> >   disable_irq()                                       2
> >   enable_irq()                                        1
> >
> > Also, check that I got it right at first. Did not spend enormous
> > amount of time so mistakes are possible.
> >
> > > ---
> > > diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > --- a/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > +++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > @@ -184,6 +184,10 @@
> > >                       return 0;
> > >
> > >               disable_irq(priv->irq);
> > > +             if (priv->intrs != cur_intrs) {
> > > +                     enable_irq(priv->irq);
> > > +                     return 0;
> > > +             }
> > >               if (rc < 0)
> > >                       return rc;
> > >       } else {
> > >
> > > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > > --
> > > 2.43.0
> >
> >
> > Br, Jarkko
> 
> Thanks for checking this. I agree with your analysis.
> 
> I added a deterministic runtime reproducer and testing notes to verify the fix.

Please keep these to your own.

Br, Jarkko
