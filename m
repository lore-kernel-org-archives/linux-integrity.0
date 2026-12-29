Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798563460;
	b=pGrbF+T4mXX8xEMWu3mhXiAo6oOcHCehKdzX38Lr1R281vrxkO6xrVDszLPrtJhIYxBI
	 fM65RQsFb69zmSmGBq48fn210d1UXo/te7ofYB48y37OLJ+1jGFE7ay/Kmuq/kI81GI+W
	 OvOnphit83S4llqPjMBcaAoGGnGzkAOiUlGAkghupTXipoL2EktunnXgoJyl8YvQR0gjL
	 5z4ASyrYa20JsCgxFNCDgeOMUMDlgvdr3J6SnKLvPNGLQCHxRpESrBI/gLMtczY7ISuNS
	 oLnD1/LfsvvaAyDf4qZtPVI1E+os7HP8fCbaxbjULY7fISxweOxufH2o4+1vmse440g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
	b=cLubsr3hF/yxTKoLap79k7BvpANtL+pA7HodgOHa+aFs1lLLmJpLb2Ig0tmUDv3P8k8s
	 giaFfI3MVF+ZDR1Ph1WCbi8OC1CBv0yJ4R66cNK2nYyrtZCStDARK0cbW5A6jgNbthSWn
	 EPatBrlIckppqyOt86bw4c7C/NPCeNwju04ObINVhWIMv0LRbnF55OSZ4q2pKCQbNZp+O
	 zW61bf6/vujsk5jbMiJI6ORtQPlWXLyRG5EnfxiUNIYMoeC00IFrOKfz2pVQkn/VdOkAV
	 aLGQ2pn1isXeaQ50GFj8XUrcYjCmVD3A9pZWbEB+FsyCUlF0J8IS3bBKtCbAgNYLiBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ks+rCq4Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F578606A68F
	for <linux-integrity@vger.kernel.org>; Tue, 29 Dec 2026 16:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F578606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ks+rCq4Q
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b921bd4c31so52862387b3.2
        for <linux-integrity@vger.kernel.org>; Tue, 29 Dec 2026 08:57:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798563459; cv=none;
        d=google.com; s=arc-20260327;
        b=TZASR6sxa4+k5VfmlL/cVwvntMz+VlXQxs/E/NCS7zXbSDa/VFyAPN8mzPQ3fIRIv6
         kAghY85rVfQoMosmMJT53qPke+g8VVjgFq3DFYYdDqu4x3t6VZkmRpH+Mii4+hQItOkH
         p80sg6AHWKAp8jkr+nCd9lXfvtRvRsO6wQTwjotcEp2pcEdZncXxzKz2hr6+k2IZFr3J
         AvxTHrzYBybsKRi2N7zbMFALN6h/2z0u7FKAKqhky7QJ0QvdqlXcbHedPXNZfow0MI80
         7NB6Tx+JO2Mjk97H+by4Fq5pJmBHyMbql07F0buRGIvP+0A8hRBxQ4MsVHq2WznWOL55
         dxeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
        fh=73ytAViqhvEHdRmKBOkg67oSpb4pF/oVYKeNwnmtvyA=;
        b=auQdTdpLOfvMXfu1GFBF5sxPUPbmPDjpUhvLtrlYuPLyz2P0yPskK3226YXTcO96qf
         rsidqDhrlbxhzPp8Bmq5+NEvZrdJJ0kUKCtBbBbedPDbZcy/Lm+aY84BwHY+BFFmWK3p
         0CZqiC7jIL/PhMblKIebmqCKjfNHq9Ygk3DTKCaP3FPjHXOmTf28B//yz9GPXWZIKX8n
         t3fS1tN/Z2tnCApAETdW3hzeHL3awiw2+YFGb+D+ys1RqoGx9bccXNknZ7pg227n/HK1
         YLRfOUuLLB32xVEkWwF1Y8ErzCzqxhDagkyJb6MhBrqjEMR0xB1Awvkp4jx/uVaQoFJW
         5/kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563459; x=1799168259; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
        b=ks+rCq4QEwoSDz3zjRnfoBBU3aGgc6L/nnTEQ1zXD2aarA4uL+9MTiHZd26ahqvLEi
         uY/OafZ0w+wzv5sZfwLU3OHouiQC8tyBKXlQrq6Q7s4sWvhHWJqVdfBI7VKOitU5V34A
         Y2gB8+7lNW2rPDalSgXUJ7IywOxieszjHjvIEf59+h+MsVALXUo3iXk5fNB3sYfuDiek
         CXwZUCu3qdm9rhIC1YLvG+CvQx28DvklqaJl7v17Cqhvj6TxXv8I3zG2fXUhbeUvcp+K
         OYMLv3KSTunwSLC961DSICMdDLDbZB9YcwPSSi4uCrQ6D417ySbJTdg1H3XdEl0JsYYg
         cmDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563459; x=1799168259;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
        b=BvyK2lygSTsRB1OiYJAGHXAjVadaWG1FakGay+8pP2YeDBuRIZgaFkp41JIms30MMi
         KLYxRjt6n07D3Iq4iSFyRKf9P6Ci+H601emZEXFRoBjnb/SmJFJ6CRDiiCZG1MvDuIqj
         1ZEyiVDEce6e9QZmMwFVOozayg+L5rxdIJBv0m77go3vD3pBLZoBfkEft2F78hWcu4L1
         E+PFzLIQ+h1FQGuTbEdt5G34PVYylIKyxryM9YgFCWeDotPhLeZVdS9UfJ009VbriHAh
         EgwYXhDC6ITy1lFaJtq6+L66MRbEDrNl5WHgJju0louHP2RfFx2WVU4AQXLwHqmiJ4Pg
         Yh4Q==
