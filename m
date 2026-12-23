Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797987044;
	b=csRbxGpxajhpQ9kahFknmHdvZCQ7NUYwKzQLgktUMxs2VTrx63q53kj4QhMJ9UK/Atdh
	 VK86xI9EiUM6qDSNNQimRwgN5QZSstERcjKt3sqVPlA1l7g3hGzHCwEcOhPVEz17gcKAk
	 g+CKiooFrxDwExSMLVuSTrLAuPNGWhP89n6IlLz7ZfEbe65Jem9oR1sA7nFabp8Pvs5pZ
	 iMaJ5LEvTdOvDBYebmxH+tUWqG7E1JrJzBlImib9pl+vIVgycCTlOoTKRXDWPFelYjV//
	 OjD8XVbvv4oUzIEhkZziqeRcwNSEmTV5ol5YiJmx1xeKHFfsxMLczwI6+Vqzti4Rdpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EgYbUiCyHi6SM+pkZvlVdPiDrsvMNY4Q8qKRA49cP/U=;
	b=XFyXoSc8O5FDZa+aRjHuimhGP6q8g5e6BmCJLz9vDuIDBWybFbcEZBvV727sP1nQnA6M
	 QHkpyNAW0IRw5dqwIDb9co+z9XhIPlGiKspzbmTAclxkh5K3KdSvgV6HuwEk10OxFGrOQ
	 e0F0G8zndwcNKQ8WpWtARF3VEHdUpOvSLqdI6MwUFkJgpMBYWpBYI6+CUYQIXi73Bta6T
	 yOsG9Gny8C4lErrP8GS4MYlo96XinfMSAz5Z7Zgjx0m0o0yr7mWCY4Lak5cfTerVvJtoA
	 YWEnWMKpEdYLVSql2Bsp3p5g0cRHcwWWR03hpoJlAqV3FA+V4yhmAGDfzs4r66T6ueA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wB6ZK9Iy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EAF606A334
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 00:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EAF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wB6ZK9Iy
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso206165266b.3
        for <linux-integrity@vger.kernel.org>; Tue, 22 Dec 2026 16:50:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797987043; cv=none;
        d=google.com; s=arc-20260327;
        b=mkeRuqIeQv3jDGOqY1f82bgcXARfShecj/hXybpHTR+GtROineaXdOE1BdSaltFVUQ
         Ab3dcFDSU055PBW0xt40CCW210zDkRYsbBvm6ESJch6GlTGerbdkEi5VERI9CFkaKUG5
         nOfEmgcAMLiOBl617P2w5/7scDghsoN1y3gv1gcecUMJm7nHJd6sQWEd90pqeTzUQjK8
         ciCd6SRGUziLciKUOaC/2dnR/TzSHYSCDr0UyyybKvBwpAR/zu5rtEnzqPHlkz1/6bOp
         yRUxV9yp7nmrA0PFg9SkYryjgPJAaFtZvtHoR5RYwyPN8tRpjzHQhkuxUmarrYh0Vwd2
         j+CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EgYbUiCyHi6SM+pkZvlVdPiDrsvMNY4Q8qKRA49cP/U=;
        fh=En/v9qDMKvJeLfInfTvGf+hnKL4uiJTNDE8jzqqNo24=;
        b=hWY13uTucoodKS9U3t1Gn0jMDIipCLdqgQlD93aVF1EpF2EKgILOYqCzmXk1x2px/i
         p3BfbVC/heLvLubcaQ+OWddsD3FvnvxBsJboxl4z/7IoKD1j+09B91JWLoixgMpV75er
         IRQzm1OqjVrpwe6QSF3ogiFomd0mB7Mf2pFgZXkzao3MYEZIK6Vr2EkREoDrtv+j6F2Q
         axbtvABHxeo5DKsr5TYDmr04qnR20NQa0KvpwpSkaBc1ThqY1Pf5z1GEWgVkAtRgeGh6
         fgawEJAlbGghgWgtJruXEtyUCbeXWHqvXq6KJHuKmlVhfXeWJwitZZC7nV+9XbDYRK+Z
         FPzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987043; x=1798591843; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EgYbUiCyHi6SM+pkZvlVdPiDrsvMNY4Q8qKRA49cP/U=;
        b=wB6ZK9Iy7cGgbM0c4/13P9PRMua25bRdvhOGebZI+pdoK1VPCKxxhKUqdE9jCA1Nh/
         kuGgJkHzjKCSqOV1hVIhcESZh0X1F7dNgm2wtRe/WVNXVXmVfHr03XHe1an4jGm8AF/q
         YoCiWvrD9Bu6JI9S8SICf3DcC/wW0oiUGiCu/Sc74rXIkNST/pSUNzPWRa3tHWskghPC
         3iESV/4Cb32bPFcgdDe6ICpl7KsOb+OBZEGcmPDrR5jo/xeqtxZVfCrdTrf/P5/1pTaP
         rnyXmsbWilXiSPTkNbBDAkyP2WF2QMhUoRK7AmF0HnLVD7RkK8SaoR1E4ytxLcjN2HQC
         080w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987043; x=1798591843;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgYbUiCyHi6SM+pkZvlVdPiDrsvMNY4Q8qKRA49cP/U=;
        b=yg42CxWn61LpW8svVvrENnQH8MDZdFcMnpAlWGVfxaW40Zn0/jF0tAUR4wcp+76Lb5
         QUw8VIv5RnEGw6Fuqx+C/0DARW3ZaeipgACV0snOTkbfh3gAfCR9VfV1lE9j0BKC5moZ
         0RpyMoMux94u/BfGAOqCUXc21OPc8i0fKQQLfc6XZxYdKVS59DZNlHEcUTb8lgvAQlLH
         IRrYvFjcb81ua43EDJfR+1UiZm9FpsjkkbzJgiIsbJoQMgHzzRpzh9Zhz1xVVBg+gPRQ
         Dtm1T9JRLU8TXqUlvsf1qyiVwgMRt8updONVk3qbMCjbDHt5GNZgCMGhxc7GPuxJ1AYQ
         bljg==
