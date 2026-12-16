Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437761;
	b=PLNhIbZhXdISrnpRgx8UwaopmJtFbDlPwmnlEVWgY4ENk2jD/KCacUANyVO5kfKyI5/m
	 xEYK7gncDeWo2Fn+Z+vZ1xzIZQLWhaEQRdI+HfG0yrubFWA9dR9MNnTFST4YWrqRgN6CU
	 IRJg7xLpzXlpA1VxBg9MO/Hjj772KAuNTzhkfT1pMXHC34TdpFQNgaHwzEJcZKFOwD6aW
	 wna+Y9EkD4wrwZevPVgYK4z/8zot5BzJcVYoCzgmDvwE1PocMOCbAAReAHvlbeZAN29LO
	 oM11hSbzjsgd9DPu0YfLTnCY59yKLiTH8O6kBlztsAqjdgxfBamATAhqW6RHuv/2ppQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437761;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=acn7dxYnGHJlLzW/IYMz26fy8u0jj1pc8DChX1oerpI=;
	b=nuZnx8aWM2fJrAPLYUpgnSiSZ7Cr/ybRRP5ZmIES1bJpqxXyKru/LCc0Y5afWl6/XEfr
	 0H8x8ffCj2fZvYg4CgnTQF38N45XYuBa6XbrhjeweYKmFwtuXofW+stLUiKtr7ZUmM2fS
	 9+ZQYUPpRr1xWz/cFqFYBE7Q3W+J0BHuI+9ze0rYuejxerxp+SC9T6LEKtkSRbXsoHugq
	 fzZ3ccgIYPvq65fGGVNW/3vXDxWgp0kT9ys1NXdCrZPRdiw/mqAHgyFev1pNkUrV8CWL7
	 2yhdGcA6yz3HQVNod9VCj7tr53C+07pG9CHq4PZm9HLxn1Ap2JwwQzxjp7ZHbjG7IqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViWDKWHE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D4AD6606A329;
	Wed, 16 Dec 2026 16:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViWDKWHE
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0E4461F01565;
	Wed, 16 Dec 2026 16:16:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437761;
	bh=acn7dxYnGHJlLzW/IYMz26fy8u0jj1pc8DChX1oerpI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ViWDKWHEKNiTkfuFLrtjF67z/q2adrdW//ykgMZG9tS0H0BxDNmy8VAz9VNOCrRee
	 VWSPB2D/9rxO4My1+Jgo/778AD8bE87foh0DPqPV3gUsH1DAApHZq6MFbsvpj0auX4
	 Kc0CT2QMMnchaAbtpmKhaPtuRjyUbaZafLsDCXl3bgrLDbKqAzbU8QPCalSB9mYxY3
	 iRp5apMLxlFysEhsWCDeBe6M6A/LFupyE63AZI0EydCVxThELPwgapXPF84dk52itS
	 BNAU+Iegc1h03hpMy07RET2Ho8BLhLZki8B6k1XQX1tZUQvD6i23BYb5nyrl8Lakra
	 8K/waIXS/IW4g==
Date: Wed, 16 Dec 2026 18:15:57 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Snider Calvo Quiros <sniderquiros5@gmail.com>
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org,
	linux-integrity@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ACPI: PNP: Do not claim MSFT0101 CRB TPM devices
Message-ID: <ayK5PVyuKlDWNtwE@kernel.org>
References: <20261216021414.9895-1-sniderquiros5@gmail.com>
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
In-Reply-To: <20261216021414.9895-1-sniderquiros5@gmail.com>

