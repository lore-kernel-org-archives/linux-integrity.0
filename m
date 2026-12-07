Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681945;
	b=Z7qskc4m3zME5K6dQfi1jeY9WC4hbnwZiV8o/r2JwMKuNYm/yMun+Gd39+6R1VwukTc2
	 l13lKzhH7UH9BzuFASQ4LibtCLPY3OrrDYVEjQ42xi8K3gbm16PN7KxDhjM8tEucl0KyI
	 lzruSnqzywlkOgckOoNOTUmxO6jiPAVn1JfeFCeZ6u29lw5jLY9C0e0MzCZLpJ7qQSDtn
	 V90KLvhnXsthb44o/ZFitjjUxNPOAfRSJezo+kNN9QwhQMNYmhTTLRB9BftfSLw1AJ6qj
	 k+m4ondgWnYB1bguAJMX13wFxSe0/hTgg7PyMK+Kr1urPv+6jxN1W1Kez3BST2sPbJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681945;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=wQijw2mLTlkyVbbtIVSE49nfAV8L6vZ68GFgB5bBeF0=;
	b=ItV6jcYd+ccvZnVEjwxooVBFeP51qp8ADy75lOzhL5GyjaN8cISDt+Ebru0f32FzBK0L
	 rhZZIUuEAE1NrNMVBrSl3CWqNVFWKs/VZnxc6xNW4rC8GbpRwcIIzK3DFHELadma5u6d6
	 kA9xanIXQsfLbvuzr3aYm/eDL0eSWaUoJ45DdZ9hYS9vF0zyjarfBLesWyMjlHor2SOIY
	 fVAXaxsFTAp7t8BuY+f4EQVVdIgZS8oKmYjUySJjbtPO2GuefNBG0nqy7t7YHNetKJcP5
	 timcuCkhC/nXamqK4NHoyPEk0blzAoql4jJ8YdLKwh8ANsYoQsXJ2BETqRoyb+HY4zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgc1pUCF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4EBEA606A330;
	Mon,  7 Dec 2026 22:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgc1pUCF
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5F1BD1F00A11;
	Mon,  7 Dec 2026 22:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681944;
	bh=wQijw2mLTlkyVbbtIVSE49nfAV8L6vZ68GFgB5bBeF0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dgc1pUCFaVVr+B6ThD7CwDEYwRSo4KS7RZufCEPdD2UX5DzpXDk0P+CFhdVCEUBro
	 E3rMd0xMjp1JzSWyxCmoEB29sNJw/W+XFxMkbgzurJVTtN+1V0zMZMJKEiOxf16FiN
	 PqkMeDiTv7+lEReKbbSU49vpL5fXS9HX4g9jtJ9puCGz2tkGtm9DnKvJwDJQuHu7bD
	 vJ7oeWdqgFgX47wLu6bgvzVRk+4t4xnxr9NDlWBgIskW1gyVolniRw2SGfQt5JY8aP
	 1e6JXE3bzrAR3OXzJjWWrwcDCiM74VQgB85M9wwVfrZOLpdXMfsekrSl15+8LaYoV1
	 BcyygnaeCbHpw==
Date: Tue, 8 Dec 2026 00:19:01 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>,
	linux-integrity@vger.kernel.org, Peter Huewe <peterhuewe@gmx.de>,
	Jason Gunthorpe <jgg@ziepe.ca>, linux-acpi@vger.kernel.org
Subject: Re: [BUG] tpm_crb: 500 ms delay per TPM2 command on HP OMEN
 15-en1xxx (board 88D1, BIOS F.30) due to broken ACPI STRT _DSM
Message-ID: <axcw1fs1wMKnzD9-@kernel.org>
References: <CAPuGFs2V=0hS8RugLFDxtBV4+cneaki3ph9GObwhr1RjhDyWJA@mail.gmail.com>
 <2ee33c62-5767-4a21-9c83-fd64a671ce00@amd.com>
 <axcvg2JTSQShx2pZ@kernel.org>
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
In-Reply-To: <axcvg2JTSQShx2pZ@kernel.org>

