Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004365;
	b=OGCvnPqUchVMXHeliKmxvG20HaQvX7c9KdwBUKUlv46klWsCkvZBPILEnSCLywH4ljy3
	 3FigfzMCD0em/r/JtTedEYLjaK4OYbMZ+0XdZXghz1kf0TL1rXwBtdO7VtHO4xZW+TjXZ
	 QZ7STbCEOqp2DxCZmXq/bIwj5J7tD6Y14JM0KD6RjQlfPVhZtrxqgZBnDWOU9IiyNLTlD
	 zVRHjH0YMtLvbQO48EEZP22T9mTVLJt38gihR58DdqOftkAMkdIoxPr51bmiUdHB1BJRy
	 Ubbo6Hzg5PTrKgFjfl0SdQXThdnUfnAMmhN/JUML+JLa185kYWL0OwSyN8rGubkymVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004365;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fJ+xbK63omBBOCnREEvgrQnk3YFId7MRyu1RbpIdgEY=;
	b=DFPgdpMbabS58I4bb++meCrZ1vAKQm3TGsRFMh01dJz1u3m9rTwx5x1qnppmE6RUKmB+
	 sMKyGJtu+1XrsNhIpHOOylonX35sf4NCd/veNf5BxqQOBlnKHTytwjA7N/asPlxzeWdDs
	 /3htFChYQxnMfAVYYlh7bduL1TwRrwMLUzZI0BGK+PgboIQyK1R3X2cCMOJVBqAPoixso
	 EnnR/MfxUQMaVtIUQ1yL/WC4ZmDtV5x5H1zXC+RoM+tpNTAVjMBS7QkAfTl/wRMQc1EOG
	 mABrkyTKvsWZVDnoWPXyVVy2gI35vwL6xhm7c7Z6Gr+PyYrkkFGBJpl/33n7VoofZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jl8A/wZ6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 59B1D606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 05:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jl8A/wZ6
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 65F751F000D9;
	Wed, 23 Dec 2026 05:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798004364;
	bh=fJ+xbK63omBBOCnREEvgrQnk3YFId7MRyu1RbpIdgEY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jl8A/wZ6//Bb1nqRnIybNmNiLb7M678W6ujZKZ7tHalYk9PPOIMDEWNlBLRm9KATX
	 nBqfHyDv4GYXJgb8c5RzEIIhLnPCQnhugOKvxSi++z5YWmHyOeLPs4Xr72wx/Aj69i
	 AkkkwHwqJhSqSXDU0uz2lug/U67o/r7cawyYHOINA47bMN/rMfcGceS/KR/e665RR6
	 x9SPGJFjP60sVqRfdoYesa3wEWW3PnfWXisihjXKmikfoUqdDeL5+omRlyNAFgASQQ
	 2IH3alOCGfuTBrKIFIPdpPXpnXfQf0EVqLSrOuZOvPTFFvvTq2Jao3uD1qBRuX8wHj
	 cest/dlGpnJsg==
Date: Wed, 23 Dec 2026 07:39:21 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, sudeep.holla@kernel.org,
	stuart.yoder@arm.com, linux-integrity@vger.kernel.org
Subject: Re: [PATCH 1/2] tpm: tpm_crb_ffa: Fail unavailable FF-A operations
Message-ID: <aytef0zvNUpb6pPW@kernel.org>
References: <20261223032057.129860-1-jiangtianfeng@linux.alibaba.com>
 <20261223032057.129860-2-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261223032057.129860-2-jiangtianfeng@linux.alibaba.com>

On Wed, Dec 23, 2026 at 11:20:56AM +0800, Jiangtian Feng wrote:
> When TCG_CRB is built in and TCG_ARM_CRB_FFA is a module,
> IS_REACHABLE() is false for the built-in CRB driver. The inline
> init and start stubs return zero, so probe treats an unavailable
> transport as ready and later commands silently skip FF-A.
> 
> Return -EOPNOTSUPP instead. crb_acpi_add() only translates -ENOENT
> into a probe retry, so the misconfiguration now fails explicitly.
> Other TPM start methods do not call these helpers and are unaffected.
> 
> Fixes: eb93f0734ef1 ("tpm_crb: ffa_tpm: Implement driver compliant to CRB over FF-A")
> Qoder, an AI coding assistant, helped identify the issue and validate
> the configuration semantics. Real TPM hardware was not tested.
> 
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

I wonder if that passes checkpatch.pl --strict.

Please remove the clutter and empty line  between the tags.

Useless noise.

Br, Jarkko
