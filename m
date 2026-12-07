Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679186;
	b=5A+Ukd6RDb6PZhOpakt85kat09FI5RzcS32whHWC2heMza1Y37b9cMJgliR8Ri7IRJYN
	 f8SnzpXa7oPNfab7B4ED/nOuQbqnpAuHr02sdIhPBM3fOA+J3sYC7SEpjtuwFT20i1UKo
	 V+xYNk0v7dNa028zXAi1qzCGExpD+YeA4Rx8ISDeRZdDpaYSoHq/SSnjqcbXcyQHzKMDZ
	 N0uYyM2QKEze7ZC2tPtjlk1kuFdJIR1jTj2LODK9u09gA6SjRJBdqBPDuOYiOZGADMCr2
	 ynLqWXe6m1rbbcRS5Q0O7J4ndFz0FT0D71W7++WEo+OuttZoiQ2A7ERMy8JAsq2kNHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=rC8kJlYLedMgveQG51vGDyKXsEbueDddxWD167Zk8zM=;
	b=kVufAlpBdJwmLFQKKP+8pLCtmoH5wVrEQhbpKA7xZa+oYEx0Da5hpnkiYsQtEG6hCfqy
	 sgATk4d9QlzjH798sa1n7UmFnH6s31PB/1XxZZnUFzM4tGck1Cc4KF7Y0jgSBP0nZqlpG
	 BPl1Pu2jYzQxi9F2qh6sVdflwpiyjJJkDvaojo9apOQaAhveHgUHQgUF2VHfnpDET2/bH
	 HzJNz4VrHybPyDxcavfyYb3MVlMsiG6fHj8rZZTmGbwfQNO14Nx/CG1Ylxwvp2dnhc5nb
	 Vcea1/NsbXLwX4boAzLFkND9s2AqPjF6TSffDSxB82FK0G5cd7WipSbW88R9KhRWxAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+UgUDp8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C866D606A31D
	for <linux-integrity@vger.kernel.org>; Mon,  7 Dec 2026 21:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C866D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+UgUDp8
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so1193725e9.2
        for <linux-integrity@vger.kernel.org>; Mon, 07 Dec 2026 13:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679184; cv=none;
        d=google.com; s=arc-20260327;
        b=SNA51JQ3CyWaAmFvpgHcPzpZIYYk7aqy5WZFzTbpW4suDm0eCyxsH1XW8o3s7EIUgQ
         x9fFffGJJqwKvklApqzdIdIUDZx32ee4xNmDkTiNYr/hlkFZWsmOyqlbp3CBth6duLpT
         AFcU868PwC9dV3q4TefjpDVYqSqda4TF70z6CezKnw2Q2BDYGvwB9K9041hVtBWNTpFx
         J7jgXwi1Nwe1xnZGjhK5P3srGIznKaSe593NnL4yCiNFno5cSK7RI8Ae81Au3zZ0SFca
         wVtW03nK6Fc/Yv1QpW5kNw0vpJ2aV2XG3tzemq+ZpY9W4LDNcQ6THnUoW0KbYxf4Tzrc
         Udgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=rC8kJlYLedMgveQG51vGDyKXsEbueDddxWD167Zk8zM=;
        fh=yy+Z4Moza10rpa6Shw4zpsgSOJyo+V7FYvxIJWAwxxc=;
        b=D+ezOC4yuGmILcYL8BN1h9+Q6D1FlmD3lDi0gyIND17r4UdfamZDms6NMRxgqky2hA
         ttuMRL4JtywER9LPPvnSa2LxzsMT0do5M5hIJckxwSaGeo7GG6ByTfgb9/vgZPIZZL9Y
         OWsJ0MdzD9wt5bwBs9k/JJYClghrRe+UxDEEAZpcjLjQf/EsYVIIwS3+P8yLyXi0QYEu
         2Xg7TR4BKqFF5HeOKxx3UEZJ0TUNncZ9SXjyyp4jFtsxMXCvJnH5lDQ6PVYZb+w+KjnV
         XmrT2Y9JSbQ+SRZF3yzv9ytTgs8hhZYexecUbI6dLJAmc3CFTYx9yZdbhz2mUK+jLvLy
         U2Xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679184; x=1797283984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rC8kJlYLedMgveQG51vGDyKXsEbueDddxWD167Zk8zM=;
        b=t+UgUDp8KymBAhCdFMbRuaQ6zNVxEEh4kx1Il0UZYzLjYG7xW9Luse2j4xbzZSJ8vi
         dKq7xk9brwu019VM/q7DgXoRK3UPIr/s9InSpK20gSiII0DeYn8T7cAA3cLEOH2O3Two
         7gW1bfSo+7ytsdU3Qbf55XmFpEyWtmJck9HAX2FOTehrK8WlV+rAcMU9wsjM/B2HAMgi
         3xtAt0/6+qbiOu8ZCpdx1NV2lZTReZ4WZtvt4KMTYcWm4xCTnyFFO8ZVjtjVNrT9aIe3
         kg71B8fK/SUBlqe98TIUdiA9ygixPUORLTZ/6HYq3yjZo7B+vKvy2nNnCWUwKAywdSOX
         IMsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679184; x=1797283984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rC8kJlYLedMgveQG51vGDyKXsEbueDddxWD167Zk8zM=;
        b=CZF7Hdmh2sTEoAjJHT98zrEaTZSAnL/bw8Rp/QKMv+TzO65cvEjSABGa8x7Kun4LBG
         dBPKtAdxIOZyHz2X1PpD+sz9NM4qkpvM5uxIVyC71hhPqERo46LNkbhLTSuAM7n1d0CR
         T3iIwf1DHZcGvoUI/6dAyzqqFV805nnJmF4lz3zVz9s9uiWhWjsW2iBeLIkuhx/s7yKp
         ibd7LDMHvZ57tnkhCsMNUKw3lFgFkprrMsmW5JBJLDOTUsNxxacoU4mzzU8HAMijd7Nx
         My4/l1k3yXM6fSzOXvZYT9miMjQ5oIvAJ3ft5K2xGCwrvOuF1f6eQ49h4gpiQcyOcVAU
         idWQ==
