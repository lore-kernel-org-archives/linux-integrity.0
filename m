Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798479859;
	b=CsS+sybvLKgKuUS3LqRWgb6920Vv/6gwUzGB3FRyHgzDoo5epJg0KHoOzf6jL+O+HHzm
	 pdZ3eFW09Bsry6XK6PXJke70fkhlkOHKY16DxPDIlwvkjYuYCmT00v5m7ePtFAS9UN7rD
	 T+lL8xTfXr2p31i5K89l/hyiP82A8Ft7iZAJD7RRNzj9Tfy951SQZINl+YZn2SK25k2dk
	 did6+ByBK0svqt1Ckxa4KpSABeVPZmCxQUbFhdSgXE4eEOxr5Jj80IApxLiFa5Ab33J+9
	 GLbpIScP0WuDfgvhvmszu+UjYsWXz4szeWwkH4vFIdwQiLdBGIVlYFYWlV6orUoYuLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
	b=nL2ANXdgljwMrJgT5SK/lz/ZgZ3rRF7w8K9kOONMHnN39B8t4gDGlezECQoJ+IIRLVwX
	 hTE2pQgUpWrcPfC8gi+d67zmzKPwBo4EjMeo12pxxN2qwwMFoN1aW5wj5G9jVaXSBbikT
	 k5/eeSHv4HNRg/9ByeY9mWrQPq6LgzV8g7njNKZ4Eq3nOAdNJtXTOlA0+aKvU2zoaBBCP
	 iD+8E3OYjuWKGWt6hl9hBB4TZ52HsKN1C0iook73eA/LbPvshFXhVRfcNfBSQzp5Y2rDw
	 q9K446zlpGZ9bf180QS9Xk8xnHT/QMbkQGmxmM+r+COPfyXobipDKIzt2V7O00y2Hxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gb/blMYc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26299606A683
	for <linux-integrity@vger.kernel.org>; Mon, 28 Dec 2026 17:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26299606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gb/blMYc
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b90daf44d5so51478407b3.2
        for <linux-integrity@vger.kernel.org>; Mon, 28 Dec 2026 09:44:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798479857; cv=none;
        d=google.com; s=arc-20260327;
        b=EjSo2o3Au5qA4Crv0Qone+xbEO1ZH6nx3Emp4zQ0SjQKgqj0r2RdIATyWF4xz9Cs30
         ShRhnJuYaWVuqgYEz/znyw6owuDTwrudFGQQ9PqkNywmCoRKPly8FMF7jtRl3jYaTgDL
         g8zSelVmCMqZhgp1NJ6IE2suA9n9Ogpm7qhF938RHvuil+mRclaIe34LO8DDmKBP7arI
         rdFWUp5I7cHVn5ql52QH4jrS5q+vzMdpBZhyYaZXg1kFyObBUoHeT8UlhCaSxe8CiNAC
         dPvXuhLbc633gu09W8MS8s6Nci+w50rKVHFm9kVeuovHZ3HkNyLxWLTSQzRlwswo1PlP
         YSkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
        fh=Q24NH4Qz2Umcl2FxGhTKABXdcdA/Nrt1ZcbAtFNmX1o=;
        b=htXI5qGNtuvWLJI3gDOrMLC0xAASbr29J2rHFdBO0JIJBPbHPA2NaaPwNv/vZv4J69
         Wg4Js53udcq9KTL2C6yHQFpMF4/5Mzrxwen6q+IUWJUDQ6u8A5+baZESS/L+lBd+vDHk
         kynnhlWB6MnQuL3y15bE2eDDrvuLBm1ImvaLEgU1J+Owuc7hmmuHT/CBh7K8k/wBL4nr
         TrzSe335ZOOCBssx/osJ2/pK/t9uGjv0siQCjurW0TB4i9XfUSZW5gYHJrWNumU9PcJY
         4lo9Ctx/Y0dXqnAIIC5KQbTudeTDidOFMVZiJqP96iBzCHmn9BXLkoh2nWBEdjviCJde
         gfrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479857; x=1799084657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
        b=gb/blMYc4RuYbMXl98okdEZR1TYjyyrh6N3WeHracZNpJDY4AKv66TlWTmOebEAANi
         0+zwi1kRdP8VwuLv9FCq8DB4T+LypNe21j7/yZEHj3XHOvokNFhbwTZP4QBZ7Fhx5G3t
         NEJp7Kb+fsARtLA8RTndp01sRpLsE2B4WxwWj3YgWYwEmv34bkyGyUiZnsPWM6rXZCzH
         7P1F5+Hs0Mpil89oRK1iDmTG/yi/W2tv9vJkE7Dq5fPjECcgvQuOiZGnaITtCUHKpUUu
         2rEBDlzJXwTOwTUn/L9XIIknfX7+dg6qXpgGyUQaBdQdh5rhKGxC/UNB09wkpwE/W+J5
         7azQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479857; x=1799084657;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
        b=GBUcccgYlALQ/fYmvo0fAS1AnOZfFklmXu+fdaO+a+5NfBIOQv2V4z5fRSIfmt8v3/
         jZygZQ9SXYvD7uV1112aalqb6S7rUjqyJRnm/CcKGd/O58vFf0dC9Kb6Z30au720ZwAN
         66j8StgZaqOy5n+eixg7LwrSgpUASN0VvqbfCu7SlGWMynoNGnIFb398kVxR3hiMvsdz
         ZVgDCuZjLfZoJ6vNhnUYIk5oIAPkfuOyoTTFBWC/3Ku4veTciDZKItrsRlYF9mmT7O7M
         H30EwEvGYYOoH1Mkl21t0YToRwd+ycnAPHD09k2l2K4fAMZYwia7P7wO6fKLgUlxhcTX
         5cIA==