X-Forwarded-Encrypted: i=1; AL+hErFW+vV56yGZB/tlEx0mC1BqrrS2e/S4aSwHAfsVOa99lr52xwdj2wDhIX1OY2UjyqSyDpnheqFZQXa1W/hnOKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uExQNDvCZ7vLoTs8xKrTa7GtQ4f4Ba90lPUOhLHWW6afF8bDOkG
	BKSWg6Hnxu5QHVPQ/cDA2Ohg3gKT4nYDghyUHtAy5y/99iqsv+fnKfFAr+eCCB3bPgnAARFhKtQ
	TUtYkeQlxS+IRVDe3MJ220yQVr5ZfPKg=
X-Gm-Gg: AZFdTZdNM8DHH1xh4GPB/dIq9xvINRwso7aC+JdcLG8LCECav/6fn0BbSzRjmNau7cY
	/rXQreYLbAqp+WR4Pu5LjIYo6CT2HuqAT2Ig/27G0gDolPcdhuCjHl1pkr+eNBGpl52RDrA3heS
	yLBA2H4uyQMrQppLvebkAgm4OH0nCJQAbVpxq6k1JpVEn3ms7Lkb/m5Y2gGMtpeLEIlHH6K6mEl
	+vC8Gw7L7E2+EJSaDjygM5dH4D0rcMGqYN2mVOfiOey0gjbZv/2c3MzykYP8RroRqTqtGTaIKtI
	dv1Ctlj/I7vNhfhCIIwii1PqpvMb2BQllFu9et97zGYL/9ftgPDop41SFkHvIOiEkYKObs3ok12
	UL20MaxP6hf4aLhlIy7LALG+gjClmUmjLseqyryf1LVNIR4kiYem/w7toaj0=
X-Received: by 2002:a17:906:7305:b0:c50:6505:624 with SMTP id
 a640c23a62f3a-c59ea93c0cfmr284734566b.43.1797987042490; Tue, 22 Dec 2026
 16:50:42 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
 <ayr0ZezQFInyqjLb@kernel.org>
