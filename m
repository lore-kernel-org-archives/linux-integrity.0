Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004385;
	b=SfgEOStBlpPNc+A/ZRLOCzGmmHGBz4TXha6p5IKMmlmdMHc4iZ2aHXGnBVr2+n4NapL+
	 7r56sAQHbidINneqSpMPNlZJx0YZtf5hmD7KeCl3Zzmd0K2RBH3o2jjlJGj5Ti6Fln7VP
	 bfr8bn6mL5vBDDJKqMvbBfk3SoB/7ESFsTZb2Qzv4OvFfJ2I7PVyYt684RAET0MRQhILD
	 rsPOmdRFkrVVzQ8kd/I5dQnh8AhoibKxsxD//iGMpHig7T9XqI1RB6ObBY0VUtMA7NYBh
	 k2p5H0x+tq6as6G0+ie5W3g9MuAuD/FG4QPUFtY/HoRCVtc3CMpuhmqukekg+p8dDog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004385;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OpF2934Y+JPvzd0uGyjRQo9nTTO1hYABojonJJkwJzE=;
	b=BwxTMeQckC2vcKxkPrguPDTpFE4czKMOonc70abjGqOmJsmgJ/MnsKHWHQPK9mdTjd2T
	 bJzIVGJcBwSFRdeRiEwGi+GWJiO2DOKyjm0szpWGgV5KRNUSPq52F/aU3t5fVWiAc80D3
	 eDm0i0OUe2raSd6usP2MYwL/Qx8LZIes35xnEf4xc/muRxs/0E3WsYwmwW6awkrw1QbS/
	 KgFZwRm4u07y5Hnp4WYU6FicVh2kxAhuiCcBPYf106JelRfJd6iwfvikUkr5hVGqgz2Wa
	 AOuzWlpqVI32p07PiM3SYxSzxoio1LrFfkqn+lz9+mzFxa7P/5CoS3P7r5S9p0XMCgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfKdBcTr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B1F07606A333
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 05:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfKdBcTr
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B6E401F000D9;
	Wed, 23 Dec 2026 05:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798004385;
	bh=OpF2934Y+JPvzd0uGyjRQo9nTTO1hYABojonJJkwJzE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HfKdBcTr2KTgmFTB7wGVQgwF9b7NTJOl4O00nA55eQIer70mxzuNjZHgBHaTemr4y
	 UJtWnaNwq8CgaIzrRI9lBJMDHQrAPxoxIpHfFbTg24q9/0khmxu1s6ZsqVjRhCGaZ+
	 ebCw8i04s5P8csFLs7wAjYcuR0T3KdyIKJDJOwB7kVCJQtvHeV5WdCr4zH+I5akXfz
	 HQ9a2cD8wzwo+xFR1E3jnlnF+SfJVYcA9ZN06/ZUX50Ze/wDbzKXMI3evjYmKCJA6q
	 9NSbIBP7Uymumaf1iWGEivwAoOAaDnM//9xd+cXsAmJTACpoJDPXMFz4RbWIvWxuaj
	 9qM8/rATjLGiQ==
Date: Wed, 23 Dec 2026 07:39:41 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, sudeep.holla@kernel.org,
	stuart.yoder@arm.com, linux-integrity@vger.kernel.org
Subject: Re: [PATCH 2/2] tpm: tpm_crb_ffa: Synchronize commands with device
 removal
Message-ID: <aytenTC6osLRPz65@kernel.org>
References: <20261223032057.129860-1-jiangtianfeng@linux.alibaba.com>
 <20261223032057.129860-3-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261223032057.129860-3-jiangtianfeng@linux.alibaba.com>

On Wed, Dec 23, 2026 at 11:20:57AM +0800, Jiangtian Feng wrote:
> The global FF-A instance, shared message buffers, probe and remove
> are not protected by one lifetime lock. Remove can free the instance
> while a command or busy retry still uses it, and it leaves the device
> drvdata pointing at freed memory.
> 
> Protect the global instance, message buffers, probe and remove with
> one mutex. Pass the local instance through internal helpers so an
> in-flight command cannot dereference a freed global object.
> 
> Remove now waits for active commands and retries before clearing the
> published instance and freeing it; later callers fail cleanly.
> 
> Fixes: eb93f0734ef1 ("tpm_crb: ffa_tpm: Implement driver compliant to CRB over FF-A")
> Qoder, an AI coding assistant, helped identify the race and adapt
> the fix. The unpatched driver was reproduced with a synthetic
> direct-message lifecycle test under KASAN.
> 
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Ditto.

Br, Jarkko
