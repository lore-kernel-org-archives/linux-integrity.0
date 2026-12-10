Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796910161;
	b=fXzJMZtNGqqD7Gww0tRVPkMsJNA+khm7w1K4Dl8J6DAXCPKyjIw+k9zgeCFmiThdhvjh
	 U9tFGQxjIkFPTsRXn3sdwj/VMK1nVqNvtWgkb/PsRlb716LBSq7r7O3h0qAalDxIC4gio
	 FBF1klK2bt7CH4mZfTAnSPnxnrpxm0qHdRaAESMKYYXhohZMdwcNxpNUSsGnW02LRvk4P
	 9cffBVbakCyX8VlDlCu0lfC8Vl/V4S8UhMnJG2ZjMJqm6CJVkJFHfAWbZEwBwUAQWq2T7
	 lGluLtCMomnVsJu6K6Q6Db8whR+OAdJnLPtwa8STuGuBpZItrtKOCO1mu+jnkNrlWZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f/5H+/A4NtYBHCqHxc6hk83cXeTVRRiaUV7kGU1Ka4Q=;
	b=sQ0TlmshW2QImMOyLgOURUTUh/Bxf4z2kKVEsqHIhMnDK20ikb+xMG3MNm7ZhafZeyBz
	 IwtBjHq8V6day16+6cuoa14qqkW9m8MjHUoIyYlmtZ5pP6TxzWzT9aIwNGJkCztoD83qs
	 61xxCvZ6qP9UF064L3paGdGYmY3uAcUVeWvUYciG4kZkv8fUL0xzfQbUzUpLeqC3ZeD7e
	 8e3tCtkV0Ej4bFaZ0561CVQsomxWCp9YgAVceSV9O8m3KStI5KqVuyV250o3xAoSWqap2
	 20gDzpJ6rSM97uX8A0ZuQYDDLMTGX/xZJIc8UmHkxcykvDAIhfIGxh6kCEBVxd0OJUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEzWaF0a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA55606A31A
	for <linux-integrity@vger.kernel.org>; Thu, 10 Dec 2026 13:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEzWaF0a
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so2469805e9.0
        for <linux-integrity@vger.kernel.org>; Thu, 10 Dec 2026 05:42:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796910158; cv=none;
        d=google.com; s=arc-20260327;
        b=CWYWSpzIG3wSRdNXZUGKxyQSWiJ4WFUmu9BIKPWvpbxdf9/GY4VMsXkBAYYoZoMlXN
         8k05YWe8B8UFx/sqLq3MxzpaoD8lsFKKxH3eNxVPTXGjXH/lhIcaRFtfgQvcnUp+TYPS
         VBVh+qMM7YU6Oo9SMJKSnKa8of1ih56nnszOzyoOTDAZJgFXy8apnUoOBtfi26Npi+K7
         XmgCO8ZUNWkeLZiFvvV02A9LXX7Wbk6h5nggXMsb/+bpLaOoLjLayhlAm2UIYY4iwUcs
         GezlDEo5uPjwGnXyIeF6ngcCNLjStYCxw15WBISh0pAlbDT/Uj77trCV8nhnPHnUAwR4
         iCVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f/5H+/A4NtYBHCqHxc6hk83cXeTVRRiaUV7kGU1Ka4Q=;
        fh=uRkqkZ0Y4ukHSJVjzdiX5Z1HQuDxRLs7MrNTyEbId2E=;
        b=XuaCnCXyGLYtPZeYkrVGT7Bsu6BF4Kv5rQdFbQHZrDYO3hc4pklsws8TXxwvUuQ5Or
         rNwy1PAUcNGNO9EogNA71GZI7504Nv17FyIKjZhML1agkKT7dzkbiwwRu04Ztyp5BmJK
         6fezB9PrvNULvVWG7Svt13vD8XggcED7YkTADMZoQFmwe1dR2ozPI9xDPTwZPD8yPSe9
         0dfXUU18JFUET9DRBeXXmHggudCwzuVzXtpFSy1vl9M8DVQOH+/3KFQJUh0M0HogtWwt
         0bdcSgG4k0s33+wXQVulhFug5uDg16l5jYP54VKTZ1A/sy1W+V8lUI3R8waIRLmCRX4+
         f0Og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910158; x=1797514958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f/5H+/A4NtYBHCqHxc6hk83cXeTVRRiaUV7kGU1Ka4Q=;
        b=eEzWaF0a0c6/bAISjgchzt6JUJ8QvEQvcdkuhssuHZw1nD83ljDW15a2XNiLited1p
         HzwDMRWZZCOpzBqHtsGhV+oQ03Lqbvr4iWmqh7+jS6k+rFAu2p/4foR/gbJ5McaOhiVO
         +96KhYNnQoLSLRgaWiyt+RConrCk5B63IZLw9ANkzm2IoYyiNjWoIRg5CEgF8ayIdcz1
         8zSRLD4KpUlL14A7gvQLCSse9eX+hsVy3KyUuZ3SOmBVGnvndHwK43y4j1D1lV3AiZ51
         7zg5rUWnkvTxmuwM6nGQfBDhceFZTlLWoKIJ0M91YnHLdtVlB35sI78MQW6SJyNdpsdv
         0jpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910158; x=1797514958;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/5H+/A4NtYBHCqHxc6hk83cXeTVRRiaUV7kGU1Ka4Q=;
        b=Sc6378byWSz3kJw2lyCwUGZakeKciDDYEcWPRIZC/Zf0b0DehE4HjzjurYJgqYvrqj
         2kstLGbYkCEUAh5gCAb3JHPmyQJySL89FAfbXGh/0SObbec5cVaR6tzOakiwjEhFYFVw
         Pwneae7QWD7GACusgDEtgS19Aww5FXzZsIaGp2mWvesFzShnxZXP/BIVLxdnLK179NLY
         LGlmvjafEfDNfVgmRqx3VtyaquUvHlk7HZJkGSAPzFuzwRGL/HVbrlRuOb4EDxM2dagH
         ayF7g/+zJCPL8goGybYuw3VH4FfaT3v5aR5eWDZNy6RueVyv5VhsMNe7ZP7ooKsTsyzD
         RT1w==