In-Reply-To: <ayr0ZezQFInyqjLb@kernel.org>
From: Brian Cardozo Unrein <cardozounreinbrian@gmail.com>
Date: Tue, 22 Dec 2026 21:49:36 -0300
X-Gm-Features: Aa3M54p5f0ricUJid3Ak5-rhbc5VN51Mb6waxH92J_SMUN4TyNE_y1lWAlU0gjo
Message-ID: <CA+WDs22wgKgT3D2XN6JF54RY43R_qKh0WAQThGrddjAA-LPDgQ@mail.gmail.com>
Subject: Re: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID
 PNP0C31 after platform_driver conversion
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, linux-acpi@vger.kernel.org, 
	linux-integrity@vger.kernel.org, regressions@lists.linux.dev, 
	Thorsten Leemhuis <linux@leemhuis.info>, Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry about the previous email, English is not my first language so I
used an LLM to write it. Here is a short summary translated from
Spanish:

On 6.18.66-2-cachyos-lts my TPM 2.0 (Intel PTT) works and creates
/dev/tpm0. On 7.3.x (and Arch 7.3.6-arch1-2) /dev/tpm0 is missing and
there is nothing from tpm_crb in dmesg, so I can't use the
linux-cachyos-eac kernel (eac-setup fails with no TPM 2.0 found).

My hardware is a Gigabyte H110M-H (BIOS F28a, i5-7600) with Intel PTT
enabled. In sysfs, MSFT0101:00 has hid MSFT0101 and cid PNP0C31, and
points to pnp0/00:00 with no driver. Booting with pnpacpi=3Doff still
doesn't create /dev/tpm0.

Other users on Intel 100-series boards (H110/Z170) reported the same
thing in my CachyOS issue:
https://github.com/CachyOS/linux-cachyos/issues/1200

Thanks,
Brian

