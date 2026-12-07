Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685787;
	b=gbawVCOzA4s7+mhpv25S1OgeONbZt3OV5c4P3M4X0ryFRfcGypWNqEwwBVqRhGe6BjcT
	 4fxbpK+GNlgIaA3uJ7SWnbTK5hhz8xfmLDzbjs/FuR256cpCyueYt8cncC6g1xZBT45YU
	 WhMZlwBuCi3iy60pDeHIlgAcF3B/XHrglmS2KeULCU4b1juG09LjqvNFtsNZSYzoUOZbc
	 c1i/5L78xqoDFaFKbJJuvshqPgIWG1dGxlYLrbVDpyRPx78EMJIHJzpDB17QUAvL47/fJ
	 kJdi+inFCDYEGq4NAeHOh8uQyVd+tEGu1B/EGBmTaTnQBAZ50h1lKO2qNaOySeJNgvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qeP96K6rBFQ+BIszCRtWmJgc1yIrNLZsyLuQBnpq93I=;
	b=qmHAUBWz79gkWKPArJwRszkNbWbEdMKjWT102CsiTonF/X1jtvSokbdKylbPL2lbBX4z
	 MRmLE3DVrGbwxcwZYlgAg25myX5+d9uOKtbQNY1qGBCqdtH83Zoq4LB8BWabV7XdRP42B
	 I9Jsio2RBlw+sMLVEgv0o1xvCHGklZPa5RGZ1KLhu3y69BHgbwkfGbvJSvrP+SB7PD+vv
	 VO3VAN49fqH7oXZyjHXOtUPntZHdzjf8rgTFicGVcmhcXZaNjwUxCr2A2XHvY6M/E2uF6
	 dm9XDdhe5Dl+FMceIzR6D1vghFP6gK+WqyXGU+j8+L6ap7k2Fg6MsNYekgD21cZ+P8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFs+inHP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9208D606A32D
	for <linux-integrity@vger.kernel.org>; Mon,  7 Dec 2026 23:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9208D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFs+inHP
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490b7266f7bso427050f8f.0
        for <linux-integrity@vger.kernel.org>; Mon, 07 Dec 2026 15:23:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685785; cv=none;
        d=google.com; s=arc-20260327;
        b=ZCfUpoIPSs2i/XY5+5SoNfV+euIw/lCMMsH3s5IbBxxG3jaA+Vz7rZS4eeIH2+3rud
         CS4Un2Wno5cFhTDHu0S6/69VD7vIjKPAAt/cF9mFp/6/RJ9ZQk9KYmtUCAFQUQWEJVfc
         GqS4gCP7kwk6oT3CTm1fU+sayCx7VzVLDC7UhgvtMZBc1HDGcuByySHWmuS69MDM4Cvs
         jUwlreRzyA8w/l+MCq7DCyszQs0Ay2lZz1UUI1DrLgYfdLLvakZtqakCXHi05zaXyj/Q
         AoNKgc6HM+tW/1a4Abha3PWCFyCINFRLMXSU0DfcJAgxFBlhTFghE8tWINhBjxQR1+eE
         0yHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qeP96K6rBFQ+BIszCRtWmJgc1yIrNLZsyLuQBnpq93I=;
        fh=WzUpHPghRgK1zGVhsu3XuyXTtSisNPFbcJeerJqlSxo=;
        b=eio9cZAwfR8PC9KETlxTwu8hK28f91EiBrlJbX40Lc753qMI+vSCb8WwbQZcc+tkvm
         b5bJi10b5/hbWN/Hh6SUkyN2RSjEFCcFCrY1oDMsMQc4o7ZIBEtFpi+08hF+BZSZE3gD
         z6/SeGVkFJviLVSlkb8IWf224EtHHAnXBxWYl3/XBbn/bEcFWq3uaZHKkqJsRrG6ylSj
         AaBFss2MrwI6WFgI3IhxPMXZQfsnlazhMP0zEI5lrWFqDC5Loq+dSkuFaXXGzmv7B1uI
         wXY2Ev9U0GZD5Cg6ZW9AOWr5ooBSCxIM++xVePWvjhQO4CT/RbYBn7gf+6FFwyMH1gg9
         Hlgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685785; x=1797290585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qeP96K6rBFQ+BIszCRtWmJgc1yIrNLZsyLuQBnpq93I=;
        b=MFs+inHPurYrFUvZTS5qhsRH6PLYb/JmO2U2v17GdaP0Gn1RkG1AQh6hG9K/nyorYV
         j/FIneoUZEw3WEQRIswXVNuZBwcCS5XTxh/TvIxogw1qT+Q63kORU9H3fZSaEriYaac6
         IkjRxU3mWo2iihX7GcbFIZLK1d2ytGpfk10S4HN4JNeuGWJpH8G3XNUXxObMiO+6kXK3
         UIqrvOg/se3VgcYx2j+xrqXNlKMk/LI5FXriFoMbEluW/6f+y1HN2dCj5RltTHRvB1xN
         zhz+KjKvyoLl67pKh+eRPrRbZb2YgTZV3T5FQfFoDFpTg29znmYF2Y+iR2YbEMopbxGU
         g5LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685785; x=1797290585;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeP96K6rBFQ+BIszCRtWmJgc1yIrNLZsyLuQBnpq93I=;
        b=vworK3s8t9HPUCdzDJAwjD914C7hQkUnoHmTbrS10ELittr9Rjwe7CDvFBhFkqi4wE
         9Xv3S95535Q2JR9UynoL0EJV0GVCM2suizoLdwbbuZrryaVh0Z3n+UcZ625yhbxg4asa
         P/l+hgUWQ1m3sWQ8EAsdgaH1H9M8ljg8oAGiRC0+x47J7dROqn1jq2P5isxL+BGcTVT9
         LexdTvkUJDVeJfcAYfLMtjFUVRPZctQqTUteYdU+OnaqY9MJ94wV1u/33ar5E5DmNkEk
         n9QBMCnjSymsykpTZKVXywtTBPsLErGKV5q6n4fZwrLlYVfodsSkK029Bd0FwZn+LeY0
         +S1A==