X-Forwarded-Encrypted: i=1; AL+hErGLA3UKqhJk3Z842NqYJQlAQrhrYv5obGICnsoTfQuIRAO+3ia5OWmDC1Atv3XJ4wOAwvhrwGgFoya+E3LWFy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAum2Vp/b5bEg4J1WH8zKpYFzIOccDOoUN2d5wnQvu1Tcw8PiY
	Mo9jdLUndJ2gLn8VeiJlhDb9nNi13s+h34lPaaAg8OeNUuraRDMjtwWFaA+GyM8Mq6YGT1l/aho
	fgJ8pxSUiMJnKCgLY6zmi84IXaoxNYuc=
X-Gm-Gg: AZFdTZeveOlbvJd0blX9/ZOivBlRI5HtEj+97cSB1b1awhE4jvaitXzI9EngQELnzv7
	6uBOkkFNpPFIsg5g9Xs8jY3QgkbX88Fl2Zb5rptPG86jfwtmjCZb12agr/5oXeV8G/K2plF6Kxi
	y+HbT6jW4DCXfQtCr2g46S5/OhNBVP/6owwWBSA27u9vtWeQ33a1cb0Gh9ecpoVdhMM27QGzvpw
	8LrJHwYaaulRKWXfjXEA1ADn8/xXOCEPwd5SHccHZnH+StklknDDttlPjY76eKk3HU8BNwW4rnU
	ddUNRDD9sQowH/5X3XCrXYNHtFl+3lsG9nhMucrVXWI9y1xcDFOO795ob0cjBLrxrsr/hACqjOb
	xo6W8+GGkyIe2inD9JZZ1S6P+V0ixQYq2wGOF3jWlyMxZ0QvoskkAVzpy97B0qRS/MSGvefoDix
	f9bDAWxghZ1SxkywQ=
X-Received: by 2002:a05:690c:c511:b0:8b9:3d8c:bc07 with SMTP id
 00721157ae682-8b93d8cbd1amr44397957b3.8.1798479856866; Mon, 28 Dec 2026
 09:44:16 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217184504.3315792-3-bestswngs@gmail.com> <ayrdK_V5BGsc-SIc@kernel.org>