X-Gm-Message-State: AB4q+uHEjA/RjkYawi+bnIZfcVMzrGdXifA4GcMKOtNtkGd6flEteudq
	QL4HkD+QWR/ufDU3zM9tPK1QMjRQAhlS5qDEdA00+x3nX/JOT4RhfHPwO+A5ySMNiG2250ZAu8O
	BizFcYF0fjaapKpDmoiu6ZpPGAHaXoUI7ilt2D1daQg==
X-Gm-Gg: AZFdTZdpu8y82sR4864kww/2V0HpKzsdO6pwjCqKWI/N7KwocMD3nK5w5Jj28Y7QiS0
	1LniuRuVq3OEzdtrucvVYdzosv6dmXm7fWBP/DKa8TyXHeOAaLYkijItqCRAlpuDWVq7Mf0ZSFi
	52xrb4TkO6ebHRcD2ScLxoBmCUApQOR5guWXfHMROMDpz35V1AHyvopaWGcRWShXQSac1BvBWkg
	TuNAGCJtJZPzOcYRbpFauWwAWPb5Dp69WhSvSRzgJ6YtPIwAtII3OGU8dNrJHvAI4fOyIpoe6cs
	ZqeHbdxlur5pm9lpCCu8gTie94yqvXCUbc+IxOLdnfEMmGY9+x3+7xVHgOx9qCtsg00ggEnQvRW
	VYwlJhrD2UlCupYkzBos1ZWGHCkGaybAplS1L
X-Received: by 2002:a05:6000:4911:b0:490:3f9a:5173 with SMTP id
 ffacd0b85a97d-4d42ea813dfmr18088111f8f.4.1796679183931; Mon, 07 Dec 2026
 13:33:03 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
Date: Mon, 7 Dec 2026 21:32:52 +0000
X-Gm-Features: Aa3M54pI7-griFV4agb-_3_WI-mleKX-mFCvOJzi06PNWtfWwTjPd98v4Jgc7-g
Message-ID: <CAPuGFs2V=0hS8RugLFDxtBV4+cneaki3ph9GObwhr1RjhDyWJA@mail.gmail.com>
Subject: [BUG] tpm_crb: 500 ms delay per TPM2 command on HP OMEN 15-en1xxx
 (board 88D1, BIOS F.30) due to broken ACPI STRT _DSM
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Mario Limonciello <mario.limonciello@amd.com>, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I am reporting a firmware/driver interaction bug affecting the AMD fTPM
on the HP OMEN Laptop 15-en1xxx (motherboard 88D1, AMI BIOS F.30) across
Linux distributions, where every single TPM 2.0 command incurs an
unconditional ~506-508 ms delay on Linux (adding ~56 seconds to boot and
~9 seconds to shutdown), while working normally on Windows.

