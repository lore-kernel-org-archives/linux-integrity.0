Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053487;
	b=lhqlY3F9laC0KJO+PERVm4xyBGGR+2vxevRutX/pSQyVgndGbjJdwPaaxCX2Mxti/b2h
	 yqkXPlOcfZBqEv++spyO/bRKOjXyZiL6x7Z+WbvQoEv0dbehjmTNnaK87eRmOQr5bE6qc
	 1Fy1uLQOkXRpxJEsDLIO5nQXeT7MIp4VDuT4V8bgmkMHhZm3ffcHmAijNr2isdauNrcqC
	 naoU64gCMIg/tuRpcYiU9lSHTmDgLWLAKJJ1JT4uVUpApdV8PYq6D4FHhuP6I7Fko6whZ
	 ooZ5u34vEllmJCYN/IMO16JLFgE0l5G4i5QvJ01zbGKwubun3uY7qIm47oiL0pe9J9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053487;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=xrV2o0QNPnoxa2GN5BARy9vJZIf/oJpIv/FnikC2xsc=;
	b=3EbNCrSzp55UCsxv1BI9u83kCTpob/MTDxNZ2tVyas1jnZ6iQxTGFXPYMvvJbo6KdyKT
	 CXuo+IMA6oN3uaWz6SgnD5+oxzQgXs0pNatyZ56sB/eep1QIylxZWE69nARlAZiwNNE5g
	 29oHOpKDD2QM+9XyrrtkruW4AbovZMNB3YHatrGWAwGH8iWHaQF3KRSeCF/khHhVVDbgD
	 6aN6W3sImlDtQnz8fBuqd2dDPn85YSpUKU7dRaK4xVjDdelddyunIQLMw5D/hN46R9A38
	 AvRBMQLVwqeEC5W5VroXjzPWrMP8asv9O4VUJUOA8goTsofL6EmTHCBBE3m83iZhpUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V9zXr/zR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2D8F9606A31A;
	Wed, 23 Dec 2026 19:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9zXr/zR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 09D391F000D9;
	Wed, 23 Dec 2026 19:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798053486;
	bh=xrV2o0QNPnoxa2GN5BARy9vJZIf/oJpIv/FnikC2xsc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V9zXr/zRhW9JVQW97PIxizGtGws1z57I+oIL+odKybQCRkwQYlldrh8hy5pxjiBvk
	 GCVoeQZPPzfLk++7smUz7JY+vO0wvhVMXXYoT6vFZLPHpcNU3J3lZjHNCI5TeTNn8E
	 OnKe0XyxvW2qGlwM3ndU0bkTl7C2CcARpd94AZnbjZ7twEDEF9L0bb40v4zLRQS8dq
	 JCqsPUgHHOAuPi7WrThQt4jt6EdYF+bNrjAvDNC5rqkii6fNeJ5yGVMiVM5Tr5R8Jk
	 cvpakngaGhBO+6fAZPK6D9MDGeG3eIQq2b1NlOhJeo9GGLY5WlPK9iEI8Xb5XNfY0m
	 RaFA3+gk4xYog==
Date: Wed, 23 Dec 2026 21:18:02 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Brian Cardozo Unrein <cardozounreinbrian@gmail.com>,
	Peter Huewe <peterhuewe@gmx.de>, linux-acpi@vger.kernel.org,
	linux-integrity@vger.kernel.org, regressions@lists.linux.dev,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Subject: Re: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID
 PNP0C31 after platform_driver conversion
Message-ID: <ayweahLBhYw2bYGR@kernel.org>
References: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
 <ayr0ZezQFInyqjLb@kernel.org>
 <CA+WDs22wgKgT3D2XN6JF54RY43R_qKh0WAQThGrddjAA-LPDgQ@mail.gmail.com>
 <aysuYwNC4RNZ8VVR@kernel.org>
 <CAJZ5v0ipvau+qJ-ievph_+rGDstAn5X_tbcwqU0tebFWh9L1Xw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJZ5v0ipvau+qJ-ievph_+rGDstAn5X_tbcwqU0tebFWh9L1Xw@mail.gmail.com>

