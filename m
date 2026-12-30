Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594142;
	b=J4EOfb0mdED7FAoWEyb7LRmRxzVmMMj9VMqI2WNE6ciZ/RKs5bDpDYD9x22w6D43Awgo
	 ADM845wdcwPewJT8EbMrEvguLK0lpu1SocJYa/nrTQ1KVtlJWz91pfrT09UT1wt7l4yE3
	 f5VM5HoiuTDM72KaUVTUqBEV317h5nJNDx6MJoN61o0MvA6JoVmgpjsveB/tW6pKe3tUI
	 NlMP2/S8q9yw+i6NgBLa+ro7zP/RSYefieZJjXCE1Y54a0fRcxyiPvIrHbqTp513wq2E8
	 bLMUTuyyk3BcY12q9UG/s51+chfOWFxz12BIsm3m10YcrK/wiZWoIVB1rxEpqQIlTxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594142;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Eu7KuL9bi0vx2rOqZAIowc2aeGoTfv2LiH6jyEtlc50=;
	b=h+Ry52Ef+h0k/u/4UOcmMpm9eX88SgI8yzoCtu/Hy/Ehra6GNdJfont6B+soQHYWc0zQ
	 yt98rpxyqnmvq7dY5cao/v8SatNsxMk2wmQZeTYQL9SAcGv7cJ3dvqxRZcfhGA5vSJldv
	 rfY3JLOC/Swcqr0UlqRK4amjiA0wa841AuaARAHOe02+Lnd6JHbH4uOPrv4a+DcE1zJT/
	 BQwVIueMFsPh05E1DFa/qlJ7XeN++lDfVskey0sXCklUAWmH0VssGFw5E9GourKgXlj+z
	 sHohTHazDP4XABP3KtAvLM9CHYr3tBw5D3RuLIm/9nJVThB+pj50nHVUrmVsZ1S3N+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtGpJFHP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CB678606A31F
	for <linux-integrity@vger.kernel.org>; Wed, 30 Dec 2026 01:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtGpJFHP
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 223401F000DA;
	Wed, 30 Dec 2026 01:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594142;
	bh=Eu7KuL9bi0vx2rOqZAIowc2aeGoTfv2LiH6jyEtlc50=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HtGpJFHPmfUyVmraLlSrLMO+MuKzJTO8UMWV17+2YBwWAhJPiIBfHJfMPoVR8j3nV
	 1PSsFksq7Q2TPmXa7DDiCafgeIwfLyapI3fcBHzakfJDIzwOvd+xKuXO39ec8kkQAy
	 UJcGv/0UnFXA4IpgWl5i1kECucGKJ+GgBY1UYmTu0TmTqUWzHbCjSlhoFm138kcgSy
	 J8szUWw4rNMo88T+qDLVNyuZ2oGMnOPKf0yN1UzCYIpu00MitaYAdWPutMfhNrbHnb
	 wj+kpUKDmxBVXTkqd+livzC9iJTRjQr+Bb3dDnKPupaVEVEzjvl6wc4sdQA+zLB9jf
	 NNYz71COXEY9Q==
Date: Wed, 30 Dec 2026 03:28:58 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, sudeep.holla@kernel.org,
	stuart.yoder@arm.com, linux-integrity@vger.kernel.org
Subject: Re: [PATCH v4 1/2] tpm: tpm_crb_ffa: Fail unavailable FF-A operations
Message-ID: <azReWjSO3l5TXdzY@kernel.org>
References: <cover.1798039460.git.jiangtianfeng@linux.alibaba.com>
 <2f728990f836e1f9478f20fbbda36ccbaa5ad226.1798039460.git.jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <2f728990f836e1f9478f20fbbda36ccbaa5ad226.1798039460.git.jiangtianfeng@linux.alibaba.com>

On Thu, Dec 24, 2026 at 12:20:14AM +0800, Jiangtian Feng wrote:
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
> Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  drivers/char/tpm/tpm_crb_ffa.h | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/char/tpm/tpm_crb_ffa.h b/drivers/char/tpm/tpm_crb_ffa.h
> index d7e1344ea003..7c5947f2e64c 100644
> --- a/drivers/char/tpm/tpm_crb_ffa.h
> +++ b/drivers/char/tpm/tpm_crb_ffa.h
> @@ -9,12 +9,14 @@
>  #ifndef _TPM_CRB_FFA_H
>  #define _TPM_CRB_FFA_H
>  
> +#include <linux/errno.h>
> +
>  #if IS_REACHABLE(CONFIG_TCG_ARM_CRB_FFA)
>  int tpm_crb_ffa_init(void);
>  int tpm_crb_ffa_start(int request_type, int locality);
>  #else
> -static inline int tpm_crb_ffa_init(void) { return 0; }
> -static inline int tpm_crb_ffa_start(int request_type, int locality) { return 0; }
> +static inline int tpm_crb_ffa_init(void) { return -EOPNOTSUPP; }
> +static inline int tpm_crb_ffa_start(int request_type, int locality) { return -EOPNOTSUPP; }
>  #endif
>  
>  #define CRB_FFA_START_TYPE_COMMAND 0
> -- 
> 2.47.3
> 

I applied both. Thank you.


Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