In-Reply-To: <ayrdK_V5BGsc-SIc@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 29 Dec 2026 01:43:39 +0800
X-Gm-Features: Aa3M54oGiPwYhZ_QmcCYR7fcw-whFeIXKpDpJZ06zJu96K3d3d7d1zLHDaGVeG4
Message-ID: <CANgPUi3oqeszj2o6E49E6nxWPTtrU4222yX2Kfa=QFc92_dzBA@mail.gmail.com>
Subject: Re: [PATCH] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Peter Huewe <peterhuewe@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, linux-integrity@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, co+f1852cd9e7afa305@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 4:27=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Thu, Dec 17, 2026 at 10:45:06AM -0800, Weiming Shi wrote:
> > tpm_ibmvtpm_probe() registers the CRQ, installs ibmvtpm_interrupt(), an=
d
> > calls vio_enable_interrupts() before initializing ibmvtpm->wq. A
> > VTPM_TPM_COMMAND_RES entry arriving in that window (such as a stale
> > completion after ibmvtpm_reset_crq() re-registers the queue across
> > kexec) makes ibmvtpm_crq_process() wake the zeroed waitqueue:
> >
> >   BUG: Kernel NULL pointer dereference on read at 0x00000000
> >   Oops: Kernel access of bad area, sig: 11 [#1]
> >   NIP: __wake_up (kernel/sched/wait.c:106 kernel/sched/wait.c:132 kerne=
l/sched/wait.c:153)
> >   Call Trace:
> >    ibmvtpm_interrupt (drivers/char/tpm/tpm_ibmvtpm.c:551 drivers/char/t=
pm/tpm_ibmvtpm.c:579)
>
> I guess this would be enough, or?
>
> >    __handle_irq_event_percpu (kernel/irq/handle.c:209)
> >    handle_irq_event (kernel/irq/handle.c:246 kernel/irq/handle.c:263)
> >    handle_fasteoi_irq (kernel/irq/chip.c:768)
> >    generic_handle_irq (include/linux/irqdesc.h:188 kernel/irq/irqdesc.c=
:687 kernel/irq/irqdesc.c:702)
> >    __do_irq (arch/powerpc/kernel/irq.c:259)
> >    do_IRQ (arch/powerpc/kernel/irq.c:269 arch/powerpc/kernel/irq.c:308 =
arch/powerpc/kernel/irq.c:315 arch/powerpc/kernel/irq.c:313)
> >    hardware_interrupt_common_virt (arch/powerpc/kernel/exceptions-64s.S=
:1652)
> >    ---- interrupt: 500 at plpar_hcall_norets (arch/powerpc/platforms/ps=
eries/hvCall.S:126)
> >    LR: vio_enable_interrupts (arch/powerpc/platforms/pseries/vio.c:1712=
)
> >    tpm_ibmvtpm_probe (drivers/char/tpm/tpm_ibmvtpm.c:655)
> >    vio_bus_probe (arch/powerpc/platforms/pseries/vio.c:1240)
> >    really_probe (drivers/base/dd.c:707)
> >    __driver_probe_device (drivers/base/dd.c:869)
> >    device_driver_attach (drivers/base/dd.c:1211)
> >    bind_store (drivers/base/bus.c:267)
> >    drv_attr_store (drivers/base/bus.c:125)
> >    sysfs_kf_write (fs/sysfs/file.c:145)
> >    kernfs_fop_write_iter (fs/kernfs/file.c:351)
> >    vfs_write (fs/read_write.c:575 fs/read_write.c:667)
> >    ksys_write (fs/read_write.c:719)
> >    system_call_exception (arch/powerpc/kernel/syscall.c:42)
> >    system_call_common (arch/powerpc/kernel/interrupt_64.S:289)
> >   Kernel panic - not syncing: Aiee, killing interrupt handler!
> >
> > Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
> > registering the CRQ, which also avoids resetting crq_q->index after an
> > early interrupt advances it.
> >
> > This change was developed with assistance from an LLM.
> >
> > Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to suppor=
t IBM vTPM")
> > Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
> > Reported-by: <co+f1852cd9e7afa305@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > Cc: stable@vger.kernel.org
> > ---
> >  drivers/char/tpm/tpm_ibmvtpm.c | 6 ++----
> >  1 file changed, 2 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmv=
tpm.c
> > index 51c7e2add3d2..08efc48a5a5c 100644
> > --- a/drivers/char/tpm/tpm_ibmvtpm.c
> > +++ b/drivers/char/tpm/tpm_ibmvtpm.c
> > @@ -625,7 +625,9 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_de=
v,
> >       }
> >
> >       crq_q->num_entry =3D CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
> > +     crq_q->index =3D 0;
> >       init_waitqueue_head(&crq_q->wq);
> > +     init_waitqueue_head(&ibmvtpm->wq);
> >       ibmvtpm->crq_dma_handle =3D dma_map_single(dev, crq_q->crq_addr,
> >                                                CRQ_RES_BUF_SIZE,
> >                                                DMA_BIDIRECTIONAL);
> > @@ -658,10 +660,6 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_d=
ev,
> >               goto init_irq_cleanup;
> >       }
> >
> > -     init_waitqueue_head(&ibmvtpm->wq);
> > -
> > -     crq_q->index =3D 0;
> > -
> >       dev_set_drvdata(&chip->dev, ibmvtpm);
> >
> >       spin_lock_init(&ibmvtpm->rtce_lock);
> >
> > base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> > --
> > 2.56.1
> >
>
> Br, Jarkko"

Hi Jarkko,

It looks good and should be enough.
Sorry, too late. I'll send v2.

Best regards,
Weiming Shi