Hardware / System Info
----------------------
- System Vendor:  HP
- Product Name:   OMEN Laptop 15-en1xxx
- Product Family: 103C_5335KV HP OMEN
- Product SKU:    3B7M9EA#ABE
- Board Vendor:   HP
- Board Name:     88D1 (version 75.75)
- BIOS Vendor:    AMI
- BIOS Version:   F.30 (10/21/2025)
- CPU:            AMD Ryzen 7 5800H with Radeon Graphics (family 0x19,
model 0x50, stepping 0x0)
- Kernel tested:  7.3.6-11-omarchy (also reproduced across multiple
other Linux distros/kernels)
- ACPI TPM2:      ACPI: TPM2 0x00000000B69D5000 00004C (v04 HPQOEM
88D1 00000001 HP 00000000)
- ACPI Device:    \_SB_.TPM_ (_HID: MSFT0101, _UID: 1, driver: tpm_crb_acpi=
)

Symptoms
--------
With fTPM enabled in BIOS, tpm_crb_acpi probes with no errors or warnings
(only the expected AMD hwrng quirk: `tpm_crb_acpi MSFT0101:00:
Disabling hwrng`).
However, every single TPM2 command (GetCapability, SelfTest, PCR_Read,
PCR_Extend, NV_ReadPublic, FlushContext, etc.) takes ~506-508 ms:

  - tpm_crb_acpi probe (4 cmds):             2.018 s  (~504 ms/cmd)
  - IMA boot aggregate (11 cmds):            5.566 s  (~506 ms/cmd)
  - systemd-pcrmachine + tpm2-setup-early:  20.213 s
  - systemd-pcrproduct + tpm2-setup:        14.728 s
  - systemd-pcrphase-sysinit (9 cmds):       4.565 s  (~507 ms/cmd)
  - systemd-pcrphase (9 cmds):               4.564 s  (~507 ms/cmd)
  - systemd-pcrlogin@1000 (8 cmds):          4.064 s  (~508 ms/cmd)
  - Shutdown systemd-pcrphase (18 cmds):     9.127 s  (~507 ms/cmd)

Total boot time exceeds 70 seconds (vs. ~3.6 s userspace boot without
the delay).

Root Cause (Decompiled DSDT)
----------------------------
Disassembling the HP DSDT (`HPQOEM 88D1`, rev 2) with `iasl -d` reveals
a firmware bug in `\_SB_.TPM_.STRT`, which is invoked by `\_SB_.TPM_._DSM`
for TCG TPM 2.0 ACPI Start Method UUID `6bbf6cab-5463-4714-b7cd-f0203c0368d=
4`
(`crb_acpi_start_guid`):

1. At root scope (line 143):
       Name (FIRT, One)

2. Inside `\_SB_.TPM_.STRT` (lines 5935-5994):
       Method (STRT, 3, Serialized)
       {
           If ((FIRT =3D=3D One))
           {
               Sleep (0xFA)
               Sleep (0xFA)
           }

           OperationRegion (TPMR, SystemMemory, FTPM, 0x1000)
           Field (TPMR, AnyAcc, NoLock, Preserve)
           {
               Offset (0x04),
               FERR,   32,
               Offset (0x0C),
               BEGN,   32
           }

           Name (TIMR, Zero)
           If ((ToInteger (Arg0) !=3D Zero)){}
           Switch (ToInteger (Arg1))
           {
               Case (Zero)
               {
                   Return (Buffer (One) { 0x03 })
               }
               Case (One)
               {
                   TIMR =3D Zero
                   If ((AMDT =3D=3D One))
                   {
                       While (((BEGN =3D=3D One) && (TIMR < 0x0200)))
                       {
                           If ((BEGN =3D=3D One))
                           {
                               Sleep (One)
                               TIMR++
                           }
                       }
                   }
                   ...
                   Return (Zero)
               }
           }
           Return (One)
       }

3. Inside `SWAK` and `OWAK` (both called during `_WAK` on S3/S4 resume):
       Method (SWAK, 1, NotSerialized) { FIRT =3D Zero; ... }
       Method (OWAK, 1, Serialized)    { FIRT =3D One;  ... }

