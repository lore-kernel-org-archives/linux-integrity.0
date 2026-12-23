Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042025;
	b=4eDsj0obJel/aLXC7CQtPhfvlhe3sOCkWKNVSeSc26xMTOgqQsvyWoSYmhuhabDbPMsY
	 pcQpdRsFJitv8pyN1dnvzTmppREFlQETi7GGb+vOW/pI9nvJNOrBCIZrI1ewVvnrgEx4K
	 aKhytCVus2JFYlS2nE1+MOjGGBWf7ZLqJdrKYT+VuJn/ksM6fi+Sp6n4BSE+eo+TaboAy
	 dht1CfyUTEQbwuRH2a04yHdNwy1G8XpQg/6UYISkUogjC8udqPhVc9N2TMgWCCWChrvKE
	 AxRjjQbTx56k7ImMX8lcaFhbLrg/mQ2kPiyx2tTaC5xZWhEPfty/a6CH8Mb8GqAEb5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042025;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=s1vHCrJtm4SXL0C9l09t7y47SZ/DWx2B7MvgWHMpXmc=;
	b=5aFvmlAHmydlHRqWyI6gGO58aeQslSjqYK3FMJcFD3dlLLbzS5R0qqg9rFDDj9PrXjmU
	 qoto23EgTd7ddJo8g+0q8MOONT59uE+SufP36SyFx3U8pYkrnVWBlBROl6DumYVY3Ex3s
	 mXCUw0M/9qjKvxgdV5tQ12krKpZOEoY7OjQtDWE7ztM65YqMEBDXrsH24iWcgJLredw46
	 m6PwR1rgHHaGeNhsIarBctcv7Nd45WPYNV7BB+/NsZ/4Hy87VzNTon8KWrYVZliO+nYil
	 35T/dMJyOU65I9Aw1yF2ACddzqJY4pVMrIWFYvx/NeHzOrpV10H0iSe+zR4n05Pz7gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4UxSoyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5AE13606A31A;
	Wed, 23 Dec 2026 16:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4UxSoyp
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 455B81F000D9;
	Wed, 23 Dec 2026 16:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042024;
	bh=s1vHCrJtm4SXL0C9l09t7y47SZ/DWx2B7MvgWHMpXmc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n4UxSoypebbejYTcQtuZYcEQwyuoXQkYjvAoI2Gjdym+7Gs0zIKLh8uaINUffONsd
	 XgoHHdbBzxEg5D/PuJNJUVjCnpckeplIr4HDqHIE8/HhDPj296hBiOMrpzIoNWYa9U
	 gYy5NklHkgtyYrySMI/m7f8jgVJZqsXTu5wF7369hdGafLvaQmBugBm0kdlve/nXWk
	 CswA93cXFbwD7UuV34FkY0lx7G25UXVH9do6ZJwI+42ZZfKmZ3mcAgaCk3IxbzWRXN
	 +XGAS0b/cKtclfot7W3lVmtWen/ftO7Y3/b750tTeoOb+arHXpZmX3+OXe98drj340
	 eA1qylCBgrr8g==
Date: Wed, 23 Dec 2026 18:07:01 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Li Zao <l1za0.sec@gmail.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
Message-ID: <ayvxpTCxC6f7Onhx@kernel.org>
References: <20261219081937.720847-1-l1za0.sec@gmail.com>
 <ayr5VmdfX23zpobN@kernel.org>
 <CAAwbnpfy7H6x0ZSpE6bGr3-fD6KWk+Z5BxiwYSLu4ZmHqzR73A@mail.gmail.com>
 <ayvxZYWqiM_gV4GK@kernel.org>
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
In-Reply-To: <ayvxZYWqiM_gV4GK@kernel.org>

On Wed, Dec 23, 2026 at 06:06:01PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 23, 2026 at 10:46:01PM +0800, Li Zao wrote:
> > On Wed, Dec 23, 2026 at 6:27 AM Jarkko Sakkinen <jarkko@kernel.org> wrote:
> > >
> > > On Sat, Dec 19, 2026 at 04:19:37PM +0800, l1za0.sec@gmail.com wrote:
> > > > From: Haocheng Yu <l1za0.sec@gmail.com>
> > > >
> > > > An interrupt can arrive after the wait expires but before disable_irq().
> > > > The handler also disables the IRQ, leaving its disable depth at two.
> > > > After synchronizing with the handler, detect this race and balance the
> > > > extra disable so future commands can enable interrupts.
> > > >
> > > > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > > > Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait timeout")
> > > > Cc: stable@vger.kernel.org
> > > > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > >
> > > I checked this through in detail because your resource manager change
> > > was unconsidered.
> > >
> > > I think this holds but this would help:
> > >
> > >   Caller                       IRQ                    IRQ depth
> > >
> > >   enable_irq()                                        0
> > >   Wait expires                                        0
> > >                                priv->intrs++          0
> > >                                disable_irq_nosync()   1
> > >   disable_irq()                                       2
> > >   enable_irq()                                        1
> > >
> > > Also, check that I got it right at first. Did not spend enormous
> > > amount of time so mistakes are possible.
> > >
> > > > ---
> > > > diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > > --- a/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > > +++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > > @@ -184,6 +184,10 @@
> > > >                       return 0;
> > > >
> > > >               disable_irq(priv->irq);
> > > > +             if (priv->intrs != cur_intrs) {
> > > > +                     enable_irq(priv->irq);
> > > > +                     return 0;
> > > > +             }
> > > >               if (rc < 0)
> > > >                       return rc;
> > > >       } else {
> > > >
> > > > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > > > --
> > > > 2.43.0
> > >
> > >
> > > Br, Jarkko
> > 
> > Thanks for checking this. I agree with your analysis.
> > 
> > I added a deterministic runtime reproducer and testing notes to verify the fix.
> 
> Please keep these to your own.

Because it is totally irelevant piece of information.

I'm never gonna run it or read it or do anything else with it.

Br, Jarkko