On Wed, Dec 23, 2026 at 08:06:07PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Wed, Dec 23, 2026 at 3:13 AM Jarkko Sakkinen <jarkko@kernel.org> wrote:
> >
> > On Tue, Dec 22, 2026 at 09:49:36PM -0300, Brian Cardozo Unrein wrote:
> > > Sorry about the previous email, English is not my first language so I
> > > used an LLM to write it. Here is a short summary translated from
> > > Spanish:
> > >
> > > On 6.18.66-2-cachyos-lts my TPM 2.0 (Intel PTT) works and creates
> > > /dev/tpm0. On 7.3.x (and Arch 7.3.6-arch1-2) /dev/tpm0 is missing and
> > > there is nothing from tpm_crb in dmesg, so I can't use the
> > > linux-cachyos-eac kernel (eac-setup fails with no TPM 2.0 found).
> > >
> > > My hardware is a Gigabyte H110M-H (BIOS F28a, i5-7600) with Intel PTT
> > > enabled. In sysfs, MSFT0101:00 has hid MSFT0101 and cid PNP0C31, and
> 
> If PNP0C31 is listed by _CID, acpi_pnp_handler will prevent a platform
> device from being created for the device object in question.
> 
> There are a few different things that can be done to work around this
> issue, but I'd prefer to start with adding a list of device IDs for
> which there is a known platform driver in the tree, including MSFT0101
> for starters, to acpi_pnp.c and making acpi_pnp_attach() return false
> if the given device matches that list.
> 
> I rather won't be able to get to that before Jan 10 though.
> 
> > > points to pnp0/00:00 with no driver. Booting with pnpacpi=off still
> > > doesn't create /dev/tpm0.
> 
> Definitely a mistake.  The attached (untested) patch should at least
> make this work.
> 
> > > Other users on Intel 100-series boards (H110/Z170) reported the same
> > > thing in my CachyOS issue:
> > > https://github.com/CachyOS/linux-cachyos/issues/1200

> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> Subject: [PATCH] ACPI: PNP: Do not use acpi_pnp_handler unnecessarily
> 
> Do not build acpi_pnp.c if CONFIG_PNP is unset and do not add
> acpi_pnp_handler in acpi_pnp_init() if pnpacpi_disabled is set.
> 
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> ---
>  drivers/acpi/Makefile   |    2 +-
>  drivers/acpi/acpi_pnp.c |    3 +++
>  2 files changed, 4 insertions(+), 1 deletion(-)
> 
> --- a/drivers/acpi/Makefile
> +++ b/drivers/acpi/Makefile
> @@ -51,7 +51,7 @@ acpi-$(CONFIG_PCI)		+= pci_root.o pci_li
>  obj-$(CONFIG_ACPI_MCFG)		+= pci_mcfg.o
>  acpi-y				+= acpi_apd.o
>  acpi-y				+= acpi_platform.o
> -acpi-y				+= acpi_pnp.o
> +acpi-$(CONFIG_PNP)		+= acpi_pnp.o
>  acpi-y				+= power.o
>  acpi-y				+= event.o
>  acpi-y				+= evged.o
> --- a/drivers/acpi/acpi_pnp.c
> +++ b/drivers/acpi/acpi_pnp.c
> @@ -359,5 +359,8 @@ EXPORT_SYMBOL_GPL(acpi_is_pnp_device);
>  
>  void __init acpi_pnp_init(void)
>  {
> +	if (pnpacpi_disabled)
> +		return;
> +
>  	acpi_scan_add_handler(&acpi_pnp_handler);
>  }

I'll test this (after holidays).

Putting to my TODO-folder.

Thank you.

Br, Jarkko
