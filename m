Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048453;
	b=l/09/d/f+h82lNWJvmV8LEUqE8Vc4it+uD/owW1hPG78J8BMGstgeGaLY6HlTE5MvTvP
	 lsGrVCTyiUKjmMBgjac5RNXX193LNPc2GEJM1DTIlWF/sf/zKXWNRWcDfPKlFc24/Xrgd
	 3rEz72WLAv3+tDh/TzWSfYiPnjEFqUDxZptZn+Q15f/edF4sM/IJpi/JZLyfSnLMwsxMI
	 N5d9XtHQsYx2DQuwnmuTkK85VSJ9s4Vm6BsKF4/8VXYayPigEHZS7KC4Y/37h6eYaG5cY
	 9ist1UXhb/eC7O5exMFFD1RdEwlkIFoMKfiq5SxZ4i8WPMN748LsOKpSb0K3OHhQcLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048453;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2qUNBVG+TMZW+fgazM97innkLjhAm/p9X/MIrb0GVpI=;
	b=ceT7SiDc+ggQFORN+maYTf1PiZowsVuSXa22zN85Me8g7ypG2cDFyg+kmDoHobqxa0nR
	 9X8E0LLXuW1YeNz0qo7sSsC1C1mmkbAOMcBVphJPP1vMO67BvPCbp64167J9hkOAY875j
	 7I3L3GTdOc6WOLO+Xvg9oMyTY2WP90+O8JO7TNnujAhM9y+kAO+1Xyk7cQ90B7teGtWq/
	 qEtm2KccF+eSfof/rz829l2SX74VYdYfDOvO7z12dlv+oB8FQwdXFRRIBobbNAXfVhIk7
	 6NEP4E2uf4NTy98FUBPT4zLIZxtsUdT8JqxNAuQWkCWHlW92xuKwh9QjyKKIRj1uLmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/1mjCoj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 97CEC606A31A;
	Wed, 23 Dec 2026 17:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/1mjCoj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A4FE01F000D9;
	Wed, 23 Dec 2026 17:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798048453;
	bh=2qUNBVG+TMZW+fgazM97innkLjhAm/p9X/MIrb0GVpI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C/1mjCojI/kCepcOehiLsXGFziFWBnvfOPxR+IC8fwRa1WW/cTpOt2MWH19zo/uMg
	 wyRha4BteX80kzZbzbNLDuP6MfSKHbdJgTwfjulUMYbM4i1w+Q11sP14z0trj99S4v
	 4MCrwahCVqtXgluRIBZA52z17DXjsekr7AqOpLyDMINzsZNju1Zk40Bw29z5otJL6j
	 1QUa4/nU5bGID75vMkj9DA9lrsLMpWHX1ia+uyN6d8NrpyhpIfDL1lvGjcqg/KhOu2
	 8qgeDCDPWa3qLCIO19UYKAyJ9qcDM3XRsZVpxMQ1tMGadzKSIhHndj0jdvggMLQ9u6
	 JyMlc4+rjptmg==
Date: Wed, 23 Dec 2026 19:54:09 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Li Zao <l1za0.sec@gmail.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
Message-ID: <aywKwRC94oKFdpMU@kernel.org>
References: <20261219081937.720847-1-l1za0.sec@gmail.com>
 <ayr5VmdfX23zpobN@kernel.org>
 <CAAwbnpfy7H6x0ZSpE6bGr3-fD6KWk+Z5BxiwYSLu4ZmHqzR73A@mail.gmail.com>
 <ayvxZYWqiM_gV4GK@kernel.org>
 <ayvxpTCxC6f7Onhx@kernel.org>
 <ayvyR6vufmwkMiyb@kernel.org>
 <CAAwbnpcb5ziEZ1p4ae2wKX_+qxBi=td-sB4xjO-gAWa_1t2SvA@mail.gmail.com>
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
In-Reply-To: <CAAwbnpcb5ziEZ1p4ae2wKX_+qxBi=td-sB4xjO-gAWa_1t2SvA@mail.gmail.com>

On Wed, Dec 23, 2026 at 08:56:16AM -0800, Li Zao wrote:
> Hi Jarkko,
> 
> Got it, sorry about that.
> 
> I checked your table against myself the code and it is right.
> The last enable_irq() is from the next wait. It only gets the depth down
> to 1, so the IRQ is still off. That wait times out, disable_irq() puts
> it back to 2, and it just stays stuck like that.
> 
> With the patch we undo the extra disable right away, so depth is back
> to 1 before the next wait and enable_irq() really turns the IRQ on.
> disable_irq() already waits for the handler to finish, so it's safe to
> check intrs after it. I think the patch is correct.
> 
> Sorry again and thanks a lot for looking into this, we learned a lot from it.
> 
> Yihe

Thank you for the contribution :-) I keep a brickwall what I
can cope and what I don't. I'd like to also believe that in
the end of the day, some deamnds also make you by yourself
appreciate your own work.

We're all learning how this LLM works  for the industry.
And this is how it the "define" part is executed (i.e.
necessary friction).

Nothing personal.

Br, Jarkko
