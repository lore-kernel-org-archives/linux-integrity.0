Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583709;
	b=ZjYBYfsm+W8FTlefluX/6paTVhdNAbqFdamQ1NDlxqqQj21ixGpI9Br8FYKGch5biRbl
	 DkTPDfKI8nhM0Le81GExJlhw40aqYj6duTuCSbOBIF3Q2C6wVC8DdtnWEFO6yjdeXeiH/
	 wadjJNRuoYAapfIH4ssMLvmHcZLZaF5WZcZYLPsB0WtE6lsT+9sii7B9vuyGYvoyoVgo/
	 0Z6LK/2RSdc1uO+rlcI5Or6T1GWj5F0cyYO09he+7CAFFPffAtUqcU1MykaIYAWqCUdwC
	 MQx5usZo4cNh9OuC6zIElpabWMN1HRO2Kwdi5M9OZVNSNM4dgiS3bE8a9sBIGub46NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583709;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=llKRHzEVzrMKvxU5JXDrxsDfOrQBPdcZhObk9d6Z7UU=;
	b=j0MtWtPaNUfj+uS2xXWPCMiizLaorApnKDxSX5hrj833twNseuDpAOx6KtTkdkXrhWtB
	 Gwqi8C0MlbrgPpPzXHFk+sbu2HDpGOPWbvi9RVInI1WP5W62cUo8MMLWuBdF2W6C2/5zl
	 XI4yNgiY1ljuLzCCCa+asIMysHenEy6Dw+SvEzAEw9YkVSeukdD6JUk5PgcDXVDsZ8nLe
	 Bzypxc6kdFMJESMWWi9+z5mL9AWuIF/1A2iig+dTPgJlpcGfinR3zCm2xuI6kmiMCzXOa
	 9JvA1F6Rn1UzJOyayvLeUXAsKkm5+rQpTs+j21YHptDQfhvQ5l2i6+i4sx4wAcJvrCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRGrlvGz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C29C3606A31F
	for <linux-integrity@vger.kernel.org>; Tue, 29 Dec 2026 22:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRGrlvGz
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D7D731F000D9;
	Tue, 29 Dec 2026 22:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798583709;
	bh=llKRHzEVzrMKvxU5JXDrxsDfOrQBPdcZhObk9d6Z7UU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MRGrlvGzK5qd9Bu9xNmAyisk/1hCo1x3yUwf1efWmhquNLOH3v94d1FoSIzt9sDii
	 fVtCwsLUCIaUIs905463RUTxiQjYT1BjCckkTYyEEjt72aM5DlGZhkScQ27XNLHOXq
	 6EfxM/ZlpLzjGMxXOGhKZHh9mOzBJBb67GEWi3pvFCWKgFAhpgFdrRMsnGfpOdVqlc
	 upMgJBi7qGAWqjLP8fDXRooGg+fpBtU+r5X+50Qvgmn7LQRnmzCZJPUbFxivz+dFcJ
	 Y7XD8n1V1iUcyYts4eJ+pZ2cg/hJlhVYs1n6NK4vHe61h4ga4EAznepWSpeSQ180ZW
	 M3L+bah8k3MFA==
Date: Wed, 30 Dec 2026 00:35:05 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Nandan Desai <nandan.recruit@gmail.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, linux-integrity@vger.kernel.org
Subject: Re: [PATCH] tpm: Fix use-after-free by delaying character device
 removal
Message-ID: <azQ1mQrDbiULum5u@kernel.org>
References: <20261229044130.2930603-1-nandan.recruit@gmail.com>
 <azQ1GDgMPmjCRArv@kernel.org>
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
In-Reply-To: <azQ1GDgMPmjCRArv@kernel.org>

On Wed, Dec 30, 2026 at 12:33:00AM +0200, Jarkko Sakkinen wrote:
> > Move cdev_device_del() after the ops_sem write-side drain and clearing
> > chip->ops. This keeps the command attribute table alive until admitted
> > operations finish; later attempts cannot acquire chip->ops. The chip
> > still leaves the idr before TPM2_Shutdown is sent.
> > 
> > Before the fix, the reproducer hit the UAF in a KASAN-enabled QEMU
> > guest using swtpm. Three runs with the fix had no KASAN report.
> 
> Why this LLM boilerplate is here?
> 
> I'm tired of reproducers, qemu versions and swtpm noise.
> 
> I give nak every time I see the word "reproducer" in the commit
> message from now on.

When the word reproducer gets mentioned it means the following 
three facts:

1. I did not read the code.
2. I did not write the code.
3. I did not test the code.

It's not worth of time. If I had spotted RCE, I'd taken the
code change, written a proper explanation, and added you
as "reported-by" because that is rightful considering
the effort.

Br, Jarkko
