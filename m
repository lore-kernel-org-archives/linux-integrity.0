Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971729;
	b=acNVm+w+zyXPokP1Dts4B/HhkP62qt6OxKuxTS8U/mX92Ba0x2UkXDwFXxsvcKu5+VFU
	 LgBBAaV9dQGbkTzTHxTG6GA/j5IcKco2wetDtYwhz1n68xnmqsC+LSv/KxX80Ld+Mxfdy
	 9NuDcbzKlXjyf3lomiMHOf70xx8cM//iO9Yp/M8OIZRlHF++lsxBXWH6+p7n+dwwPBgYy
	 RxpJnm6rX6qj/+vu55BlGP0d8sLCWcvsBAdoVLFINd+gFqk+mgE8BFJNPYXQvA1+VSa6B
	 aREnAVy3UJbnzYHSx1coezKWciuvmiOvUGB1aIEYjv08w0ftOTl85K6jyrk54Em/Xzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971729;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UXuT/fmAT0CjX55bLa3TOUTElri8GKeQcYPiIEh63ls=;
	b=Uc1k9NdIIrulaSt33hVQ748fp6G55LJMaiLKmUZ2coV79ZmvqcuZEMpN1AsNtulhqN0a
	 YSgBSdbcgmi/Gp4FPdf+XfuW6/NL8EllzYYoIAuzbYzpN/MrWR4Sml++Ffq5wzLAYNOoZ
	 8yPGIRKbt9gy5TwUkACto919yq47kJcqXOQPUQNWxqGXO/njpCWrUvCHPHfXVQWBdI7Pb
	 SHhuvYo38Kkq34vjqE+jQmi2S9nyZSvTF+gWooDXSsk/rof7IpdYxNx4B97l90usE0TCw
	 ee6YvxTWbw4FYe9q6Iy3Qnn7horz7VyYy//r78tqfEHJkSvDu8LcKkWhqXir1Mk1vFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q97pg0En;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 673E8606A31A;
	Tue, 22 Dec 2026 20:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q97pg0En
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B30CD1F000D9;
	Tue, 22 Dec 2026 20:35:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971729;
	bh=UXuT/fmAT0CjX55bLa3TOUTElri8GKeQcYPiIEh63ls=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q97pg0EnMy9Z9ga5Qob8ISNZWSPZD+IB5yoO+cq0DS53AKlFNtMti0K+6dDGVm9RY
	 5Sp1J5pCBXSeT8rr94kwSken+wTY8rlGQFOUINKVivrYLlyOuU1cjjy33CmU2ixueD
	 VHi7szp0O+Gv3vA1SDtMR5plIJ+BD3iVSv+f9R7tklK2IeVj+45OiE+jmCus0hDswE
	 MyoHFN0OcWhi3Ckn4WE2MB7IpMFTHBDkOOH3gGlg+v3kBrcfEp0o+ClkKTAhU3bhcw
	 EsTr0mE0ZthZiVYNC27BcmBkVKJxSXjEgEG1laWrCkGCjLi9h13h843EZ/tsYJAdTg
	 JUR+v6k7ttwzg==
Date: Tue, 22 Dec 2026 22:35:25 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Luyao Bai <bailuyao1997@gmail.com>
Cc: Peter Huewe <peterhuewe@gmx.de>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tpm: tpm_i2c_infineon: Fix locality leak on
 registration failure
Message-ID: <ayrfDXJOF1D-jaYh@kernel.org>
References: <20261222203253.2452010-1-bailuyao1997@gmail.com>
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
In-Reply-To: <20261222203253.2452010-1-bailuyao1997@gmail.com>

On Tue, Dec 22, 2026 at 08:32:52PM +0000, Luyao Bai wrote:
> tpm_tis_i2c_init() requests locality 0. The error paths after that
> release it at the out_release label. The last step, however, returns
> the result of tpm_chip_register() directly. If the registration fails,
> for example because the first command times out, locality 0 stays
> active until the device is probed again.
> 
> Go to out_release when tpm_chip_register() fails, like the other error
> paths.
> 
> Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>



Thank you.

Please take what I said as a word of general advice. That's how
you actually improve. It's only for your own good.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