On Tue, Dec 15, 2026 at 08:14:14PM -0600, Snider Calvo Quiros wrote:
> Commit 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
> made tpm_crb bind to the platform device created by
> acpi_default_enumeration() instead of to the ACPI device directly.
> Some firmware, such as the Gigabyte GA-H110M-H (Intel PTT, BIOS F28b),
> describes the TPM with _HID MSFT0101 and _CID PNP0C31.
> 
> PNP0C31 is listed in acpi_pnp_device_ids[], so acpi_pnp_attach() claims
> the device and acpi_bus_attach() skips acpi_default_enumeration(). No
> platform device is created, tpm_crb never probes and /dev/tpm0 does not
> exist. The same machine has a working TPM 2.0 on 6.18 and none on 7.3.x.
> 
> Do not attach the PNP handler to MSFT0101 devices unless the TPM2 table
> selects ACPI_TPM2_MEMORY_MAPPED, the only start method that tpm_crb
> rejects and leaves to the FIFO driver.
> 
> Tested on a GA-H110M-H (i7-7700) with downstream CachyOS 7.3.8 and
> 7.3.9 trees. Without the patch /sys/class/tpm is empty and MSFT0101:00
> stays on the PNP bus with no driver bound. With the patch tpm_crb_acpi
> binds it, /dev/tpm0 and /dev/tpmrm0 appear, tpm_version_major is 2 and
> tpm2_getrandom works across 11 boots (cold boots and reboots).
> drivers/acpi/acpi_pnp.o builds without warnings with W=1 on mainline.
> Not tested: the FIFO path (no hardware; behaviour unchanged by
> construction) and suspend/resume (the out-of-tree NVIDIA driver aborts
> suspend on this machine).
> 
> Tool use: the root-cause analysis, the acpi_pnp_tpm_is_crb() helper and
> this changelog were developed with AI coding assistants: Antigravity
> (model: Gemini 4 Hydrogen) and Claude (Claude Sonnet 5.5). Antigravity
> read the kernel tree and produced the patch, starting from a helper
> outline proposed by Claude, which only saw the dmesg/sysfs output and
> code fragments I pasted. I asked them to trace why the device stays on
> the PNP bus and to propose a narrowly scoped fix. I reviewed the patch
> myself, built and booted it and ran the tests above.

This should not matter as your understanding should be equal regardless
of tool. I.e., as good as you had made with 'ed'.

I have minor distrust that this is the case because the amount of test
environment information i.e., what LLM bots write to pub's toilet wall.
They use documentation as a messaging board and these type of commit
messages make you a mechanical part of that process.

If there is issue or problem, which of your bots I should address
complains?

Also, keep in mind that git log itself is a tool for maintainers so
the quality of it, is more important than the code change itself.
This type of commits will destroy that purpose.

Thus, nack. Come back with a better formed commit, and we'll revisit.

> 
> Fixes: 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
> Cc: stable@vger.kernel.org # v7.1+
> Link: https://github.com/CachyOS/linux-cachyos/issues/1200
> Signed-off-by: Snider Calvo Quiros <sniderquiros5@gmail.com>
> ---
>  drivers/acpi/acpi_pnp.c | 23 +++++++++++++++++++++++
>  1 file changed, 23 insertions(+)
> 
> diff --git a/drivers/acpi/acpi_pnp.c b/drivers/acpi/acpi_pnp.c
> index da886923b008..f3d5a4e8be4a 100644
> --- a/drivers/acpi/acpi_pnp.c
> +++ b/drivers/acpi/acpi_pnp.c
> @@ -339,9 +339,32 @@ static bool acpi_pnp_match(const char *idstr, const struct acpi_device_id **matc
>  	return false;
>  }
>  
> +static bool acpi_pnp_tpm_is_crb(struct acpi_device *adev)
> +{
> +	struct acpi_table_tpm2 *tbl;
> +	acpi_status status;
> +	bool is_crb;
> +
> +	if (strcmp(acpi_device_hid(adev), "MSFT0101"))
> +		return false;
> +
> +	status = acpi_get_table(ACPI_SIG_TPM2, 0,
> +				(struct acpi_table_header **)&tbl);
> +	if (ACPI_FAILURE(status) || tbl->header.length < sizeof(*tbl))
> +		return false;
> +
> +	is_crb = tbl->start_method != ACPI_TPM2_MEMORY_MAPPED;
> +	acpi_put_table((struct acpi_table_header *)tbl);
> +
> +	return is_crb;
> +}
> +
>  static int acpi_pnp_attach(struct acpi_device *adev,
>  			   const struct acpi_device_id *id)
>  {
> +	if (acpi_pnp_tpm_is_crb(adev))
> +		return 0;
> +
>  	return true;
>  }
>  
> -- 
> 2.56.1
> 

Br, Jarkko
