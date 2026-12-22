Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978458;
	b=J/VqeINBS0CidcBg7t7gEp2VBHZd6Pm9t28P3I9wVeCD5TeHJE0qQ4GN5m4mICen9oW5
	 OkR3JQRQ/Xxwg5f339yC5IjIy1OXdFnT0wveKwcfgrT8TVsA2LRtYDaFQgfiWjpNzAgA3
	 7Rqed0gfMEx35yc/hYle6xzxo71MxI7SvXMYHQdtLpZhfnNUvSgq6N4pxhGiHEYnzYvHy
	 TKh+WlIJ81F/VOmxIy/Bf8CidOWn0UpRG7irHYu2mUWKUkk2ljPJBA1SIeqg3+NUP9Jo0
	 BoRtk8oMy6hTMWw4DRQ1CV0U9v21nrb6LybnphX+vWIjpof2q60HYHuwdG/9+ZFbDPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978458;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iDqcrh+/5PlL2Ta5lfGB6EcOIr6YeKEmqbudU760j+Q=;
	b=1HfqMmTYAmjFiy5WVxQcv0BZx1jQMjKEf+eQ6t26aot7XYlntvjWzhOnQ2PE+UHXq6bl
	 rVpfSSQTWdPrxTSciGwGWPwhnn6JfASobVeEXasLKLUMpA3t4ZIPiOn81R9xWIMgZGPOc
	 i/Lj9nub5z7VOmUSDaGserKlTelwNI6JzLhv2uzfpH8UJAFr5skbTa/WickFw96qFfiny
	 8y7oZPJns6reNWZa/4HQmAtE1uzXcOFpXOgzFKKDD6WLzLB+Y+WmU34r+bnDz8LO6Gi58
	 XhnShx8LGwW5SLrW5M/003wqUKa3Bx1rEXYKG+IiyWKkjXP4KKoveovrwtzaP/LuJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eY5k9BkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 03C29606A31A;
	Tue, 22 Dec 2026 22:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eY5k9BkX
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 162491F000D9;
	Tue, 22 Dec 2026 22:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978457;
	bh=iDqcrh+/5PlL2Ta5lfGB6EcOIr6YeKEmqbudU760j+Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eY5k9BkXDYUgIkAqwAjCT3PhA45Jtk0mL3B5p9dA7FPdFjOcVLdzMgZa/mEHAkAMc
	 Uqof8F+zilEZGh94wJucC/iUFEvf3t8+u6sPPYCAuQqZzZTXZnmHd9dfFulEMJkY+Q
	 I93CiefBvcau98YKaAxQTlGtJeEYFHtzA80silydzSZioRz3vmyvRSQLyg9jeJhWfP
	 NbuInyimuPCMxHGcoxDQ60LlO89UEOu4QaRyHIXLhAQv8eN/PpJ9J0v87x2tSm7wU0
	 Ig4paucgopjCHGOgnDPvQ45JJuPPUzyuIVuYKd0Z8Q1XA4S2DJY4+GT2HRqVCSxVQL
	 4OsmhYT+gdHjw==
Date: Wed, 23 Dec 2026 00:27:34 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: l1za0.sec@gmail.com
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
Message-ID: <ayr5VmdfX23zpobN@kernel.org>
References: <20261219081937.720847-1-l1za0.sec@gmail.com>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219081937.720847-1-l1za0.sec@gmail.com>

On Sat, Dec 19, 2026 at 04:19:37PM +0800, l1za0.sec@gmail.com wrote:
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

I checked this through in detail because your resource manager change
was unconsidered.

I think this holds but this would help:

  Caller                       IRQ                    IRQ depth

  enable_irq()                                        0
  Wait expires                                        0
                               priv->intrs++          0
                               disable_irq_nosync()   1
  disable_irq()                                       2
  enable_irq()                                        1

Also, check that I got it right at first. Did not spend enormous
amount of time so mistakes are possible.

> ---
> diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/tpm/tpm_i2c_nuvoton.c
> --- a/drivers/char/tpm/tpm_i2c_nuvoton.c
> +++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
> @@ -184,6 +184,10 @@
>  			return 0;
>  
>  		disable_irq(priv->irq);
> +		if (priv->intrs != cur_intrs) {
> +			enable_irq(priv->irq);
> +			return 0;
> +		}
>  		if (rc < 0)
>  			return rc;
>  	} else {
> 
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> -- 
> 2.43.0


Br, Jarkko