El mar, 22 dic 2026 a las 19:06, Jarkko Sakkinen (<jarkko@kernel.org>) escr=
ibi=C3=B3:
>
> On Sat, Dec 19, 2026 at 06:57:37PM -0300, Brian Cardozo Unrein wrote:
> > Hi,
> >
> > Commit 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
> > caused a regression on systems whose firmware exposes Intel PTT (TPM 2.=
0
> > CRB) with both _HID=3DMSFT0101 and _CID=3DPNP0C31: /dev/tpm0, /dev/tpmr=
m0,
> > and /sys/class/tpm/tpm0 are no longer created on 7.x kernels (tested on
> > Arch Linux linux 7.3.6-arch1-2 and linux-cachyos 7.3.x; working on
> > 6.18.66-2-cachyos-lts).
> >
> > #regzbot introduced: 48fe2cddc85c
> > #regzbot title: tpm_crb: missing /dev/tpm0 when MSFT0101 also declares
> > _CID PNP0C31
> > #regzbot link: https://github.com/CachyOS/linux-cachyos/issues/1200
> >
> > Cause (still present on mainline a7074f67f842):
> >
> > 48fe2cddc85c assumed that whenever struct acpi_driver binds to an ACPI
> > device object, the ACPI core already creates a corresponding platform
> > device. That does not hold when _CID is PNP0C31:
> >
> > - drivers/acpi/acpi_pnp.c:25 lists {"PNP0C31"} in acpi_pnp_device_ids[]=
,
> >   and acpi_pnp_attach() (lines 342-346) unconditionally returns true.
> > - In drivers/acpi/scan.c:2457-2464, because acpi_scan_attach_handler()
> >   returns > 0, acpi_default_enumeration() is never called and no
> >   platform_device is created for MSFT0101:00.
> > - tpm_crb_acpi (drivers/char/tpm/tpm_crb.c:919-929) is now a
> >   platform_driver matching MSFT0101, so crb_acpi_probe() (line 786)
> >   never runs.
> > - tpm_tis (drivers/char/tpm/tpm_tis.c:138-162) rejects the device with
> >   -ENODEV in check_acpi_tpm2() because the TPM2 ACPI table uses CRB
> >   rather than ACPI_TPM2_MEMORY_MAPPED.
> > - Booting with pnpacpi=3Doff does not help: pnpacpi_disabled
> >   (drivers/pnp/pnpacpi/core.c:295-317) only skips PNPACPI registration,
> >   not acpi_pnp_init() (drivers/acpi/scan.c:2909), so acpi_pnp_handler
> >   still claims the ACPI device node and prevents platform device creati=
on.
> >
> > Observed state on my machine (Gigabyte H110M-H, BIOS F28a 07/31/2024,
> > Intel Core i5-7600, Intel PTT enabled, Device Select =3D TPM 2.0):
> >
> >   Broken (7.3.7-2-cachyos; also reproduced on Arch linux 7.3.6-arch1-2)=
:
> >     kernel: ACPI: TPM2 0x00000000AA57F978 000034 (v03 ALASKA A M I
> > 00000001 AMI  00000000)
> >     (no tpm_crb / tpm_crb_acpi messages at all)
> >
> >     /sys/bus/acpi/devices/MSFT0101:00:
> >       status: 15
> >       hid: MSFT0101
> >       cid: PNP0C31
> >       path: \_SB_.TPM_
> >       modalias: acpi:MSFT0101:PNP0C31:
> >       physical_node -> ../../../pnp0/00:00
> >
> >     /sys/bus/pnp/devices/00:00:
> >       id: PNP0c31
> >       resources: state =3D active, mem 0xfed40000-0xfed4087f
> >
> >     With pnpacpi=3Doff:
> >       /sys/bus/acpi/devices/MSFT0101:00/physical_node: No such file or =
directory
> >       /dev/tpm*: No such file or directory
> >
> >     bootctl status: TPM2 Support: firmware only, driver unavailable
> >
> >   Working (6.18.66-2-cachyos-lts):
> >     kernel: tpm_crb MSFT0101:00: [Firmware Bug]: ACPI region does not
> > cover the entire command/response buffer. [mem 0xfed40000-0xfed4087f
> > flags 0x200] vs fed40080 f80
> >     /dev/tpm0, /dev/tpmrm0 present
> >     /sys/class/tpm/tpm0/tpm_version_major: 2
> >     /sys/class/tpm/tpm0/pcr-sha256 present (PCR 0-23)
> >     bootctl status: TPM2 Support: yes
> >
> > Other affected Intel 100-series AMI/PTT systems reported with the same
> > pattern (MSFT0101 + _CID PNP0C31, TPM2 start_method 7 / CRB, control
> > area 0xFED40040, no MSFT0101 platform device):
> > - Acer Aspire GX-783 (H110, i7-7700, BIOS F22)
> > - Gigabyte Z170X-Gaming 7 (i7-7700K, BIOS F22m)
> > - Gigabyte Z170X-Gaming 3 (i7-7700K, BIOS F22j)
> > - Gigabyte GA-Z170X-Gaming 3 (i5-6600K) and G1.Sniper B7 (B150, i7-6700=
):
> >   https://github.com/ublue-os/bazzite/issues/6435
> >
> > Full CachyOS report and logs:
> >   https://github.com/CachyOS/linux-cachyos/issues/1200
> >
> > Possible fix direction:
> > Removing PNP0C31 from acpi_pnp_device_ids[] unconditionally would break
> > legacy TIS/FIFO TPM devices bound via tpm_tis's pnp_driver. A minimal
> > fix for stable/mainline could have acpi_pnp_attach() return 0 when
> > id->id is "PNP0C31", acpi_device_hid(adev) is "MSFT0101", and the ACPI
> > TPM2 table exists with start_method !=3D ACPI_TPM2_MEMORY_MAPPED, so
> > acpi_default_enumeration() creates the MSFT0101 platform device for
> > tpm_crb_acpi while leaving legacy PNP0C31 and FIFO MSFT0101 devices
> > untouched. Alternatively, reverting 48fe2cddc85c (and follow-up
> > ddd3380 "tpm_crb: Check ACPI_COMPANION() against NULL during probe")
> > would restore 6.18 behavior until a fuller conversion/fix lands.
> >
> > I have not tested a vanilla mainline build or a patch yet, and I am
> > happy to test a proposed patch on the Gigabyte H110M-H.
> >
> > Best regards,
> > Brian Cardozo Unrein
>
> Please write something understandable in your own words.
>
> I will otherwise have to rewrite that LLM dump into compreheable
> summary myself (manually otherwise there is no understanding).
> Not gonna do that.
>
> Br, Jarkko
