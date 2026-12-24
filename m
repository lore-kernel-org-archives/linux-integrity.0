Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129877;
	b=vz7/B1rBzQFcQHWduRcigpfJjQInBn5jpM34zk8y8kVyG/jNdnri3FDUqrDX+o4a7ehh
	 wxNjXjjrvQ8cirlum1oe1L/goCTJ4LhO8wKZx2HTQcWJ9K0ykmHKidpkQNaZdr/Oyz8Nf
	 oioBXcpv4qEWqBoF+pSHk30/pF2Zys6pDHpJ4+77Z+bm0V4MId0i7mkPOMnrpSgL101ZM
	 uc5KtmDZUKv2N8m/lmPKKHI2kaMlDOq4J0wHfd1PMPAizSBhGCGFgm9i/Jp+MmcwpB0EW
	 6JvU1NRi0oVUNIwOrh4AVk4P52fnxTiqraevZzuz/YPmOEHK++BcyrLPdtL0FkpUYOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129877;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zozz8fWXi8TqiqCzmg9WUGjBxvxmL79E9XcZ782xiAI=;
	b=yKeK2lhmDCK6nORU0UOpnrLKFftMeD7nJwShTllBoGD7643fDSbkgV9C0Uvrni75JQxy
	 oQwgmgoNkshKaFpjtq0ulI6nlfeC1NrG3v2eQYW8mhx6kmF349VDcYs8ZR8TzfxKImNxO
	 bBgsQUklg6V7lj8YTMngrotbyHIh12b6uLLZpZ+vIvdzubVOSClEl1xp9oknXAAjwfRmr
	 xAMOWplXBC7xWnx5OjArvrHyCXE7JBZ5pZacDgfVltdvmeqP0GruEa7PaQ6WHFl90dR+R
	 z/AgHyJV8wSCMax5Wcm++aFmVOuvKvg6HYRsjx+NbXsaH85qTqguwopP1zDZk9yB+3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="yZ1nw/fg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C95606A31A;
	Thu, 24 Dec 2026 16:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yZ1nw/fg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B788C1F000D9;
	Thu, 24 Dec 2026 16:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798129876;
	bh=zozz8fWXi8TqiqCzmg9WUGjBxvxmL79E9XcZ782xiAI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=yZ1nw/fgw3DjISX3v9PEEFxlpr0saO8+4Q9zE2fp9+obNGL9Xd5gwNXgKScdeQu5j
	 BL6AMCyxbM1xeruX3r9254iAbPBuhys1ZgxEHCEtDZUjWDzYP7YHxs2RuFupKB6UGh
	 PB3HKWDx19xrHrAXKd2sVn/apIG8USOWLSCkGJnE=
Date: Thu, 24 Dec 2026 11:31:15 -0500
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, linux-integrity@vger.kernel.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org
Subject: Re: [RFC] Pathwork guidelines for linux-integrity
Message-ID: <20261224-festive-chimera-of-peace-ed6fbc@toolbx>
References: <aygAotEWWHdMcfcn@kernel.org>
 <ay0_rvZ3hNkL61NU@kernel.org>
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
In-Reply-To: <ay0_rvZ3hNkL61NU@kernel.org>

On Thu, Dec 24, 2026 at 05:52:14PM +0200, Jarkko Sakkinen wrote:
> I wrote some tools with a compact Rust-idiom free codebase using libcurl
> and libcrypto (no unit tests, no async, or any other crazy stuff):
> 
> 	https://gitlab.com/jarkkojs/kernel-mcp

Would you be interested in making this work part of the existing
maintainer-container project?

https://llore.docs.kernel.org/en/latest/

-K