X-Forwarded-Encrypted: i=1; AL+hErFhbnfJEiow0diEdsKiAZNZrrRg2Ap96wYxYyXe2CJ01BgivO5nyayaVUCxFSf3S5Iptc6XFVklvFYYl3dxYBM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtnMbo8Q1wy3G9x12lCLPU8AOp7sWv71NLXc8w1H9WQgVUhzGj
	Ch3TkRRbS0X+UkW70HkIXXBSkeOUjhStmTSYrfoinXJuC8xvHAImgTXEFNurnz6gHpGDgn+yiSx
	uR1PpYGUo+PT8eLMryYpqpZOK+12mmi0=
X-Gm-Gg: AZFdTZd0ClEshz1eGYzicaSV+lMDK91C6+wLOfHozfluXyT6dLnqY+daY9rIg82NNIh
	f0b3xsmvJH/+6t8r/dqF1ARQhSsqDjs3QbtJ1ypTcurrbIYVymu+j5fkkupHhx7i0/errv7OyJa
	Bjr/t8+GniSfykBJgL10uNnWlhE7nz8IK6/9v6QiBP08sLDpv1dIrFI4Gl4tNRbbGfnjIVoiDrO
	g4KxE3iC9Kt8OcxA0ZHshA6AkOa33EtRxfmi1R7dplccCyBj25bMMdccyQR8k/GugFUImV6HAfl
	oKUWlKvXRXcBNeH/Ua1JOqayPV1A5/E20Ej4sIc52pyZ2ivJq3sHVI4xzSbr3nU+EjdRMyYPNv3
	sU9uTYS7zAlK3XpLj4YMTL7z1nLXNiyQGl/8D
X-Received: by 2002:a5d:5f89:0:b0:48e:5d5e:c27b with SMTP id
 ffacd0b85a97d-4d43007bb4emr18347796f8f.6.1796685784728; Mon, 07 Dec 2026
 15:23:04 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAPuGFs2V=0hS8RugLFDxtBV4+cneaki3ph9GObwhr1RjhDyWJA@mail.gmail.com>
 <2ee33c62-5767-4a21-9c83-fd64a671ce00@amd.com> <axcvg2JTSQShx2pZ@kernel.org>
 <1fb78539-2710-41fd-9252-a301f764b488@amd.com> <axczYAmJr6l-l50U@kernel.org>