Two firmware bugs combine here:
- `STRT` sleeps `2 * 250 ms =3D 500 ms` whenever `FIRT =3D=3D One`, and NEV=
ER
  resets `FIRT =3D Zero`.
- Even after S3/S4 suspend/resume, `_WAK` runs `SWAK` (`FIRT =3D Zero`)
  followed by `WAK_ -> OWAK` (`FIRT =3D One`), leaving `FIRT` permanently
  stuck at `One`.

Because `crb_send()` in `drivers/char/tpm/tpm_crb.c` calls
`crb_do_acpi_start()` on every TPM command when `priv->sm` is
`ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD` (8) or
`ACPI_TPM2_START_METHOD` (2),
every TPM2 command hits the unconditional 500 ms sleep (~506-508 ms with
timer slack).

Note that in the `AMDT =3D=3D One` path of `STRT`, the ACPI Start method
does not even trigger command execution: `crb_send()` has already
written `CRB_START_INVOKE` (1) to `ctrl_start` (`BEGN`), and `STRT` only
polls `BEGN` waiting for completion=E2=80=94which `tpm_transmit()` already =
does
via `crb_status()`.

Verification
------------
Loading an initrd ACPI SSDT override that clears `\FIRT =3D Zero` at early
boot (and in `\_SB_.TPM_._PS0` on resume) completely eliminates the
delay:

  Metric                                    Before     After
  ----------------------------------------  ---------  --------
  tpm_crb_acpi probe                        2018 ms     ~10 ms
  IMA boot aggregate (11 cmds)              5566 ms      17 ms
  systemd-pcrmachine + tpm2-setup-early    20213 ms      83 ms
  systemd-pcrproduct + tpm2-setup          14728 ms      59 ms
  systemd-pcrphase-sysinit                  4565 ms      34 ms
  systemd-pcrlogin@1000                     4064 ms      52 ms
  24x /sys/class/tpm/tpm0/pcr-sha256/*    ~12168 ms     45.8 ms (1.91
ms/cmd avg)

Userspace boot time dropped from >50 s to 3.61 s with TPM 2.0 active.

Suggested Kernel Fix
--------------------
An initrd ACPI SSDT works as a local workaround, but is blocked when
UEFI Secure Boot kernel lockdown (`CONFIG_LOCK_DOWN_IN_EFI_SECURE_BOOT`)
is enabled.

In `drivers/char/tpm/tpm_crb.c`, a DMI quirk (matching `DMI_SYS_VENDOR`
"HP" and `DMI_BOARD_NAME` "88D1", or more generally checking whether
skipping `crb_do_acpi_start()` is appropriate on affected AMD fTPM
platforms reporting `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD`) that
skips calling `crb_do_acpi_start()` in `crb_send()` =E2=80=94 while preserv=
ing
`tpm_crb_has_idle()` behavior so `crb_cmd_ready`/`crb_go_idle` are not
unexpectedly enabled =E2=80=94 would fix this permanently across all Linux
distributions and under Secure Boot lockdown.

I am happy to provide full `acpidump` / `TPM2` table dumps,
`tpm2_getcap properties-fixed` output, or test any proposed kernel patch
on this hardware.

Best regards,
Nasrollah Hilmi

TPM2 ACPI table (hex):
 54 50 4d 32 4c 00 00 00 04 08 48 50 51 4f 45 4d
 38 38 44 31 20 20 20 20 01 00 00 00 48 50 20 20
 00 00 00 00 00 00 00 00 10 05 21 fd 00 00 00 00
 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
 00 00 01 00 00 c0 d1 b6 00 00 00 00

tpm2_getcap properties-fixed:
TPM2_PT_MANUFACTURER:
  raw: 0x414D4400
--
TPM2_PT_VENDOR_STRING_1:
  raw: 0x414D4400
--
TPM2_PT_VENDOR_STRING_2:
  raw: 0x0
--
TPM2_PT_VENDOR_STRING_3:
  raw: 0x0
--
TPM2_PT_VENDOR_STRING_4:
  raw: 0x0
--
TPM2_PT_FIRMWARE_VERSION_1:
  raw: 0x3005D
TPM2_PT_FIRMWARE_VERSION_2:
  raw: 0x20005
