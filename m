Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438197;
	b=xAm2D71cgIbHnGk8KDYyIVUCRdb1eRtzBQ4Hf0mO1Ax/fm7i7jNOeL3hWrdAbVGanKD4
	 UH5VnLJms7NuaaYKc5oPQN5nX+Z6qcnZRA0nJbsfDn0ciBkNwCS6h5TMbLQy7r8bs/XJl
	 wepYd4zYsxa87kW+SzQgFm6G8UgC+keWAf/0nQ3Q6YRMobylS5/z6pJJCfb0bv3R2/yDy
	 UYGlXnhz2vQecoSLuMdpNz18BZQRXw3BuMuVC9YSqUr13ncXv4qGyBHyE7QmuuUymCSoS
	 lCCd2MbharfVBFccVduQDv6FYnuL9OpBInSzUJzsZP25lMwHI99HENTWTA7FyVp86ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438197;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PkDnLwNDClmH2gTd9Veqjk+xwUqI5demqltxXWn7eHI=;
	b=Bm4ht6F+Dn+CT3J0hN1qGw2Om1kUN+kHggPzfxwHGDE6bjumuBfrSY0GYRUqZhtUNf6Q
	 oHmY8ilonvL6uMkD+XqXUHNk7tYO7F9fAqRwMTuitG3pxIDuluUWkVhLv59wggu5atXv2
	 6ZTKT3aYrNRGR4nqCbJDtnKAq1SeGWmHDPNuRm3uO2C/WkC94odalU5hviFVMGAeMtFW9
	 ZFEKLOyYTR0trYsszwH2YhiN6PMYWwgYHI+jLEgO+8sCW7uJVe0NmgPYU1eF4c6env8Yo
	 KCOExcfIg0n0qzKj/xuMwApOxs9k69drYvDPiYgkVsmygCrhMuVeXw2t/7jCfHiBMPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1Wu0iV5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0D543606A31D;
	Wed, 16 Dec 2026 16:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1Wu0iV5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 26B6C1F00936;
	Wed, 16 Dec 2026 16:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438196;
	bh=PkDnLwNDClmH2gTd9Veqjk+xwUqI5demqltxXWn7eHI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M1Wu0iV5iuMHRAX3Fpw/3Z6WpdPRsRmM51P6gXbzTARhVKpUKkZWeL9vx5qTtKlSS
	 AZtzDvC/NOt/GwYJWlIH+9FhlNMM974IcdNfimTlwqurKDc4d3h7jIt+I6CnW7x6bw
	 Z4DvpSDGo3C4VWoMm1q6/rp6NH8DKQHJ2vnyYnglpWfzcCoOlTeWRFnw0TJj+UFdsx
	 PpEtQudJhHyIxpQgwabrUb4SHOPYny5hAGV51fYN9oj1zxhVSF+zAgrUFSgoPoE1Oy
	 ctOXaebymIG8M2YBqDhAFi0jcLfmfa3R7vadqQ6/ANJyI4nuosLfKi2hLEtvFePDt9
	 SjXRd80MWMe2g==
Date: Wed, 16 Dec 2026 18:23:12 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Snider Calvo Quiros <sniderquiros5@gmail.com>
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org,
	linux-integrity@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ACPI: PNP: Do not claim MSFT0101 CRB TPM devices
Message-ID: <ayK68Kuw9bfoyMEC@kernel.org>
References: <20261216021414.9895-1-sniderquiros5@gmail.com>
 <ayK5PVyuKlDWNtwE@kernel.org>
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
In-Reply-To: <ayK5PVyuKlDWNtwE@kernel.org>

On Wed, Dec 16, 2026 at 06:16:02PM +0200, Jarkko Sakkinen wrote:
> This should not matter as your understanding should be equal regardless
> of tool. I.e., as good as you had made with 'ed'.
> 
> I have minor distrust that this is the case because the amount of test
> environment information i.e., what LLM bots write to pub's toilet wall.
> They use documentation as a messaging board and these type of commit
> messages make you a mechanical part of that process.
> 
> If there is issue or problem, which of your bots I should address
> complains?
> 
> Also, keep in mind that git log itself is a tool for maintainers so
> the quality of it, is more important than the code change itself.
> This type of commits will destroy that purpose.
> 
> Thus, nack. Come back with a better formed commit, and we'll revisit.

Something I stand behind to the end and put to my tombstone.

I.e., there is a claim that AI enhances and "makes better".

Thus, the only possible logical consequence of this is that quality is
expected to be "equal or BETTER" instead of "faster but WORSE". 

This is part of the faster but worse category.

Br, Jarkko