In-Reply-To: <axczYAmJr6l-l50U@kernel.org>
From: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
Date: Mon, 7 Dec 2026 23:22:52 +0000
X-Gm-Features: Aa3M54oDzo4DumUtW5PHWrQ-FIVltTnIrXGumaZsVhTFrcPfmPImffzoKS50_bk
Message-ID: <CAPuGFs06O_3-6QFBh1saD__1zHLPvaK5KFoaoViR9aRo8gKJoA@mail.gmail.com>
Subject: Re: [BUG] tpm_crb: 500 ms delay per TPM2 command on HP OMEN 15-en1xxx
 (board 88D1, BIOS F.30) due to broken ACPI STRT _DSM
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Mario Limonciello <mario.limonciello@amd.com>, linux-integrity@vger.kernel.org, 
	Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mario,

Thanks for the quick reply and debugging patch! Sorry for the slight
delay in getting back to you =E2=80=94 I got a bit carried away bragging to=
 my
friends about contributing to upstream Linux :)

> Can you please open up a kernel bugzilla and attach full acpidump.

Done =E2=80=94 I opened Bugzilla #222400 and attached the full unmodified
acpidump (TPM enabled, without any local ACPI SSDT override):

  https://bugzilla.kernel.org/show_bug.cgi?id=3D222400

For completeness, the TPM2 table reports start_method =3D 2
(ACPI_TPM2_START_METHOD) and AMD fTPM firmware version 3.93.2.5
(TPM2_PT_FIRMWARE_VERSION_1=3D0x3005D, TPM2_PT_FIRMWARE_VERSION_2=3D0x20005=
).

> Also; please have a try with this debugging patch.  I'm not sure we
> really want to do this, but it would be good to confirm your purported
> root cause.

