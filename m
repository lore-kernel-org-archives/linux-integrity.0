Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977194;
	b=eOpWDvPU4q8M6itD8f6w+wD2gdd06efT3Krlb0eL5lReDodIDj90DBpDzYlg7SRLG72S
	 9KY09g8KNUWaNlenmeUjH08xQ12+DmbgAGsDHT0XyIgYKrCSpqurdjf8/P0TTXfvR71lE
	 IWviXzAV+CaKhP5cenlO3C2t7NY1/tp44xocJGaA9pP8mShTyNzE8aQxC9NEJk9y4y+M+
	 H+obIfJ72Bn9tW49FAMrzL/0bY5Ht/8/O/7BHmiuUxCptSA7JDZ5mXCa2g1Y1Uq6nDagV
	 zFf4RDNkAwPDYZ1Ug30VEqi4NKmpYkkC3dO6Rj8HISipu6rJQW3ep4FNVsf2JHOiqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977194;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Dvbm5CaD605Mz+yvY4LBp6JqhrUAo3+12m48cPJWpnA=;
	b=2MY5yuX+Z1DIcgRJb7OmweJoRv7Zr6Miwqxu7IXN4uM9jMwdhgV+PXFoJmlMnlJ19ulk
	 XdsTxu8wylEpnqnQfRDc7h8UYBmPCi4TN9sHdwnm/pi7rtaUacHpVQFDaddhTDZa3DIIq
	 rdFpzWr7fCtKQ/Rawiys+PcVsGGIV2f1U+MkvFcWCvF6+FOQqrxf26ieQVeENE1wvbZz1
	 pT16JvsVE/Yv01/4oR6qnlMHX8fGv1/KUPk9tQLB5/qYWCvIlbL+L+7QrVGk9C7k3ueJX
	 jXQHX5RPUXlQXyTOknopDN/yq77AE6IjAC4tKL4WIeWMV2UIyoVtDg07gf9fM12CBLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGrARAaL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 43C4B606A31A;
	Tue, 22 Dec 2026 22:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGrARAaL
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D78171F000D9;
	Tue, 22 Dec 2026 22:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797977193;
	bh=Dvbm5CaD605Mz+yvY4LBp6JqhrUAo3+12m48cPJWpnA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fGrARAaLNrvOVMSaG1oR1KmLSu8xDolOnWDjfyXSLsKSXol56sz/2YHnsCl6ipvUb
	 4QYcsLUtBzSRFC5eByM/mFuaC69Uf4RAaJ0Gpm7ThJbgBmPvVvjtUsUojGy4jX4M39
	 XOSA/AzjRS+0RJ4+v+Rn1nro+62zTJGHC/BhBmBWWuAmNdvW8ywaM2IBo7uN0kv2FH
	 EiL8/vEZr0xBVQf1+bMkRgpT7GCFWWLPwxnhd7qdI3EK64fEAjRm0Bbq2gPemxN6LH
	 5M77/yBdlaceKT9y3R+GWhD8/H+smCWrc/jgUGcG+COXDuDY35GpNhiEDWCxhPS/VK
	 R5ljp2DQ2GI5w==
Date: Wed, 23 Dec 2026 00:06:29 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Brian Cardozo Unrein <cardozounreinbrian@gmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Peter Huewe <peterhuewe@gmx.de>, linux-acpi@vger.kernel.org,
	linux-integrity@vger.kernel.org, regressions@lists.linux.dev,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Subject: Re: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID
 PNP0C31 after platform_driver conversion
Message-ID: <ayr0ZezQFInyqjLb@kernel.org>
References: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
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
In-Reply-To: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>