On Tue, Dec 08, 2026 at 12:13:27AM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 07, 2026 at 03:52:06PM -0600, Mario Limonciello wrote:
> > 
> > 
> > On 12/7/26 15:32, Nasrollah Hilmi wrote:
> > > Hello,
> > > 
> > > I am reporting a firmware/driver interaction bug affecting the AMD fTPM
> > > on the HP OMEN Laptop 15-en1xxx (motherboard 88D1, AMI BIOS F.30) across
> > > Linux distributions, where every single TPM 2.0 command incurs an
> > > unconditional ~506-508 ms delay on Linux (adding ~56 seconds to boot and
> > > ~9 seconds to shutdown), while working normally on Windows.
> > > 
> > > Hardware / System Info
> > > ----------------------
> > > - System Vendor:  HP
> > > - Product Name:   OMEN Laptop 15-en1xxx
> > > - Product Family: 103C_5335KV HP OMEN
> > > - Product SKU:    3B7M9EA#ABE
> > > - Board Vendor:   HP
> > > - Board Name:     88D1 (version 75.75)
> > > - BIOS Vendor:    AMI
> > > - BIOS Version:   F.30 (10/21/2025)
> > > - CPU:            AMD Ryzen 7 5800H with Radeon Graphics (family 0x19,
> > > model 0x50, stepping 0x0)
> > > - Kernel tested:  7.3.6-11-omarchy (also reproduced across multiple
> > > other Linux distros/kernels)
> > > - ACPI TPM2:      ACPI: TPM2 0x00000000B69D5000 00004C (v04 HPQOEM
> > > 88D1 00000001 HP 00000000)
> > > - ACPI Device:    \_SB_.TPM_ (_HID: MSFT0101, _UID: 1, driver: tpm_crb_acpi)
> > > 
> > > Symptoms
> > > --------
> > > With fTPM enabled in BIOS, tpm_crb_acpi probes with no errors or warnings
> > > (only the expected AMD hwrng quirk: `tpm_crb_acpi MSFT0101:00:
> > > Disabling hwrng`).
> > > However, every single TPM2 command (GetCapability, SelfTest, PCR_Read,
> > > PCR_Extend, NV_ReadPublic, FlushContext, etc.) takes ~506-508 ms:
> > > 
> > >    - tpm_crb_acpi probe (4 cmds):             2.018 s  (~504 ms/cmd)
> > >    - IMA boot aggregate (11 cmds):            5.566 s  (~506 ms/cmd)
> > >    - systemd-pcrmachine + tpm2-setup-early:  20.213 s
> > >    - systemd-pcrproduct + tpm2-setup:        14.728 s
> > >    - systemd-pcrphase-sysinit (9 cmds):       4.565 s  (~507 ms/cmd)
> > >    - systemd-pcrphase (9 cmds):               4.564 s  (~507 ms/cmd)
> > >    - systemd-pcrlogin@1000 (8 cmds):          4.064 s  (~508 ms/cmd)
> > >    - Shutdown systemd-pcrphase (18 cmds):     9.127 s  (~507 ms/cmd)
> > > 
> > > Total boot time exceeds 70 seconds (vs. ~3.6 s userspace boot without
> > > the delay).
> > > 
> > > Root Cause (Decompiled DSDT)
> > > ----------------------------
> > > Disassembling the HP DSDT (`HPQOEM 88D1`, rev 2) with `iasl -d` reveals
> > > a firmware bug in `\_SB_.TPM_.STRT`, which is invoked by `\_SB_.TPM_._DSM`
> > > for TCG TPM 2.0 ACPI Start Method UUID `6bbf6cab-5463-4714-b7cd-f0203c0368d4`
> > > (`crb_acpi_start_guid`):
> > > 
> > > 1. At root scope (line 143):
> > >         Name (FIRT, One)
> > > 
> > > 2. Inside `\_SB_.TPM_.STRT` (lines 5935-5994):
> > >         Method (STRT, 3, Serialized)
> > >         {
> > >             If ((FIRT == One))
> > >             {
> > >                 Sleep (0xFA)
> > >                 Sleep (0xFA)
> > >             }
> > > 
> > >             OperationRegion (TPMR, SystemMemory, FTPM, 0x1000)
> > >             Field (TPMR, AnyAcc, NoLock, Preserve)
> > >             {
> > >                 Offset (0x04),
> > >                 FERR,   32,
> > >                 Offset (0x0C),
> > >                 BEGN,   32
> > >             }
> > > 
> > >             Name (TIMR, Zero)
> > >             If ((ToInteger (Arg0) != Zero)){}
> > >             Switch (ToInteger (Arg1))
> > >             {
> > >                 Case (Zero)
> > >                 {
> > >                     Return (Buffer (One) { 0x03 })
> > >                 }
> > >                 Case (One)
> > >                 {
> > >                     TIMR = Zero
> > >                     If ((AMDT == One))
> > >                     {
> > >                         While (((BEGN == One) && (TIMR < 0x0200)))
> > >                         {
> > >                             If ((BEGN == One))
> > >                             {
> > >                                 Sleep (One)
> > >                                 TIMR++
> > >                             }
> > >                         }
> > >                     }
> > >                     ...
> > >                     Return (Zero)
> > >                 }
> > >             }
> > >             Return (One)
> > >         }
> > > 
> > > 3. Inside `SWAK` and `OWAK` (both called during `_WAK` on S3/S4 resume):
> > >         Method (SWAK, 1, NotSerialized) { FIRT = Zero; ... }
> > >         Method (OWAK, 1, Serialized)    { FIRT = One;  ... }
> > > 
> > > Two firmware bugs combine here:
> > > - `STRT` sleeps `2 * 250 ms = 500 ms` whenever `FIRT == One`, and NEVER
> > >    resets `FIRT = Zero`.
> > > - Even after S3/S4 suspend/resume, `_WAK` runs `SWAK` (`FIRT = Zero`)
> > >    followed by `WAK_ -> OWAK` (`FIRT = One`), leaving `FIRT` permanently
> > >    stuck at `One`.
> > > 
> > > Because `crb_send()` in `drivers/char/tpm/tpm_crb.c` calls
> > > `crb_do_acpi_start()` on every TPM command when `priv->sm` is
> > > `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD` (8) or
> > > `ACPI_TPM2_START_METHOD` (2),
> > > every TPM2 command hits the unconditional 500 ms sleep (~506-508 ms with
> > > timer slack).
> > > 
> > > Note that in the `AMDT == One` path of `STRT`, the ACPI Start method
> > > does not even trigger command execution: `crb_send()` has already
> > > written `CRB_START_INVOKE` (1) to `ctrl_start` (`BEGN`), and `STRT` only
> > > polls `BEGN` waiting for completion—which `tpm_transmit()` already does
> > > via `crb_status()`.
> > > 
> > > Verification
> > > ------------
> > > Loading an initrd ACPI SSDT override that clears `\FIRT = Zero` at early
> > > boot (and in `\_SB_.TPM_._PS0` on resume) completely eliminates the
> > > delay:
> > > 
> > >    Metric                                    Before     After
> > >    ----------------------------------------  ---------  --------
> > >    tpm_crb_acpi probe                        2018 ms     ~10 ms
> > >    IMA boot aggregate (11 cmds)              5566 ms      17 ms
> > >    systemd-pcrmachine + tpm2-setup-early    20213 ms      83 ms
> > >    systemd-pcrproduct + tpm2-setup          14728 ms      59 ms
> > >    systemd-pcrphase-sysinit                  4565 ms      34 ms
> > >    systemd-pcrlogin@1000                     4064 ms      52 ms
> > >    24x /sys/class/tpm/tpm0/pcr-sha256/*    ~12168 ms     45.8 ms (1.91
> > > ms/cmd avg)
> > > 
> > > Userspace boot time dropped from >50 s to 3.61 s with TPM 2.0 active.
> > > 
> > > Suggested Kernel Fix
> > > --------------------
> > > An initrd ACPI SSDT works as a local workaround, but is blocked when
> > > UEFI Secure Boot kernel lockdown (`CONFIG_LOCK_DOWN_IN_EFI_SECURE_BOOT`)
> > > is enabled.
> > > 
> > > In `drivers/char/tpm/tpm_crb.c`, a DMI quirk (matching `DMI_SYS_VENDOR`
> > > "HP" and `DMI_BOARD_NAME` "88D1", or more generally checking whether
> > > skipping `crb_do_acpi_start()` is appropriate on affected AMD fTPM
> > > platforms reporting `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD`) that
> > > skips calling `crb_do_acpi_start()` in `crb_send()` — while preserving
> > > `tpm_crb_has_idle()` behavior so `crb_cmd_ready`/`crb_go_idle` are not
> > > unexpectedly enabled — would fix this permanently across all Linux
> > > distributions and under Secure Boot lockdown.
> > > 
> > > I am happy to provide full `acpidump` / `TPM2` table dumps,
> > > `tpm2_getcap properties-fixed` output, or test any proposed kernel patch
> > > on this hardware.
> > > 
> > > Best regards,
> > > Nasrollah Hilmi
> > > 
> > > TPM2 ACPI table (hex):
> > >   54 50 4d 32 4c 00 00 00 04 08 48 50 51 4f 45 4d
> > >   38 38 44 31 20 20 20 20 01 00 00 00 48 50 20 20
> > >   00 00 00 00 00 00 00 00 10 05 21 fd 00 00 00 00
> > >   02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> > >   00 00 01 00 00 c0 d1 b6 00 00 00 00
> > > 
> > > tpm2_getcap properties-fixed:
> > > TPM2_PT_MANUFACTURER:
> > >    raw: 0x414D4400
> > > --
> > > TPM2_PT_VENDOR_STRING_1:
> > >    raw: 0x414D4400
> > > --
> > > TPM2_PT_VENDOR_STRING_2:
> > >    raw: 0x0
> > > --
> > > TPM2_PT_VENDOR_STRING_3:
> > >    raw: 0x0
> > > --
> > > TPM2_PT_VENDOR_STRING_4:
> > >    raw: 0x0
> > > --
> > > TPM2_PT_FIRMWARE_VERSION_1:
> > >    raw: 0x3005D
> > > TPM2_PT_FIRMWARE_VERSION_2:
> > >    raw: 0x20005
> > 
> > Can you please open up a kernel bugzilla and attach full acpidump.
> > 
> > Also; please have a try with this debugging patch.  I'm not sure we really
> > want to do this, but it would be good to confirm your purported root cause.
> > 
> > Thanks,
> 
> > From a974176207c04c060035de1fdc8df34728d705fb Mon Sep 17 00:00:00 2001
> > From: Mario Limonciello <mario.limonciello@amd.com>
> > Date: Mon, 7 Dec 2026 15:49:41 -0600
> > Subject: [PATCH] tpm_crb: Skip the redundant ACPI start method on AMD fTPMs
> > 
> > For MSFT0101 devices crb_send() already writes CRB_START_INVOKE to
> > ctrl_start itself, and then additionally evaluates the ACPI start _DSM
> > when the TPM2 table advertises ACPI_TPM2_START_METHOD. On AMD fTPMs the
> > firmware's start method does not trigger anything; it at most polls the
> > same ctrl_start register that tpm_transmit() already polls for
> > completion.
> > 
> > Some firmware makes that call expensive. On an HP OMEN 15-en1xxx
> > (board 88D1, BIOS F.30) the method sleeps 2 x 250ms whenever a global
> > flag is set, which is never cleared, so every TPM command takes about
> > 500ms. A boot issues dozens of commands, adding roughly a minute to
> > boot and several seconds to shutdown. Overriding the table with an
> > SSDT is not an option with Secure Boot lockdown.
> > 
> > Other AMD firmware confirms the method is not needed: an Insyde-based
> > Ryzen 7640U platform reports start method 2 and its start _DSM merely
> > returns success, while the TPM works with only the direct CRB start.
> > 
> > Skip the ACPI start on AMD CPUs for MSFT0101 devices that report
> > ACPI_TPM2_START_METHOD. The decision is made once at probe time and
> > covers both crb_send() and crb_cancel().
> > 
> > Reported-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
> > Cc: Jarkko Sakkinen <jarkko@kernel.org>
> > Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> > ---
> >  drivers/char/tpm/tpm_crb.c | 24 ++++++++++++++++++++++++
> >  1 file changed, 24 insertions(+)
> > 
> > diff --git a/drivers/char/tpm/tpm_crb.c b/drivers/char/tpm/tpm_crb.c
> > index 46cd753c0cab3..6cb8dea3a2340 100644
> > --- a/drivers/char/tpm/tpm_crb.c
> > +++ b/drivers/char/tpm/tpm_crb.c
> > @@ -104,6 +104,7 @@ struct crb_priv {
> >  	u32 __iomem *pluton_reply_addr;
> >  	u8 ffa_flags;
> >  	u8 ffa_attributes;
> > +	bool skip_acpi_start;
> >  };
> >  
> >  struct tpm2_crb_smc {
> > @@ -395,11 +396,33 @@ static int crb_recv(struct tpm_chip *chip, u8 *buf, size_t count)
> >  	return expected;
> >  }
> >  
> > +/*
> > + * On AMD fTPMs (MSFT0101) the CRB start register is always written directly
> > + * by crb_send(), and the firmware's ACPI start method only polls that same
> > + * register for completion, which tpm_transmit() does anyway. Some firmware
> > + * additionally sleeps unconditionally in the method, costing ~500ms per
> > + * command. Don't call it there.
> > + */
> 
> Could be shorter. E.g., even if the last sentence did not exist, we
> still would get this. Trim this paragraph a bit overall, if by any means
> possible.
> 
> > +static bool crb_skip_acpi_start(struct crb_priv *priv)
> > +{
> > +#ifdef CONFIG_X86
> > +	return boot_cpu_data.x86_vendor == X86_VENDOR_AMD &&
> > +	       !strcmp(priv->hid, "MSFT0101") &&
> > +	       priv->sm == ACPI_TPM2_START_METHOD;
> > +#else
> > +	return false;
> > +#endif
> > +}
> > +
> >  static int crb_do_acpi_start(struct tpm_chip *chip)
> >  {
> > +	struct crb_priv *priv = dev_get_drvdata(&chip->dev);
> >  	union acpi_object *obj;
> >  	int rc;
> >  
> > +	if (priv->skip_acpi_start)
> > +		return 0;
> > +
> >  	obj = acpi_evaluate_dsm(chip->acpi_dev_handle,
> >  				&crb_acpi_start_guid,
> >  				CRB_ACPI_START_REVISION_ID,
> > @@ -872,6 +895,7 @@ static int crb_acpi_probe(struct platform_device *pdev)
> >  
> >  	priv->sm = sm;
> >  	priv->hid = acpi_device_hid(device);
> > +	priv->skip_acpi_start = crb_skip_acpi_start(priv);
> >  
> >  	rc = crb_map_io(dev, priv, buf);
> >  	if (rc)
> > -- 
> > 2.43.0
> > 
> 
> With a quick skim looks ok'ish. Just pre-approving in the sense that if
> this turns out to be a resolving fix, then sending this won't completely
> overturn the implementation.

Just for heads up: I will not include anything anymore for v7.5-rc1, the
only exception being very unlikely RCE bug fixes. This is definitely
post holiday season type of a glitch :-)

Br, Jarkko
