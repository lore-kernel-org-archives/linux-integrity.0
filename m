Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044718;
	b=S6u26nuJlywgEoUpuTHZxEQoq3W0ma3QouLUtu7W0gQgkUwR0dYssaFiN5sRbna3Xcr5
	 ZCxMnQ6T+2waoHKKf0mqEIPpwTV6f7VJmGh8MkdV33S7eSbMKPTkzKDA1Xn4MlEUGTGEt
	 7ca/TMqQyWTCzAGanCc3UURmE2GaQfmu4EKmg/YCTZYaVFDkDGXLKsV/1ekkrxA3Sn3rs
	 6VpmLVP+gVf7cQaS4ZGjd5ymK7Q82yDBjhqKOS2RqMyYMZ3ckNVGlHD3FyffRBc3qg9D+
	 LBqEYxTlzfZApB2XRhothqJ/c1PeQthNtxeIcj3adtAeIWgUeHA/pITfYoilFlVq6PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044718;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8y68pc7KRw75rlMon3t1ZnqUIPE73wsXbGPaklLNErQ=;
	b=YSdPkdnmUkJFnwWvmpIv18TdLBAuyGCNL++NFYb5zqw4OHC4Az4agGFcJKvpuJruUGmg
	 /cR8lKD3ihVHIFvU/RcG/PNeNx3mFhNy7I/M5trEbJLsHxcnogrhpno2FEzEVgGfhzgv2
	 6dUqwf99Uji+EhGw4WQHdlAepIqUGqGZegdRs7PxdTuEME16jCRcv44Uu8nB9bs4MWCei
	 u7+MTU7AgUeC7Pscmp9RHYia+TuocULs8LwfviQ9bDOXZ91/Ed2fwHhZl3Ww9Fq0qEyB5
	 UNL0aB8wLc6Deg9R07AY5JaNJ2PVjjmoMfNpErt6NDe5DQRqHTAf/7ojgfFz9V3Tj1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Vwf1/yoj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D4D1C606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 16:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vwf1/yoj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 815601F000D9;
	Wed, 23 Dec 2026 16:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044718;
	bh=8y68pc7KRw75rlMon3t1ZnqUIPE73wsXbGPaklLNErQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Vwf1/yojwa1rPupc+RcFETFNUKH1mtpihNLcC5eGolPByxoVgZoQsY9o9lMvXG3S2
	 LeAInBOm2M+GBoJ56M8nxEDyeAJ8ZXccYW4rmIjhgvP7NDSR/WgX8uiDCtYg4uxwiz
	 tv8JwbjGV5/LfD4A0wXv2S7IvJzL3vkiyj2vImxEQ4lghxkMRETeP6W7p8VVvrWaWj
	 VryJdotzzj/XXwOsm9PxyLKhdLmcp/7FwKYmIzdZB7VAgfBqhMDRTO+g8Rtjdr8lwO
	 +iEhVcxuOzBbOuaMzYDQ80DBlFzaPuOa9CJmLTSeP4P2UPbz/MTIiji7/NFGbgDQNU
	 9UPni3DpK5tVA==
Date: Wed, 23 Dec 2026 18:51:54 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, sudeep.holla@kernel.org,
	stuart.yoder@arm.com, linux-integrity@vger.kernel.org
Subject: Re: [PATCH v4 2/2] tpm: tpm_crb_ffa: Synchronize commands with
 device removal
Message-ID: <ayv8KgN2QlO9u9JD@kernel.org>
References: <cover.1798039460.git.jiangtianfeng@linux.alibaba.com>
 <ade69c1c279bd35da570024549a694b5128d59fb.1798039460.git.jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <ade69c1c279bd35da570024549a694b5128d59fb.1798039460.git.jiangtianfeng@linux.alibaba.com>

On Thu, Dec 24, 2026 at 12:20:15AM +0800, Jiangtian Feng wrote:
> tpm_crb_ffa_start() and probe-time interface version queries use the
> global instance's FF-A request and response buffers. If
> tpm_crb_ffa_remove() frees that instance while a command or busy retry
> is active, these paths can access freed memory.
> 
> Replace the per-instance msg_data_lock with a global instance mutex and
> take it in tpm_crb_ffa_init(), tpm_crb_ffa_start(), tpm_crb_ffa_probe()
> and tpm_crb_ffa_remove(). All message helpers are reached under this
> lock, so remove waits for active commands and busy retries before
> freeing the instance. After waiting, remove clears the global pointer
> and FF-A drvdata, then frees the instance so later init/start calls
> return -ENOENT.
> 
> Fixes: eb93f0734ef1 ("tpm_crb: ffa_tpm: Implement driver compliant to CRB over FF-A")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

I'm happy about this. Thank you.

Now I will take my time and think whether replacing with a global mutex
is good idea. I.e., we have a topic.

It does not matter whether this is the correct fix or not. Now there's a
point in the solution space and we can think where to pivot from it.

Exposing wrong conclusions in the right way is IMHO the whole point of
engineering.

Br, Jarkko