I applied your patch on top of vanilla Linux 7.3.8 and booted it with
NO ACPI SSDT override loaded (`7.3.8-tpmtest`). It cleanly confirms the
root cause and eliminates the 500 ms/command delay completely, with zero
errors or warnings from `tpm_crb_acpi`:

  - tpm_crb_acpi probe:       2018 ms -> ~10 ms (completed at 0.865s)
  - IMA boot aggregate (11x): 5566 ms -> 12.4 ms (0.9038s -> 0.9162s)
  - 24x SHA-256 PCR reads (/sys/class/tpm/tpm0/pcr-sha256/*):
      Before patch:          ~12168 ms (~507 ms/cmd)
      With ACPI SSDT hack:     45.8 ms (1.91 ms/cmd avg)
      With your patch:         30.9 ms (1.29 ms/cmd avg, min 0.95 ms,
max 7.93 ms)

Userspace boot (`graphical.target`) finished in 2.68 s.

Tested-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>

Best regards,
Nasrollah

On Mon, Dec 7, 2026 at 10:29=E2=80=AFPM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Mon, Dec 07, 2026 at 04:16:08PM -0600, Mario Limonciello wrote:
> >
> >
> > On 12/7/26 16:13, Jarkko Sakkinen wrote:
> > > On Mon, Dec 07, 2026 at 03:52:06PM -0600, Mario Limonciello wrote:
> > > >
> > > >
> > > > On 12/7/26 15:32, Nasrollah Hilmi wrote:
> > > > > Hello,
> > > > >
> > > > > I am reporting a firmware/driver interaction bug affecting the AM=
D fTPM
> > > > > on the HP OMEN Laptop 15-en1xxx (motherboard 88D1, AMI BIOS F.30)=
 across
> > > > > Linux distributions, where every single TPM 2.0 command incurs an
> > > > > unconditional ~506-508 ms delay on Linux (adding ~56 seconds to b=
oot and
> > > > > ~9 seconds to shutdown), while working normally on Windows.
> > > > >
> > > > > Hardware / System Info
> > > > > ----------------------
> > > > > - System Vendor:  HP
> > > > > - Product Name:   OMEN Laptop 15-en1xxx
> > > > > - Product Family: 103C_5335KV HP OMEN
> > > > > - Product SKU:    3B7M9EA#ABE
> > > > > - Board Vendor:   HP
> > > > > - Board Name:     88D1 (version 75.75)
> > > > > - BIOS Vendor:    AMI
> > > > > - BIOS Version:   F.30 (10/21/2025)
> > > > > - CPU:            AMD Ryzen 7 5800H with Radeon Graphics (family =
0x19,
> > > > > model 0x50, stepping 0x0)
> > > > > - Kernel tested:  7.3.6-11-omarchy (also reproduced across multip=
le
> > > > > other Linux distros/kernels)
> > > > > - ACPI TPM2:      ACPI: TPM2 0x00000000B69D5000 00004C (v04 HPQOE=
M
> > > > > 88D1 00000001 HP 00000000)
> > > > > - ACPI Device:    \_SB_.TPM_ (_HID: MSFT0101, _UID: 1, driver: tp=
m_crb_acpi)
> > > > >
> > > > > Symptoms
> > > > > --------
> > > > > With fTPM enabled in BIOS, tpm_crb_acpi probes with no errors or =
warnings
> > > > > (only the expected AMD hwrng quirk: `tpm_crb_acpi MSFT0101:00:
> > > > > Disabling hwrng`).
> > > > > However, every single TPM2 command (GetCapability, SelfTest, PCR_=
Read,
> > > > > PCR_Extend, NV_ReadPublic, FlushContext, etc.) takes ~506-508 ms:
> > > > >
> > > > >     - tpm_crb_acpi probe (4 cmds):             2.018 s  (~504 ms/=
cmd)
> > > > >     - IMA boot aggregate (11 cmds):            5.566 s  (~506 ms/=
cmd)
> > > > >     - systemd-pcrmachine + tpm2-setup-early:  20.213 s
> > > > >     - systemd-pcrproduct + tpm2-setup:        14.728 s
> > > > >     - systemd-pcrphase-sysinit (9 cmds):       4.565 s  (~507 ms/=
cmd)
> > > > >     - systemd-pcrphase (9 cmds):               4.564 s  (~507 ms/=
cmd)
> > > > >     - systemd-pcrlogin@1000 (8 cmds):          4.064 s  (~508 ms/=
cmd)
> > > > >     - Shutdown systemd-pcrphase (18 cmds):     9.127 s  (~507 ms/=
cmd)
> > > > >
> > > > > Total boot time exceeds 70 seconds (vs. ~3.6 s userspace boot wit=
hout
> > > > > the delay).
> > > > >
> > > > > Root Cause (Decompiled DSDT)
> > > > > ----------------------------
> > > > > Disassembling the HP DSDT (`HPQOEM 88D1`, rev 2) with `iasl -d` r=
eveals
> > > > > a firmware bug in `\_SB_.TPM_.STRT`, which is invoked by `\_SB_.T=
PM_._DSM`
> > > > > for TCG TPM 2.0 ACPI Start Method UUID `6bbf6cab-5463-4714-b7cd-f=
0203c0368d4`
> > > > > (`crb_acpi_start_guid`):
> > > > >
> > > > > 1. At root scope (line 143):
> > > > >          Name (FIRT, One)
> > > > >
> > > > > 2. Inside `\_SB_.TPM_.STRT` (lines 5935-5994):
> > > > >          Method (STRT, 3, Serialized)
> > > > >          {
> > > > >              If ((FIRT =3D=3D One))
> > > > >              {
> > > > >                  Sleep (0xFA)
> > > > >                  Sleep (0xFA)
> > > > >              }
> > > > >
> > > > >              OperationRegion (TPMR, SystemMemory, FTPM, 0x1000)
> > > > >              Field (TPMR, AnyAcc, NoLock, Preserve)
> > > > >              {
> > > > >                  Offset (0x04),
> > > > >                  FERR,   32,
> > > > >                  Offset (0x0C),
> > > > >                  BEGN,   32
> > > > >              }
> > > > >
> > > > >              Name (TIMR, Zero)
> > > > >              If ((ToInteger (Arg0) !=3D Zero)){}
> > > > >              Switch (ToInteger (Arg1))
> > > > >              {
> > > > >                  Case (Zero)
> > > > >                  {
> > > > >                      Return (Buffer (One) { 0x03 })
> > > > >                  }
> > > > >                  Case (One)
> > > > >                  {
> > > > >                      TIMR =3D Zero
> > > > >                      If ((AMDT =3D=3D One))
> > > > >                      {
> > > > >                          While (((BEGN =3D=3D One) && (TIMR < 0x0=
200)))
> > > > >                          {
> > > > >                              If ((BEGN =3D=3D One))
> > > > >                              {
> > > > >                                  Sleep (One)
> > > > >                                  TIMR++
> > > > >                              }
> > > > >                          }
> > > > >                      }
> > > > >                      ...
> > > > >                      Return (Zero)
> > > > >                  }
> > > > >              }
> > > > >              Return (One)
> > > > >          }
> > > > >
> > > > > 3. Inside `SWAK` and `OWAK` (both called during `_WAK` on S3/S4 r=
esume):
> > > > >          Method (SWAK, 1, NotSerialized) { FIRT =3D Zero; ... }
> > > > >          Method (OWAK, 1, Serialized)    { FIRT =3D One;  ... }
> > > > >
> > > > > Two firmware bugs combine here:
> > > > > - `STRT` sleeps `2 * 250 ms =3D 500 ms` whenever `FIRT =3D=3D One=
`, and NEVER
> > > > >     resets `FIRT =3D Zero`.
> > > > > - Even after S3/S4 suspend/resume, `_WAK` runs `SWAK` (`FIRT =3D =
Zero`)
> > > > >     followed by `WAK_ -> OWAK` (`FIRT =3D One`), leaving `FIRT` p=
ermanently
> > > > >     stuck at `One`.
> > > > >
> > > > > Because `crb_send()` in `drivers/char/tpm/tpm_crb.c` calls
> > > > > `crb_do_acpi_start()` on every TPM command when `priv->sm` is
> > > > > `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD` (8) or
> > > > > `ACPI_TPM2_START_METHOD` (2),
> > > > > every TPM2 command hits the unconditional 500 ms sleep (~506-508 =
ms with
> > > > > timer slack).
> > > > >
> > > > > Note that in the `AMDT =3D=3D One` path of `STRT`, the ACPI Start=
 method
> > > > > does not even trigger command execution: `crb_send()` has already
> > > > > written `CRB_START_INVOKE` (1) to `ctrl_start` (`BEGN`), and `STR=
T` only
> > > > > polls `BEGN` waiting for completion=E2=80=94which `tpm_transmit()=
` already does
> > > > > via `crb_status()`.
> > > > >
> > > > > Verification
> > > > > ------------
> > > > > Loading an initrd ACPI SSDT override that clears `\FIRT =3D Zero`=
 at early
> > > > > boot (and in `\_SB_.TPM_._PS0` on resume) completely eliminates t=
he
> > > > > delay:
> > > > >
> > > > >     Metric                                    Before     After
> > > > >     ----------------------------------------  ---------  --------
> > > > >     tpm_crb_acpi probe                        2018 ms     ~10 ms
> > > > >     IMA boot aggregate (11 cmds)              5566 ms      17 ms
> > > > >     systemd-pcrmachine + tpm2-setup-early    20213 ms      83 ms
> > > > >     systemd-pcrproduct + tpm2-setup          14728 ms      59 ms
> > > > >     systemd-pcrphase-sysinit                  4565 ms      34 ms
> > > > >     systemd-pcrlogin@1000                     4064 ms      52 ms
> > > > >     24x /sys/class/tpm/tpm0/pcr-sha256/*    ~12168 ms     45.8 ms=
 (1.91
> > > > > ms/cmd avg)
> > > > >
> > > > > Userspace boot time dropped from >50 s to 3.61 s with TPM 2.0 act=
ive.
> > > > >
> > > > > Suggested Kernel Fix
> > > > > --------------------
> > > > > An initrd ACPI SSDT works as a local workaround, but is blocked w=
hen
> > > > > UEFI Secure Boot kernel lockdown (`CONFIG_LOCK_DOWN_IN_EFI_SECURE=
_BOOT`)
> > > > > is enabled.
> > > > >
> > > > > In `drivers/char/tpm/tpm_crb.c`, a DMI quirk (matching `DMI_SYS_V=
ENDOR`
> > > > > "HP" and `DMI_BOARD_NAME` "88D1", or more generally checking whet=
her
> > > > > skipping `crb_do_acpi_start()` is appropriate on affected AMD fTP=
M
> > > > > platforms reporting `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD`)=
 that
> > > > > skips calling `crb_do_acpi_start()` in `crb_send()` =E2=80=94 whi=
le preserving
> > > > > `tpm_crb_has_idle()` behavior so `crb_cmd_ready`/`crb_go_idle` ar=
e not
> > > > > unexpectedly enabled =E2=80=94 would fix this permanently across =
all Linux
> > > > > distributions and under Secure Boot lockdown.
> > > > >
> > > > > I am happy to provide full `acpidump` / `TPM2` table dumps,
> > > > > `tpm2_getcap properties-fixed` output, or test any proposed kerne=
l patch
> > > > > on this hardware.
> > > > >
> > > > > Best regards,
> > > > > Nasrollah Hilmi
> > > > >
> > > > > TPM2 ACPI table (hex):
> > > > >    54 50 4d 32 4c 00 00 00 04 08 48 50 51 4f 45 4d
> > > > >    38 38 44 31 20 20 20 20 01 00 00 00 48 50 20 20
> > > > >    00 00 00 00 00 00 00 00 10 05 21 fd 00 00 00 00
> > > > >    02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> > > > >    00 00 01 00 00 c0 d1 b6 00 00 00 00
> > > > >
> > > > > tpm2_getcap properties-fixed:
> > > > > TPM2_PT_MANUFACTURER:
> > > > >     raw: 0x414D4400
> > > > > --
> > > > > TPM2_PT_VENDOR_STRING_1:
> > > > >     raw: 0x414D4400
> > > > > --
> > > > > TPM2_PT_VENDOR_STRING_2:
> > > > >     raw: 0x0
> > > > > --
> > > > > TPM2_PT_VENDOR_STRING_3:
> > > > >     raw: 0x0
> > > > > --
> > > > > TPM2_PT_VENDOR_STRING_4:
> > > > >     raw: 0x0
> > > > > --
> > > > > TPM2_PT_FIRMWARE_VERSION_1:
> > > > >     raw: 0x3005D
> > > > > TPM2_PT_FIRMWARE_VERSION_2:
> > > > >     raw: 0x20005
> > > >
> > > > Can you please open up a kernel bugzilla and attach full acpidump.
> > > >
> > > > Also; please have a try with this debugging patch.  I'm not sure we=
 really
> > > > want to do this, but it would be good to confirm your purported roo=
t cause.
> > > >
> > > > Thanks,
> > >
> > > >  From a974176207c04c060035de1fdc8df34728d705fb Mon Sep 17 00:00:00 =
2001
> > > > From: Mario Limonciello <mario.limonciello@amd.com>
> > > > Date: Mon, 7 Dec 2026 15:49:41 -0600
> > > > Subject: [PATCH] tpm_crb: Skip the redundant ACPI start method on A=
MD fTPMs
> > > >
> > > > For MSFT0101 devices crb_send() already writes CRB_START_INVOKE to
> > > > ctrl_start itself, and then additionally evaluates the ACPI start _=
DSM
> > > > when the TPM2 table advertises ACPI_TPM2_START_METHOD. On AMD fTPMs=
 the
> > > > firmware's start method does not trigger anything; it at most polls=
 the
> > > > same ctrl_start register that tpm_transmit() already polls for
> > > > completion.
> > > >
> > > > Some firmware makes that call expensive. On an HP OMEN 15-en1xxx
> > > > (board 88D1, BIOS F.30) the method sleeps 2 x 250ms whenever a glob=
al
> > > > flag is set, which is never cleared, so every TPM command takes abo=
ut
> > > > 500ms. A boot issues dozens of commands, adding roughly a minute to
> > > > boot and several seconds to shutdown. Overriding the table with an
> > > > SSDT is not an option with Secure Boot lockdown.
> > > >
> > > > Other AMD firmware confirms the method is not needed: an Insyde-bas=
ed
> > > > Ryzen 7640U platform reports start method 2 and its start _DSM mere=
ly
> > > > returns success, while the TPM works with only the direct CRB start=
.
> > > >
> > > > Skip the ACPI start on AMD CPUs for MSFT0101 devices that report
> > > > ACPI_TPM2_START_METHOD. The decision is made once at probe time and
> > > > covers both crb_send() and crb_cancel().
> > > >
> > > > Reported-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
> > > > Cc: Jarkko Sakkinen <jarkko@kernel.org>
> > > > Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> > > > ---
> > > >   drivers/char/tpm/tpm_crb.c | 24 ++++++++++++++++++++++++
> > > >   1 file changed, 24 insertions(+)
> > > >
> > > > diff --git a/drivers/char/tpm/tpm_crb.c b/drivers/char/tpm/tpm_crb.=
c
> > > > index 46cd753c0cab3..6cb8dea3a2340 100644
> > > > --- a/drivers/char/tpm/tpm_crb.c
> > > > +++ b/drivers/char/tpm/tpm_crb.c
> > > > @@ -104,6 +104,7 @@ struct crb_priv {
> > > >           u32 __iomem *pluton_reply_addr;
> > > >           u8 ffa_flags;
> > > >           u8 ffa_attributes;
> > > > + bool skip_acpi_start;
> > > >   };
> > > >   struct tpm2_crb_smc {
> > > > @@ -395,11 +396,33 @@ static int crb_recv(struct tpm_chip *chip, u8=
 *buf, size_t count)
> > > >           return expected;
> > > >   }
> > > > +/*
> > > > + * On AMD fTPMs (MSFT0101) the CRB start register is always writte=
n directly
> > > > + * by crb_send(), and the firmware's ACPI start method only polls =
that same
> > > > + * register for completion, which tpm_transmit() does anyway. Some=
 firmware
> > > > + * additionally sleeps unconditionally in the method, costing ~500=
ms per
> > > > + * command. Don't call it there.
> > > > + */
> > >
> > > Could be shorter. E.g., even if the last sentence did not exist, we
> > > still would get this. Trim this paragraph a bit overall, if by any me=
ans
> > > possible.
> > >
> > > > +static bool crb_skip_acpi_start(struct crb_priv *priv)
> > > > +{
> > > > +#ifdef CONFIG_X86
> > > > + return boot_cpu_data.x86_vendor =3D=3D X86_VENDOR_AMD &&
> > > > +        !strcmp(priv->hid, "MSFT0101") &&
> > > > +        priv->sm =3D=3D ACPI_TPM2_START_METHOD;
> > > > +#else
> > > > + return false;
> > > > +#endif
> > > > +}
> > > > +
> > > >   static int crb_do_acpi_start(struct tpm_chip *chip)
> > > >   {
> > > > + struct crb_priv *priv =3D dev_get_drvdata(&chip->dev);
> > > >           union acpi_object *obj;
> > > >           int rc;
> > > > + if (priv->skip_acpi_start)
> > > > +         return 0;
> > > > +
> > > >           obj =3D acpi_evaluate_dsm(chip->acpi_dev_handle,
> > > >                                   &crb_acpi_start_guid,
> > > >                                   CRB_ACPI_START_REVISION_ID,
> > > > @@ -872,6 +895,7 @@ static int crb_acpi_probe(struct platform_devic=
e *pdev)
> > > >           priv->sm =3D sm;
> > > >           priv->hid =3D acpi_device_hid(device);
> > > > + priv->skip_acpi_start =3D crb_skip_acpi_start(priv);
> > > >           rc =3D crb_map_io(dev, priv, buf);
> > > >           if (rc)
> > > > --
> > > > 2.43.0
> > > >
> > >
> > > With a quick skim looks ok'ish. Just pre-approving in the sense that =
if
> > > this turns out to be a resolving fix, then sending this won't complet=
ely
> > > overturn the implementation.
> > >
> >
> > Thanks, yeah I didn't want to fight with the LLM too much on commentary
> > detail while we're in a debugging phase.  The commit text is also quite
> > heavy.
> >
> > If we do go forward with this approach I'll trim it all up.
>
> Yeah that type of negation made me figure out the source. That's why I
> thought it is better to give "this is ok" stamp ;-)
>
> Everytime I've ended up using similar negation just by coincident, the
> "fooler's syndrome" haunts me the whole day. This year feels living
> in some kind of Claude haiku dystopia...
>
> Br, Jarkko
