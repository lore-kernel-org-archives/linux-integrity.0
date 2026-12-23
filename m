Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042187;
	b=DIfh2ev6P3VjFh4N7Mjn9fbtFI782qehRWlrp6Ndax3gj/IBqhrcfs6JE4I5VSr3+MPv
	 TtLXXpx1fI48EkIAkX8oV5HSjwqrkVmpOTSymrafBFSQkme5bF7jyuDJsP6jNUDfQiV5G
	 NUyvJMC789b9F9cepHPi46gufal1IHlM/LTObDjLbZ+yM8Q8yuTCh87UjRGG/aoGelQCb
	 cLZguBjzGBLhcG5JywOI9PX6yr2mztAOYZSmD8yU45RRybd1veEWeK/mcUElrcniKYmin
	 pKUjqZ4bz/oCtAjCSkAqDz4VYe/x/eszCvWT4XMowIZFKs0/GnzGHGvyy8YKw4D9eaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042187;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=H8IUU2McVm8EMbPdibfHTjcW17IC++3jWcqq9xWabNo=;
	b=mkGSuk0oplUBLcGPaC88IMDTsNB/tyTS7TFdI1BmT7crLcfftaJNIV3Nyb6OW8ZmXG4g
	 B9kNKudbM9SNlmlguFqjQIVmHfVbp5Ih1z9NqKzmppYQqbH5+P77oFNz5hKGyfNtm8PbK
	 z6gAJhhhoccrsG7QfAe3fBfrATsVefiMYrSNOLGdgQjbZNyI/ozdMAte0PgEKxUw1rPxm
	 RQwPRNtIatox8xctTo6tOWDWurgc02UQyqGoqgYPteAtkQOIXdxHvyoDG/R/4rFzUSTvQ
	 DnG+B++tkrrjTxxsLnRvcQjXHLcE7/Lr9hAWLEQPyE6Wn+sDwljR3F3lTOlIBTI1YRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jwqn08tp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E8CF9606A31A;
	Wed, 23 Dec 2026 16:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jwqn08tp
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 37B7E1F000D9;
	Wed, 23 Dec 2026 16:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042186;
	bh=H8IUU2McVm8EMbPdibfHTjcW17IC++3jWcqq9xWabNo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jwqn08tp4H5erR6Qjww7KJ5h1+x7mdy4Du2fSNDzk10BludHLzRmUUtygrCbeygxp
	 E7KpueEEz4EPJn8ml+uloCltE9TSVL3By6nYq6d1Wjo5nglRkqTSpNKQtyC5W7MOWb
	 9Gnx+R5Kt2crBMZ27iJLq+W4fWBR0lHPqVgtZqVFqc8rEZNta9WhaFiP4qvabhVLqj
	 O62lEmFDvJ5CRGnktCvatY5AzcK+iaV/CC/44AKI6M2FvtB1OzQ1FP/ZVOt8w4wWh9
	 nR80P2Enkvb0ULlfJIWttrc3r1IltLmcS5rZSNv6l1w4I9Oa+7nixIPohm8ZhxjeFQ
	 85RdC94dlxlgQ==
Date: Wed, 23 Dec 2026 18:09:43 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Li Zao <l1za0.sec@gmail.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
Message-ID: <ayvyR6vufmwkMiyb@kernel.org>
References: <20261219081937.720847-1-l1za0.sec@gmail.com>
 <ayr5VmdfX23zpobN@kernel.org>
 <CAAwbnpfy7H6x0ZSpE6bGr3-fD6KWk+Z5BxiwYSLu4ZmHqzR73A@mail.gmail.com>
 <ayvxZYWqiM_gV4GK@kernel.org>
 <ayvxpTCxC6f7Onhx@kernel.org>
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
In-Reply-To: <ayvxpTCxC6f7Onhx@kernel.org>

On Wed, Dec 23, 2026 at 06:07:05PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 23, 2026 at 06:06:01PM +0200, Jarkko Sakkinen wrote:
> > On Wed, Dec 23, 2026 at 10:46:01PM +0800, Li Zao wrote:
> > > On Wed, Dec 23, 2026 at 6:27 AM Jarkko Sakkinen <jarkko@kernel.org> wrote:
> > > >
> > > > On Sat, Dec 19, 2026 at 04:19:37PM +0800, l1za0.sec@gmail.com wrote:
> > > > > From: Haocheng Yu <l1za0.sec@gmail.com>
> > > > >
> > > > > An interrupt can arrive after the wait expires but before disable_irq().
> > > > > The handler also disables the IRQ, leaving its disable depth at two.
> > > > > After synchronizing with the handler, detect this race and balance the
> > > > > extra disable so future commands can enable interrupts.
> > > > >
> > > > > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > > > > Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait timeout")
> > > > > Cc: stable@vger.kernel.org
> > > > > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > > >
> > > > I checked this through in detail because your resource manager change
> > > > was unconsidered.
> > > >
> > > > I think this holds but this would help:
> > > >
> > > >   Caller                       IRQ                    IRQ depth
> > > >
> > > >   enable_irq()                                        0
> > > >   Wait expires                                        0
> > > >                                priv->intrs++          0
> > > >                                disable_irq_nosync()   1
> > > >   disable_irq()                                       2
> > > >   enable_irq()                                        1
> > > >
> > > > Also, check that I got it right at first. Did not spend enormous
> > > > amount of time so mistakes are possible.
> > > >
> > > > > ---
> > > > > diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > > > --- a/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > > > +++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > > > @@ -184,6 +184,10 @@
> > > > >                       return 0;
> > > > >
> > > > >               disable_irq(priv->irq);
> > > > > +             if (priv->intrs != cur_intrs) {
> > > > > +                     enable_irq(priv->irq);
> > > > > +                     return 0;
> > > > > +             }
> > > > >               if (rc < 0)
> > > > >                       return rc;
> > > > >       } else {
> > > > >
> > > > > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > > > > --
> > > > > 2.43.0
> > > >
> > > >
> > > > Br, Jarkko
> > > 
> > > Thanks for checking this. I agree with your analysis.
> > > 
> > > I added a deterministic runtime reproducer and testing notes to verify the fix.
> > 
> > Please keep these to your own.
> 
> Because it is totally irelevant piece of information.
> 
> I'm never gonna run it or read it or do anything else with it.

I.e., please find backing for your rationale from your own brains.
These LLM slop reproduceers are only code pollution. That was the
whole point.

Same goes for AI model you used, Debian version that LLM and QEMU
etc.

Br, Jarkko
