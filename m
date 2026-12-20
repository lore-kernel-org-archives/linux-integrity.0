Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732080;
	b=luxuxg/xV1hlQRauo6KV/3QunFRiYQs6nZCOkMypWFpdnZJfBU9i6wYNY0L1k/7MJmJg
	 QYPmnTB9DgJmz1i7fO1o9HV9zuCWXjU5o9XFBNTlSkTVocwyv/iC/RZaAhTAI4WKdpcHq
	 wgDQgxaPWNbrWk3rW86xxvjwXYPlvzMrmBSi2tRRBTDp3oRClCaMq36O7CeRH9ZG8bATJ
	 EY/TcCmplFI0lxt7p1wKgOLI35mvYBj5r27iXbb7QcG6OgENDuBeAhyEy6PHXSNqde9BD
	 1qTD6+t54vT0eJE68GYCmkxO7i1V74LFSox08UShTGaD5xt502YgmFgnPJhj5Z4blLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732080;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VvS/DtIFepVV7Ob7fF+mrVD1GGEsLCxdCvLPC8aj8Wc=;
	b=FL7a/5lebv+5lBWV7Wy6XPr/8uoiZo2iEKc/WsfvXLPBy9eLKMExR6wi9a2RXuqEjqFm
	 dO7V0rAsumgoRfiVWU1Qelg0WeuCR22AhXVlOsWOXeO771Q8lfwY+OxlcfkWo6SeTMH4J
	 4ktg4czuvw88Py9XifaFtz4K2eR5HuW+Wg1XlnaXRDeQ1ubSUl1Uq90K7zGVaLSXbP4my
	 Ve6T0MdAemkmUTKVIKNF539YV5TDHelsc7XIQIfbGWv9jGrwREGDKk4DizUeOTh0V32eA
	 HjmniJZdN3r4Sg157q3xlxFmR2fxtv4Rnc5ALBffuWp1vKa3OckzzKA1zv1oZmCDOGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1yV9TB3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 973FB606A32F;
	Sun, 20 Dec 2026 02:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1yV9TB3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E43E41F000D9;
	Sun, 20 Dec 2026 02:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797732080;
	bh=VvS/DtIFepVV7Ob7fF+mrVD1GGEsLCxdCvLPC8aj8Wc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a1yV9TB3vMOGrCQCE7DcuufaISmeeBGPgb2WA6zTtNmYjXzGuykjVQ/uVxqwWQuRD
	 bPpEYVY1fyDuv34PA0xeT6EJXOsua5mEUgCYW+7Stj3WKcmPEbiiclz4hWt/bOU/f4
	 DMXnEwHQrAZMf2gUhBNF/RyjMT+uxaPN1lLn4k0Uzlf4pDU5ND1TPhQn1dXCdD53E0
	 /wiMepMQtsaFIaf7lAAulisQFbxStgv79rD/b2HI+8kp1LaMBLyozO81+ckaNbs5F3
	 0QmYlyyHhlM4uGxm9lPfD/dUU8fYfjktVl5vVtn10CM3HsZcqS7p7WioFviTcsEdVf
	 pIoazDs8VYPew==
Date: Sun, 20 Dec 2026 04:01:16 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Brian Cardozo Unrein <cardozounreinbrian@gmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Peter Huewe <peterhuewe@gmx.de>, linux-acpi@vger.kernel.org,
	linux-integrity@vger.kernel.org, regressions@lists.linux.dev,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Subject: Re: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID
 PNP0C31 after platform_driver conversion
Message-ID: <ayc27Ab8_UwYxqro@kernel.org>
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

Saved to my post-holiday folder.

Br, Jarkko