X-Forwarded-Encrypted: i=1; AL+hErH7pmRN750iFTxN0xrCjq6YMEewXIPdoZaCuERwdmn5YTNP+1pdDPQtc30Bi/hA+2VIgOvzgrqPQYwhWhdjPhI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+REyophy0a3EvA/3NhZo1fl7RiSt9tn2kSEqBe5XbcwRujaZwa
	Zf9jMcCd56wUqdbu9jxkWSQmWxUPHaRdxXS/neiNuHp/ema52JNvaIUgIuNXUrcfMUUyD+NsPW6
	Dx09zIUXTaGcg3GhkbehuXF9oXjH9C8E=
X-Gm-Gg: AZFdTZdABUTdrW3ajiIQxJeVikf6VwhNyH9RaZq2at/8Vfi6xUSFPyzefvWcdnCCLw8
	a2TYPdJN7xTXvcCDZFUAgkkYhUsM8QRqqi/+uaC+wlLpWIgswrTxSciZJ2H8HfVO0PknzQt34ea
	0oaSzrjBLzZPyzGjqKOSpFes1B2WxQrlXEVC0vLchC8SliCPC5KyMKJoTQYSQIX0EEdZQSXhUhm
	7IYOWl34RsKjPuPDjOnMJWa0tf0afe/CbR/x0lfPTGsmG0rSZfcarCIp8vaTKTZaKQIS3sq71FW
	SuFVDtfvoD2ZZ3fVOaoZmAkNQ2OC7SDDM9j1Xc/AgGz1cDPYPHe/esnxo+xTituRHKVR7dfsvqi
	7fE0/R9ajl9Z2YamiVcZfOkhcOH8oxHhylyjXIQ==
X-Received: by 2002:a05:600c:5343:b0:4bb:7ad8:99f2 with SMTP id
 5b1f17b1804b1-4bc11e2c971mr57759515e9.0.1796910158314; Thu, 10 Dec 2026
 05:42:38 -0800 (PST)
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
 <CAPuGFs06O_3-6QFBh1saD__1zHLPvaK5KFoaoViR9aRo8gKJoA@mail.gmail.com>
 <7f177b4d-c06e-47fc-a074-0f1529694e38@amd.com> <CAPuGFs1uLUr-jX=8oWzo1Dxk-DRL8bGWuNDytQERx_-_tqELfQ@mail.gmail.com>
 <CAPuGFs08XHBtj3oWvyK_4awv6UDrhjenW+ALdcQinnGgQXp_qQ@mail.gmail.com>
In-Reply-To: <CAPuGFs08XHBtj3oWvyK_4awv6UDrhjenW+ALdcQinnGgQXp_qQ@mail.gmail.com>
From: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
Date: Thu, 10 Dec 2026 13:42:27 +0000
X-Gm-Features: Aa3M54r43JKioLIz_sXStlfTI0CiPDnVUKd3pPLWRkLqD9lSjy3rsxCu-9UtBhw
Message-ID: <CAPuGFs0KLjfxvF3QXO49efg4eA30=SAinPhJ-PqBE3Vscm8M7w@mail.gmail.com>
Subject: Re: [BUG] tpm_crb: 500 ms delay per TPM2 command on HP OMEN 15-en1xxx
 (board 88D1, BIOS F.30) due to broken ACPI STRT _DSM
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-integrity@vger.kernel.org, 
	Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mario,