X-Forwarded-Encrypted: i=1; AL+hErGXACyBnyjgBaWs9DaQQj9ru340ung+BJD/d4LnvWvwTt1FGgYy/1zUcsJbMnZXu2CvBoIil0GiU0oNMXtG/VA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3ptX6ypZJzIZPuOOFJWWUK/jXsfCY4XLY+FBR7ufagVGJnF1/
	l+oEJbwwh7RYis/ruYKrf8x4kyTG976q1bz0cd9j9EhzV5hYMJIRJ8F4yteenoX5RWCcbt9fB7j
	6aTkuqFsAIUxrhg1kiiE6Y0sOxtPd2M0=
X-Gm-Gg: AZFdTZchPiCdP2kye1rYSesd+Xpk9MAVpmRj9u8gzAvYgnorxHrsteteRgAR5vB76c1
	lqHJoPhCBSXNNHXzl9l/HDR40OwdPkuiR1Yem+gmdaz3Uk/max3K6rLBUHU7I7nwFxht6lku55w
	wLNNWa9O/6lddX2e+SkOyGG95YIuqBDQy0DJJSe8TP61hLrqEBLY2qFAMUSenI7flHjlFGQImBx
	jeAt1a1u6hgzeqyBSeKcT0A3zFx8Rh7VL+vIdJzFnpFXh5QA0QaDTntJYSxFvg4PqnF0yhIaLtB
	Sk1WoxFzAEAsM0XglRrJU4C2Hs8DM1Z9813LFCYN/zGvivtMcSMDjPcoe4NjYR7k1B2MwBnuDQj
	Qrpd+gDhAy0YUel7Mvys71QsRCaTQLjpQTKatVr/RcKxiIHjAZnZ8d+yGSBigJckryBHMBRFpQ1
	T8PPQ787Quj/Ehpf8=
X-Received: by 2002:a05:690e:190d:b0:67b:f935:8639 with SMTP id
 956f58d0204a3-6820eb71ab0mr8395052d50.63.1798563459063; Tue, 29 Dec 2026
 08:57:39 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228174911.1571684-3-bestswngs@gmail.com> <azPNKQGfRZ9D6_0T@kernel.org>
In-Reply-To: <azPNKQGfRZ9D6_0T@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 30 Dec 2026 00:57:02 +0800
X-Gm-Features: Aa3M54q6MGc5TKl35AGj3gjNTAzUrLggjFZQ__JEvgw-hMB2pkXExoAtsN-Lpso
Message-ID: <CANgPUi0BDDOhREfR5MM-giPCOvpQMF826qsHoDAnuKyn4jYprA@mail.gmail.com>
Subject: Re: [PATCH v2] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Peter Huewe <peterhuewe@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, linux-integrity@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, co+f1852cd9e7afa305@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:09=E2=80=AFPM Jarkko Sakkinen <jarkko@kernel.org=
> wrote:
>
> On Mon, Dec 28, 2026 at 09:49:13AM -0800, Weiming Shi wrote:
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
> >
> > Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
> > registering the CRQ, which also avoids resetting crq_q->index after an
> > early interrupt advances it.
> >
> > This change was developed with assistance from an LLM.
>
> What should I make out of this comment and/or take it into account?
>
> You did not read the code?
>
> Br, Jarkko
> >
> > Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to suppor=
t IBM vTPM")
> > Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+f1852cd9e7afa305@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > ---
> > Changes in v2:
> > - Trim the backtrace in the commit message down to ibmvtpm_interrupt()
> >   as suggested by Jarkko.
> >
> > v1: https://lore.kernel.org/r/20261217184504.3315792-3-bestswngs@gmail.=
com
> >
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

Hi Jarkko,

I did read the code, and reproduced and tested the fix in QEMU.

Because Documentation/process/generated-content.rst asks to disclose
tool assistance, I added that note: an LLM helped spot the init-order
bug and draft the changelog.

Let me know if you prefer I reword or drop that line in v3.

Thanks,
Weiming