On Sat, Dec 19, 2026 at 06:57:37PM -0300, Brian Cardozo Unrein wrote:
> Hi,
> 
> Commit 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
> caused a regression on systems whose firmware exposes Intel PTT (TPM 2.0
> CRB) with both _HID=MSFT0101 and _CID=PNP0C31: /dev/tpm0, /dev/tpmrm0,
> and /sys/class/tpm/tpm0 are no longer created on 7.x kernels (tested on
> Arch Linux linux 7.3.6-arch1-2 and linux-cachyos 7.3.x; working on
> 6.18.66-2-cachyos-lts).
> 
> #regzbot introduced: 48fe2cddc85c
> #regzbot title: tpm_crb: missing /dev/tpm0 when MSFT0101 also declares
> _CID PNP0C31
> #regzbot link: https://github.com/CachyOS/linux-cachyos/issues/1200
> 
> Cause (still present on mainline a7074f67f842):
> 
> 48fe2cddc85c assumed that whenever struct acpi_driver binds to an ACPI
> device object, the ACPI core already creates a corresponding platform
> device. That does not hold when _CID is PNP0C31:
> 
> - drivers/acpi/acpi_pnp.c:25 lists {"PNP0C31"} in acpi_pnp_device_ids[],
>   and acpi_pnp_attach() (lines 342-346) unconditionally returns true.
> - In drivers/acpi/scan.c:2457-2464, because acpi_scan_attach_handler()
>   returns > 0, acpi_default_enumeration() is never called and no
>   platform_device is created for MSFT0101:00.
> - tpm_crb_acpi (drivers/char/tpm/tpm_crb.c:919-929) is now a
>   platform_driver matching MSFT0101, so crb_acpi_probe() (line 786)
>   never runs.
> - tpm_tis (drivers/char/tpm/tpm_tis.c:138-162) rejects the device with
>   -ENODEV in check_acpi_tpm2() because the TPM2 ACPI table uses CRB
>   rather than ACPI_TPM2_MEMORY_MAPPED.
> - Booting with pnpacpi=off does not help: pnpacpi_disabled
>   (drivers/pnp/pnpacpi/core.c:295-317) only skips PNPACPI registration,
>   not acpi_pnp_init() (drivers/acpi/scan.c:2909), so acpi_pnp_handler
>   still claims the ACPI device node and prevents platform device creation.
> 
> Observed state on my machine (Gigabyte H110M-H, BIOS F28a 07/31/2024,
> Intel Core i5-7600, Intel PTT enabled, Device Select = TPM 2.0):
> 
>   Broken (7.3.7-2-cachyos; also reproduced on Arch linux 7.3.6-arch1-2):
>     kernel: ACPI: TPM2 0x00000000AA57F978 000034 (v03 ALASKA A M I
> 00000001 AMI  00000000)
>     (no tpm_crb / tpm_crb_acpi messages at all)
> 
>     /sys/bus/acpi/devices/MSFT0101:00:
>       status: 15
>       hid: MSFT0101
>       cid: PNP0C31
>       path: \_SB_.TPM_
>       modalias: acpi:MSFT0101:PNP0C31:
>       physical_node -> ../../../pnp0/00:00
> 
>     /sys/bus/pnp/devices/00:00:
>       id: PNP0c31
>       resources: state = active, mem 0xfed40000-0xfed4087f
> 
>     With pnpacpi=off:
>       /sys/bus/acpi/devices/MSFT0101:00/physical_node: No such file or directory
>       /dev/tpm*: No such file or directory
> 
>     bootctl status: TPM2 Support: firmware only, driver unavailable
> 
>   Working (6.18.66-2-cachyos-lts):
>     kernel: tpm_crb MSFT0101:00: [Firmware Bug]: ACPI region does not
> cover the entire command/response buffer. [mem 0xfed40000-0xfed4087f
> flags 0x200] vs fed40080 f80
>     /dev/tpm0, /dev/tpmrm0 present
>     /sys/class/tpm/tpm0/tpm_version_major: 2
>     /sys/class/tpm/tpm0/pcr-sha256 present (PCR 0-23)
>     bootctl status: TPM2 Support: yes
> 
> Other affected Intel 100-series AMI/PTT systems reported with the same
> pattern (MSFT0101 + _CID PNP0C31, TPM2 start_method 7 / CRB, control
> area 0xFED40040, no MSFT0101 platform device):
> - Acer Aspire GX-783 (H110, i7-7700, BIOS F22)
> - Gigabyte Z170X-Gaming 7 (i7-7700K, BIOS F22m)
> - Gigabyte Z170X-Gaming 3 (i7-7700K, BIOS F22j)
> - Gigabyte GA-Z170X-Gaming 3 (i5-6600K) and G1.Sniper B7 (B150, i7-6700):
>   https://github.com/ublue-os/bazzite/issues/6435
> 
> Full CachyOS report and logs:
>   https://github.com/CachyOS/linux-cachyos/issues/1200
> 
> Possible fix direction:
> Removing PNP0C31 from acpi_pnp_device_ids[] unconditionally would break
> legacy TIS/FIFO TPM devices bound via tpm_tis's pnp_driver. A minimal
> fix for stable/mainline could have acpi_pnp_attach() return 0 when
> id->id is "PNP0C31", acpi_device_hid(adev) is "MSFT0101", and the ACPI
> TPM2 table exists with start_method != ACPI_TPM2_MEMORY_MAPPED, so
> acpi_default_enumeration() creates the MSFT0101 platform device for
> tpm_crb_acpi while leaving legacy PNP0C31 and FIFO MSFT0101 devices
> untouched. Alternatively, reverting 48fe2cddc85c (and follow-up
> ddd3380 "tpm_crb: Check ACPI_COMPANION() against NULL during probe")
> would restore 6.18 behavior until a fuller conversion/fix lands.
> 
> I have not tested a vanilla mainline build or a patch yet, and I am
> happy to test a proposed patch on the Gigabyte H110M-H.
> 
> Best regards,
> Brian Cardozo Unrein

Please write something understandable in your own words.

I will otherwise have to rewrite that LLM dump into compreheable
summary myself (manually otherwise there is no understanding).
Not gonna do that.

Br, Jarkko