I am writing to provide a quick update regarding the TPM 500ms delay
issue on my HP OMEN 15-en1xxx.

I have noticed that on recent kernel versions, this issue no longer
occurs, even without applying the DMI-quirk patch; it appears the
kernel now handles this by default. Could you please let me know if
the previous report was merged and if these fixes are now officially
available to all users in recent kernel releases?

Best regards,

Nasrollah

On Thu, Dec 10, 2026 at 1:36=E2=80=AFPM Nasrollah Hilmi
<nasrollah.hilmi@gmail.com> wrote:
>
> Here is a draft you can use for your email:
>
> Hi Mario,
>
> I am writing to provide a quick update regarding the TPM 500ms delay issu=
e on my HP OMEN 15-en1xxx.
>
> I have noticed that on recent kernel versions, this issue is no longer oc=
curring, even without applying the DMI-quirk patch; it appears the kernel n=
ow handles this by default. Could you please let me know if the previous re=
port was merged and if these fixes are now officially available to all user=
s in recent kernel releases?
>
> Best regards,
>
> Nasrollah
>
> On Tue, Dec 8, 2026, 08:02 Nasrollah Hilmi <nasrollah.hilmi@gmail.com> wr=
ote:
>>
>> Hi Mario,
>>
>>     Thanks for the follow-up and the DMI-quirk patch!
>>
>>     > 1) Check for latest BIOS and if you still have the bug.
>>
>>     Checked hp.com (and LVFS via fwupdmgr) and confirmed that BIOS F.30
>>     (10/21/2025) is already the latest version available for this laptop
>>     (HP OMEN Laptop 15-en1xxx, board 88D1, SKU 3B7M9EA#ABE). The bug is
>>     still present on F.30, so we do still need the quirk.
>>
>>     > 2) If you confirm you're on the latest version of the BIOS and sti=
ll
>>     > have the bug test the patch to confirm I got the quirk right.
>>
>>     I applied your updated patch on top of vanilla Linux 7.3.8
>>     (7.3.8-tpmtest2) and booted it with no ACPI SSDT override loaded
>>     (unmodified firmware ACPI tables). The DMI match (board_vendor=3D"HP=
",
>>     board_name=3D"88D1") triggers cleanly and completely eliminates the
>>     delay, with zero warnings or errors from tpm_crb_acpi:
>>
>>       - tpm_crb_acpi probe:       ~4.7 ms (0.8486s -> 0.8533s)
>>       - IMA boot aggregate:       12.2 ms (0.8888s -> 0.9010s)
>>       - 24x SHA-256 PCR reads (/sys/class/tpm/tpm0/pcr-sha256/*):
>>           Run 1 (cold):           31.7 ms (1.32 ms/PCR)
>>           Run 2 / Run 3:          24.0 ms (1.00 ms/PCR)
>>           All 24 PCRs valid and non-empty.
>>       - Userspace boot (graphical.target): 2.67 s
>>
>>     So we still need the patch -- please go ahead and submit it next cyc=
le.
>>     Thanks a lot for investigating this and putting the patch together!
>>
>>     Tested-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
>>
>>     Best regards,
>>     Nasrollah
>>
>> On Tue, Dec 8, 2026 at 3:22=E2=80=AFAM Mario Limonciello
>> <mario.limonciello@amd.com> wrote:
>> >
>> >
>> >
>> > On 12/7/26 17:22, Nasrollah Hilmi wrote:
>> > > Hi Mario,
>> > >
>> > > Thanks for the quick reply and debugging patch! Sorry for the slight
>> > > delay in getting back to you =E2=80=94 I got a bit carried away brag=
ging to my
>> > > friends about contributing to upstream Linux :)
>> > >
>> > >> Can you please open up a kernel bugzilla and attach full acpidump.
>> > >
>> > > Done =E2=80=94 I opened Bugzilla #222400 and attached the full unmod=
ified
>> > > acpidump (TPM enabled, without any local ACPI SSDT override):
>> > >
>> > >    https://bugzilla.kernel.org/show_bug.cgi?id=3D222400
>> > >
>> > > For completeness, the TPM2 table reports start_method =3D 2
>> > > (ACPI_TPM2_START_METHOD) and AMD fTPM firmware version 3.93.2.5
>> > > (TPM2_PT_FIRMWARE_VERSION_1=3D0x3005D, TPM2_PT_FIRMWARE_VERSION_2=3D=
0x20005).
>> > >
>> > >> Also; please have a try with this debugging patch.  I'm not sure we
>> > >> really want to do this, but it would be good to confirm your purpor=
ted
>> > >> root cause.
>> > >
>> > > I applied your patch on top of vanilla Linux 7.3.8 and booted it wit=
h
>> > > NO ACPI SSDT override loaded (`7.3.8-tpmtest`). It cleanly confirms =
the
>> > > root cause and eliminates the 500 ms/command delay completely, with =
zero
>> > > errors or warnings from `tpm_crb_acpi`:
>> > >
>> > >    - tpm_crb_acpi probe:       2018 ms -> ~10 ms (completed at 0.865=
s)
>> > >    - IMA boot aggregate (11x): 5566 ms -> 12.4 ms (0.9038s -> 0.9162=
s)
>> > >    - 24x SHA-256 PCR reads (/sys/class/tpm/tpm0/pcr-sha256/*):
>> > >        Before patch:          ~12168 ms (~507 ms/cmd)
>> > >        With ACPI SSDT hack:     45.8 ms (1.91 ms/cmd avg)
>> > >        With your patch:         30.9 ms (1.29 ms/cmd avg, min 0.95 m=
s,
>> > > max 7.93 ms)
>> > >
>> > > Userspace boot (`graphical.target`) finished in 2.68 s.
>> > >
>> > > Tested-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
>> > >
>> > > Best regards,
>> > > Nasrollah
>> >
>> > Thanks for checking.  The root cause seems to jive.  But the one thing
>> > I'll point out is that on AMD reference system on my side I checked an=
d
>> > I don't see this same sleep.  This seems to be an HP BIOS bug to me.
>> >
>> > Over-generalizing it to all AMD fTPM devices thus seems wrong.  Before
>> > we go much futher - have you already looked for a BIOS update from HP?
>> >
>> > Note: HP might not publish the BIOS update to LVFS for this system, an=
d
>> > thus you might be forced to apply it another method.
>> >
>> > If you're on the latest BIOS and this behavior continues I tend to thi=
nk
>> > we would be better off with an dmi_system_id table match somewhere unt=
il
>> > evidence were to show up otherwise.
>> >
>> > Attached an updated patch that matches your system.  Please do the
>> > following:
>> > 1) Check for latest BIOS and if you still have the bug.
>> > 2) If you confirm you're on the latest version of the BIOS and still
>> > have the bug test the patch to confirm I got the quirk right.
>> >
>> > If we still need the patch LMK and I'll send it next cycle.
>> >
>> > >
>> > > On Mon, Dec 7, 2026 at 10:29=E2=80=AFPM Jarkko Sakkinen <jarkko@kern=
el.org> wrote:
>> > >>
>> > >> On Mon, Dec 07, 2026 at 04:16:08PM -0600, Mario Limonciello wrote:
>> > >>>
>> > >>>
>> > >>> On 12/7/26 16:13, Jarkko Sakkinen wrote:
>> > >>>> On Mon, Dec 07, 2026 at 03:52:06PM -0600, Mario Limonciello wrote=
:
>> > >>>>>
>> > >>>>>
>> > >>>>> On 12/7/26 15:32, Nasrollah Hilmi wrote:
>> > >>>>>> Hello,
>> > >>>>>>
>> > >>>>>> I am reporting a firmware/driver interaction bug affecting the =
AMD fTPM
>> > >>>>>> on the HP OMEN Laptop 15-en1xxx (motherboard 88D1, AMI BIOS F.3=
0) across
>> > >>>>>> Linux distributions, where every single TPM 2.0 command incurs =
an
>> > >>>>>> unconditional ~506-508 ms delay on Linux (adding ~56 seconds to=
 boot and
>> > >>>>>> ~9 seconds to shutdown), while working normally on Windows.
>> > >>>>>>
>> > >>>>>> Hardware / System Info
>> > >>>>>> ----------------------
>> > >>>>>> - System Vendor:  HP
>> > >>>>>> - Product Name:   OMEN Laptop 15-en1xxx
>> > >>>>>> - Product Family: 103C_5335KV HP OMEN
>> > >>>>>> - Product SKU:    3B7M9EA#ABE
>> > >>>>>> - Board Vendor:   HP
>> > >>>>>> - Board Name:     88D1 (version 75.75)
>> > >>>>>> - BIOS Vendor:    AMI
>> > >>>>>> - BIOS Version:   F.30 (10/21/2025)
>> > >>>>>> - CPU:            AMD Ryzen 7 5800H with Radeon Graphics (famil=
y 0x19,
>> > >>>>>> model 0x50, stepping 0x0)
>> > >>>>>> - Kernel tested:  7.3.6-11-omarchy (also reproduced across mult=
iple
>> > >>>>>> other Linux distros/kernels)
>> > >>>>>> - ACPI TPM2:      ACPI: TPM2 0x00000000B69D5000 00004C (v04 HPQ=
OEM
>> > >>>>>> 88D1 00000001 HP 00000000)
>> > >>>>>> - ACPI Device:    \_SB_.TPM_ (_HID: MSFT0101, _UID: 1, driver: =
tpm_crb_acpi)
>> > >>>>>>
>> > >>>>>> Symptoms
>> > >>>>>> --------
>> > >>>>>> With fTPM enabled in BIOS, tpm_crb_acpi probes with no errors o=
r warnings
>> > >>>>>> (only the expected AMD hwrng quirk: `tpm_crb_acpi MSFT0101:00:
>> > >>>>>> Disabling hwrng`).
>> > >>>>>> However, every single TPM2 command (GetCapability, SelfTest, PC=
R_Read,
>> > >>>>>> PCR_Extend, NV_ReadPublic, FlushContext, etc.) takes ~506-508 m=
s:
>> > >>>>>>
>> > >>>>>>      - tpm_crb_acpi probe (4 cmds):             2.018 s  (~504 =
ms/cmd)
>> > >>>>>>      - IMA boot aggregate (11 cmds):            5.566 s  (~506 =
ms/cmd)
>> > >>>>>>      - systemd-pcrmachine + tpm2-setup-early:  20.213 s
>> > >>>>>>      - systemd-pcrproduct + tpm2-setup:        14.728 s
>> > >>>>>>      - systemd-pcrphase-sysinit (9 cmds):       4.565 s  (~507 =
ms/cmd)
>> > >>>>>>      - systemd-pcrphase (9 cmds):               4.564 s  (~507 =
ms/cmd)
>> > >>>>>>      - systemd-pcrlogin@1000 (8 cmds):          4.064 s  (~508 =
ms/cmd)
>> > >>>>>>      - Shutdown systemd-pcrphase (18 cmds):     9.127 s  (~507 =
ms/cmd)
>> > >>>>>>
>> > >>>>>> Total boot time exceeds 70 seconds (vs. ~3.6 s userspace boot w=
ithout
>> > >>>>>> the delay).
>> > >>>>>>
>> > >>>>>> Root Cause (Decompiled DSDT)
>> > >>>>>> ----------------------------
>> > >>>>>> Disassembling the HP DSDT (`HPQOEM 88D1`, rev 2) with `iasl -d`=
 reveals
>> > >>>>>> a firmware bug in `\_SB_.TPM_.STRT`, which is invoked by `\_SB_=
.TPM_._DSM`
>> > >>>>>> for TCG TPM 2.0 ACPI Start Method UUID `6bbf6cab-5463-4714-b7cd=
-f0203c0368d4`
>> > >>>>>> (`crb_acpi_start_guid`):
>> > >>>>>>
>> > >>>>>> 1. At root scope (line 143):
>> > >>>>>>           Name (FIRT, One)
>> > >>>>>>
>> > >>>>>> 2. Inside `\_SB_.TPM_.STRT` (lines 5935-5994):
>> > >>>>>>           Method (STRT, 3, Serialized)
>> > >>>>>>           {
>> > >>>>>>               If ((FIRT =3D=3D One))
>> > >>>>>>               {
>> > >>>>>>                   Sleep (0xFA)
>> > >>>>>>                   Sleep (0xFA)
>> > >>>>>>               }
>> > >>>>>>
>> > >>>>>>               OperationRegion (TPMR, SystemMemory, FTPM, 0x1000=
)
>> > >>>>>>               Field (TPMR, AnyAcc, NoLock, Preserve)
>> > >>>>>>               {
>> > >>>>>>                   Offset (0x04),
>> > >>>>>>                   FERR,   32,
>> > >>>>>>                   Offset (0x0C),
>> > >>>>>>                   BEGN,   32
>> > >>>>>>               }
>> > >>>>>>
>> > >>>>>>               Name (TIMR, Zero)
>> > >>>>>>               If ((ToInteger (Arg0) !=3D Zero)){}
>> > >>>>>>               Switch (ToInteger (Arg1))
>> > >>>>>>               {
>> > >>>>>>                   Case (Zero)
>> > >>>>>>                   {
>> > >>>>>>                       Return (Buffer (One) { 0x03 })
>> > >>>>>>                   }
>> > >>>>>>                   Case (One)
>> > >>>>>>                   {
>> > >>>>>>                       TIMR =3D Zero
>> > >>>>>>                       If ((AMDT =3D=3D One))
>> > >>>>>>                       {
>> > >>>>>>                           While (((BEGN =3D=3D One) && (TIMR < =
0x0200)))
>> > >>>>>>                           {
>> > >>>>>>                               If ((BEGN =3D=3D One))
>> > >>>>>>                               {
>> > >>>>>>                                   Sleep (One)
>> > >>>>>>                                   TIMR++
>> > >>>>>>                               }
>> > >>>>>>                           }
>> > >>>>>>                       }
>> > >>>>>>                       ...
>> > >>>>>>                       Return (Zero)
>> > >>>>>>                   }
>> > >>>>>>               }
>> > >>>>>>               Return (One)
>> > >>>>>>           }
>> > >>>>>>
>> > >>>>>> 3. Inside `SWAK` and `OWAK` (both called during `_WAK` on S3/S4=
 resume):
>> > >>>>>>           Method (SWAK, 1, NotSerialized) { FIRT =3D Zero; ... =
}
>> > >>>>>>           Method (OWAK, 1, Serialized)    { FIRT =3D One;  ... =
}
>> > >>>>>>
>> > >>>>>> Two firmware bugs combine here:
>> > >>>>>> - `STRT` sleeps `2 * 250 ms =3D 500 ms` whenever `FIRT =3D=3D O=
ne`, and NEVER
>> > >>>>>>      resets `FIRT =3D Zero`.
>> > >>>>>> - Even after S3/S4 suspend/resume, `_WAK` runs `SWAK` (`FIRT =
=3D Zero`)
>> > >>>>>>      followed by `WAK_ -> OWAK` (`FIRT =3D One`), leaving `FIRT=
` permanently
>> > >>>>>>      stuck at `One`.
>> > >>>>>>
>> > >>>>>> Because `crb_send()` in `drivers/char/tpm/tpm_crb.c` calls
>> > >>>>>> `crb_do_acpi_start()` on every TPM command when `priv->sm` is
>> > >>>>>> `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD` (8) or
>> > >>>>>> `ACPI_TPM2_START_METHOD` (2),
>> > >>>>>> every TPM2 command hits the unconditional 500 ms sleep (~506-50=
8 ms with
>> > >>>>>> timer slack).
>> > >>>>>>
>> > >>>>>> Note that in the `AMDT =3D=3D One` path of `STRT`, the ACPI Sta=
rt method
>> > >>>>>> does not even trigger command execution: `crb_send()` has alrea=
dy
>> > >>>>>> written `CRB_START_INVOKE` (1) to `ctrl_start` (`BEGN`), and `S=
TRT` only
>> > >>>>>> polls `BEGN` waiting for completion=E2=80=94which `tpm_transmit=
()` already does
>> > >>>>>> via `crb_status()`.
>> > >>>>>>
>> > >>>>>> Verification
>> > >>>>>> ------------
>> > >>>>>> Loading an initrd ACPI SSDT override that clears `\FIRT =3D Zer=
o` at early
>> > >>>>>> boot (and in `\_SB_.TPM_._PS0` on resume) completely eliminates=
 the
>> > >>>>>> delay:
>> > >>>>>>
>> > >>>>>>      Metric                                    Before     After
>> > >>>>>>      ----------------------------------------  ---------  -----=
---
>> > >>>>>>      tpm_crb_acpi probe                        2018 ms     ~10 =
ms
>> > >>>>>>      IMA boot aggregate (11 cmds)              5566 ms      17 =
ms
>> > >>>>>>      systemd-pcrmachine + tpm2-setup-early    20213 ms      83 =
ms
>> > >>>>>>      systemd-pcrproduct + tpm2-setup          14728 ms      59 =
ms
>> > >>>>>>      systemd-pcrphase-sysinit                  4565 ms      34 =
ms
>> > >>>>>>      systemd-pcrlogin@1000                     4064 ms      52 =
ms
>> > >>>>>>      24x /sys/class/tpm/tpm0/pcr-sha256/*    ~12168 ms     45.8=
 ms (1.91
>> > >>>>>> ms/cmd avg)
>> > >>>>>>
>> > >>>>>> Userspace boot time dropped from >50 s to 3.61 s with TPM 2.0 a=
ctive.
>> > >>>>>>
>> > >>>>>> Suggested Kernel Fix
>> > >>>>>> --------------------
>> > >>>>>> An initrd ACPI SSDT works as a local workaround, but is blocked=
 when
>> > >>>>>> UEFI Secure Boot kernel lockdown (`CONFIG_LOCK_DOWN_IN_EFI_SECU=
RE_BOOT`)
>> > >>>>>> is enabled.
>> > >>>>>>
>> > >>>>>> In `drivers/char/tpm/tpm_crb.c`, a DMI quirk (matching `DMI_SYS=
_VENDOR`
>> > >>>>>> "HP" and `DMI_BOARD_NAME` "88D1", or more generally checking wh=
ether
>> > >>>>>> skipping `crb_do_acpi_start()` is appropriate on affected AMD f=
TPM
>> > >>>>>> platforms reporting `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD=
`) that
>> > >>>>>> skips calling `crb_do_acpi_start()` in `crb_send()` =E2=80=94 w=
hile preserving
>> > >>>>>> `tpm_crb_has_idle()` behavior so `crb_cmd_ready`/`crb_go_idle` =
are not
>> > >>>>>> unexpectedly enabled =E2=80=94 would fix this permanently acros=
s all Linux
>> > >>>>>> distributions and under Secure Boot lockdown.
>> > >>>>>>
>> > >>>>>> I am happy to provide full `acpidump` / `TPM2` table dumps,
>> > >>>>>> `tpm2_getcap properties-fixed` output, or test any proposed ker=
nel patch
>> > >>>>>> on this hardware.
>> > >>>>>>
>> > >>>>>> Best regards,
>> > >>>>>> Nasrollah Hilmi
>> > >>>>>>
>> > >>>>>> TPM2 ACPI table (hex):
>> > >>>>>>     54 50 4d 32 4c 00 00 00 04 08 48 50 51 4f 45 4d
>> > >>>>>>     38 38 44 31 20 20 20 20 01 00 00 00 48 50 20 20
>> > >>>>>>     00 00 00 00 00 00 00 00 10 05 21 fd 00 00 00 00
>> > >>>>>>     02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>> > >>>>>>     00 00 01 00 00 c0 d1 b6 00 00 00 00
>> > >>>>>>
>> > >>>>>> tpm2_getcap properties-fixed:
>> > >>>>>> TPM2_PT_MANUFACTURER:
>> > >>>>>>      raw: 0x414D4400
>> > >>>>>> --
>> > >>>>>> TPM2_PT_VENDOR_STRING_1:
>> > >>>>>>      raw: 0x414D4400
>> > >>>>>> --
>> > >>>>>> TPM2_PT_VENDOR_STRING_2:
>> > >>>>>>      raw: 0x0
>> > >>>>>> --
>> > >>>>>> TPM2_PT_VENDOR_STRING_3:
>> > >>>>>>      raw: 0x0
>> > >>>>>> --
>> > >>>>>> TPM2_PT_VENDOR_STRING_4:
>> > >>>>>>      raw: 0x0
>> > >>>>>> --
>> > >>>>>> TPM2_PT_FIRMWARE_VERSION_1:
>> > >>>>>>      raw: 0x3005D
>> > >>>>>> TPM2_PT_FIRMWARE_VERSION_2:
>> > >>>>>>      raw: 0x20005
>> > >>>>>
>> > >>>>> Can you please open up a kernel bugzilla and attach full acpidum=
p.
>> > >>>>>
>> > >>>>> Also; please have a try with this debugging patch.  I'm not sure=
 we really
>> > >>>>> want to do this, but it would be good to confirm your purported =
root cause.
>> > >>>>>
>> > >>>>> Thanks,
>> > >>>>
>> > >>>>>   From a974176207c04c060035de1fdc8df34728d705fb Mon Sep 17 00:00=
:00 2001
>> > >>>>> From: Mario Limonciello <mario.limonciello@amd.com>
>> > >>>>> Date: Mon, 7 Dec 2026 15:49:41 -0600
>> > >>>>> Subject: [PATCH] tpm_crb: Skip the redundant ACPI start method o=
n AMD fTPMs
>> > >>>>>
>> > >>>>> For MSFT0101 devices crb_send() already writes CRB_START_INVOKE =
to
>> > >>>>> ctrl_start itself, and then additionally evaluates the ACPI star=
t _DSM
>> > >>>>> when the TPM2 table advertises ACPI_TPM2_START_METHOD. On AMD fT=
PMs the
>> > >>>>> firmware's start method does not trigger anything; it at most po=
lls the
>> > >>>>> same ctrl_start register that tpm_transmit() already polls for
>> > >>>>> completion.
>> > >>>>>
>> > >>>>> Some firmware makes that call expensive. On an HP OMEN 15-en1xxx
>> > >>>>> (board 88D1, BIOS F.30) the method sleeps 2 x 250ms whenever a g=
lobal
>> > >>>>> flag is set, which is never cleared, so every TPM command takes =
about
>> > >>>>> 500ms. A boot issues dozens of commands, adding roughly a minute=
 to
>> > >>>>> boot and several seconds to shutdown. Overriding the table with =
an
>> > >>>>> SSDT is not an option with Secure Boot lockdown.
>> > >>>>>
>> > >>>>> Other AMD firmware confirms the method is not needed: an Insyde-=
based
>> > >>>>> Ryzen 7640U platform reports start method 2 and its start _DSM m=
erely
>> > >>>>> returns success, while the TPM works with only the direct CRB st=
art.
>> > >>>>>
>> > >>>>> Skip the ACPI start on AMD CPUs for MSFT0101 devices that report
>> > >>>>> ACPI_TPM2_START_METHOD. The decision is made once at probe time =
and
>> > >>>>> covers both crb_send() and crb_cancel().
>> > >>>>>
>> > >>>>> Reported-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
>> > >>>>> Cc: Jarkko Sakkinen <jarkko@kernel.org>
>> > >>>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>> > >>>>> ---
>> > >>>>>    drivers/char/tpm/tpm_crb.c | 24 ++++++++++++++++++++++++
>> > >>>>>    1 file changed, 24 insertions(+)
>> > >>>>>
>> > >>>>> diff --git a/drivers/char/tpm/tpm_crb.c b/drivers/char/tpm/tpm_c=
rb.c
>> > >>>>> index 46cd753c0cab3..6cb8dea3a2340 100644
>> > >>>>> --- a/drivers/char/tpm/tpm_crb.c
>> > >>>>> +++ b/drivers/char/tpm/tpm_crb.c
>> > >>>>> @@ -104,6 +104,7 @@ struct crb_priv {
>> > >>>>>            u32 __iomem *pluton_reply_addr;
>> > >>>>>            u8 ffa_flags;
>> > >>>>>            u8 ffa_attributes;
>> > >>>>> + bool skip_acpi_start;
>> > >>>>>    };
>> > >>>>>    struct tpm2_crb_smc {
>> > >>>>> @@ -395,11 +396,33 @@ static int crb_recv(struct tpm_chip *chip,=
 u8 *buf, size_t count)
>> > >>>>>            return expected;
>> > >>>>>    }
>> > >>>>> +/*
>> > >>>>> + * On AMD fTPMs (MSFT0101) the CRB start register is always wri=
tten directly
>> > >>>>> + * by crb_send(), and the firmware's ACPI start method only pol=
ls that same
>> > >>>>> + * register for completion, which tpm_transmit() does anyway. S=
ome firmware
>> > >>>>> + * additionally sleeps unconditionally in the method, costing ~=
500ms per
>> > >>>>> + * command. Don't call it there.
>> > >>>>> + */
>> > >>>>
>> > >>>> Could be shorter. E.g., even if the last sentence did not exist, =
we
>> > >>>> still would get this. Trim this paragraph a bit overall, if by an=
y means
>> > >>>> possible.
>> > >>>>
>> > >>>>> +static bool crb_skip_acpi_start(struct crb_priv *priv)
>> > >>>>> +{
>> > >>>>> +#ifdef CONFIG_X86
>> > >>>>> + return boot_cpu_data.x86_vendor =3D=3D X86_VENDOR_AMD &&
>> > >>>>> +        !strcmp(priv->hid, "MSFT0101") &&
>> > >>>>> +        priv->sm =3D=3D ACPI_TPM2_START_METHOD;
>> > >>>>> +#else
>> > >>>>> + return false;
>> > >>>>> +#endif
>> > >>>>> +}
>> > >>>>> +
>> > >>>>>    static int crb_do_acpi_start(struct tpm_chip *chip)
>> > >>>>>    {
>> > >>>>> + struct crb_priv *priv =3D dev_get_drvdata(&chip->dev);
>> > >>>>>            union acpi_object *obj;
>> > >>>>>            int rc;
>> > >>>>> + if (priv->skip_acpi_start)
>> > >>>>> +         return 0;
>> > >>>>> +
>> > >>>>>            obj =3D acpi_evaluate_dsm(chip->acpi_dev_handle,
>> > >>>>>                                    &crb_acpi_start_guid,
>> > >>>>>                                    CRB_ACPI_START_REVISION_ID,
>> > >>>>> @@ -872,6 +895,7 @@ static int crb_acpi_probe(struct platform_de=
vice *pdev)
>> > >>>>>            priv->sm =3D sm;
>> > >>>>>            priv->hid =3D acpi_device_hid(device);
>> > >>>>> + priv->skip_acpi_start =3D crb_skip_acpi_start(priv);
>> > >>>>>            rc =3D crb_map_io(dev, priv, buf);
>> > >>>>>            if (rc)
>> > >>>>> --
>> > >>>>> 2.43.0
>> > >>>>>
>> > >>>>
>> > >>>> With a quick skim looks ok'ish. Just pre-approving in the sense t=
hat if
>> > >>>> this turns out to be a resolving fix, then sending this won't com=
pletely
>> > >>>> overturn the implementation.
>> > >>>>
>> > >>>
>> > >>> Thanks, yeah I didn't want to fight with the LLM too much on comme=
ntary
>> > >>> detail while we're in a debugging phase.  The commit text is also =
quite
>> > >>> heavy.
>> > >>>
>> > >>> If we do go forward with this approach I'll trim it all up.
>> > >>
>> > >> Yeah that type of negation made me figure out the source. That's wh=
y I
>> > >> thought it is better to give "this is ok" stamp ;-)
>> > >>
>> > >> Everytime I've ended up using similar negation just by coincident, =
the
>> > >> "fooler's syndrome" haunts me the whole day. This year feels living
>> > >> in some kind of Claude haiku dystopia...
>> > >>
>> > >> Br, Jarkko
