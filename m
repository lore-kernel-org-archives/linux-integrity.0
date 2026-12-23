Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010306;
	b=FSDFhHeAia7URGUyujtyS0h6MRS5kaig6v9PItLsUOIHsEUGOLgBkHFtZAyonWILm2AH
	 SNVbCAQ3tbUrUJUOoJCAiLgdsvC2dUkbvnaBM9pVdwKr8SDmbEw8P9JOg75D/dHktWhCA
	 1cg/s27yd7THSV35obpzaSBpmjYUeP/nGfLIvDCON+RCa5hReWuB0TgSp15LAVc1OU3Fb
	 oi+1UlYDWUXtjHl1y3k3yR1MR1HIEU0UcDJmd82+C9jKMWquTnOr9pA32zpZsI9JXnFrK
	 kLtL3Hsfz1Wjnud3EugIEGBhIzvosgO5q+/MV7fWA/Ej76R9r8LcCnxLfgxS3PGAGbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010306;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2Yqv96yjRuKQfM+0WVG6DDzyg8p8ouayyyzXlmbqhJY=;
	b=eGK7AO/YnY3WyH0ylgOzN+3Fy/jB+jzsrqekiVV3cBRXeTwN/JM9/BQ3xa2QNg/wTULm
	 a2SkutIkdwFTecxjsAyhYWWLTJj6OOlQnwQQ2KvGEjDbzggg6lvH43cnXAJiWoaCa9d15
	 /ClllUw39+ry3KT02CNTHNy+xq0z6i5icdd2C+bsMhepVC96jqBNBVWYHnJD3RmJjDNA9
	 5y8uzltcVfjbiOZi/Ldn14XptHU8pENX4m5zQHhy2Zbom9w32Pmrna3EF0dQh4dI7RhZQ
	 J5we3PkYRRnpxv+8huJsI1eyFokCHZ067yL6wLVL1OMchPh0ytIsK7LHPXuqxQcaUWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcBrRIQR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DDA85606A334
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 07:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcBrRIQR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F3A2B1F000D9;
	Wed, 23 Dec 2026 07:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010306;
	bh=2Yqv96yjRuKQfM+0WVG6DDzyg8p8ouayyyzXlmbqhJY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UcBrRIQRJvhIasAuA7C1qNRZoh68ZKlsUCNtcO3SWc4v3xfuDdJADdGn6ksVnaX20
	 Xg6KnciwM1RwWS1h7U0ADJG3Qd02VLKfDnZiiEF+nL6JJ3+gzIRgiVo2qRpR0LgxUB
	 VtOih1MSOPzntna3rAe5WcsmTbHVjR42Qzbpl+hWWSPvGx93Er3N5RPqZgUUSEJ7UJ
	 VRKvR3636NMf3sSPCANg/e8tbhr4uj4a4iWKNFAArnl6mf4DAy5NwjyHg9OSCgx2SV
	 bTihoIHWdCP35fBg2lIL8/laMXJJ9gnyHP6FQc8ypqyagErUvQa+JxvoXgIrYVdVC0
	 I2JFONkMVQ2vQ==
Date: Wed, 23 Dec 2026 09:18:22 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, sudeep.holla@kernel.org,
	stuart.yoder@arm.com, linux-integrity@vger.kernel.org
Subject: Re: [PATCH v2 1/2] tpm: tpm_crb_ffa: Fail unavailable FF-A operations
Message-ID: <ayt1vo8IMEYih9Xd@kernel.org>
References: <20261223062900.736594-1-jiangtianfeng@linux.alibaba.com>
 <20261223062900.736594-2-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261223062900.736594-2-jiangtianfeng@linux.alibaba.com>

On Wed, Dec 23, 2026 at 02:28:59PM +0800, Jiangtian Feng wrote:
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
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
> Changes since v1:
> - Move the AI-assistance disclosure below this separator and keep the
>   Fixes and Signed-off-by tags adjacent.
> - No code changes.
> 
> Qoder, an AI coding assistant, helped identify the issue and validate
> the configuration semantics. Real TPM hardware was not tested.
> 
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
> 
> base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
> -- 
> 2.47.3
> 

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
