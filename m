Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798585171;
	b=i3NecLtKK8DVu8YLkSsYzwKFmDF+zpLf24v1xSEDDfl/gb9dD43mzmzxyLaWaUe+if1+
	 msEx0a3+1BIl7nPzREOuJEAFxSxwd3vASKOwxgvE4aKOWm9kTSO5q4QA2L8sPb7e3pC9d
	 rKljhZhutlXGBaenvxDLtJNjBhebm00iOfTVzoyVJttJe+cVdBsSUxrj0UOQPYkvnCS3+
	 KxLGfLzLCiGwGSsG3vHjJ39w/pNmLCpOZ7akvDSUhdN4jm0cMEQi8yUwq+EHIG4jxggIs
	 YfKqzxU2dnJWplIm1DFxdP79qK0LRXo26JqYN1JkUkcAkf1o7PLsUMm2P5VDo1ywMeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XGgei0Pu57/xdxZ037Jw3LQX/ceNCpKgoXwwF3dUsmc=;
	b=UX7a0u9wfTkH/RNqbzRZAnb+Cwr707yPmSpx47bUlavmX/dhiAwFKZ48eChnrLHFMeTt
	 w3g+RjYFjhfVZm/cGMYlq4EYRk2mXvyrZqT3mLjgVfSY4uPf7P6FINFW4vxkhUgRLjTXG
	 i2I4dX+oE9m5wPqsy+XtD8FE0Re1NlQQ4y77uZaz9xbi59s8XTlw4jutbbIBksjx5LYx3
	 FTKai9e4HaVHgQotXzA/niIc7/SFRm9p3y+wygVyU/ThrJ8WZIVl3MPEIP8urCLPC7K7B
	 0811Tm9QOZPivQ8ErHv0k/4t9cTdn36LvE7lMU88tw2bQZEC0qD80EpR04BmtgixxJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+tu1QM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0AD606A31F
	for <linux-integrity@vger.kernel.org>; Tue, 29 Dec 2026 22:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+tu1QM
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-51bc4737b41so2652024fac.2
        for <linux-integrity@vger.kernel.org>; Tue, 29 Dec 2026 14:59:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798585169; cv=none;
        d=google.com; s=arc-20260327;
        b=KHktCj+aQE19Y4JMUkattzMoLeghHF/CkoiF2wiGO8mQmDUi7EIadnJNKyUceL+Hl+
         KTDv62bjuZvE5ibet1T772+mO49seAJ2So0o7ebZd9Eq69YkOD3AFeIyc57jeiLo4iid
         44xs56yaNgiqRqCMzvvFLZxECJ+cQ0yifmSyv7oa3W6Djd1v5UIgf/2r4IcMSZ3v3QfB
         rGNulPUvmIjteplhlhUvKioXzEjlkFN1zO0jVs8UHIrVsEQLVSA8e/YNZPtSn2iU5lyq
         4QrjDppsw3JKpfAqLL300e4g6KVbbLwxTNT3GZsUsMxI2x0BEfVgPRSn3s76YBhNP0iQ
         TXBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XGgei0Pu57/xdxZ037Jw3LQX/ceNCpKgoXwwF3dUsmc=;
        fh=VA2s1PJqOLD3JTlVGYobsosu1/E8kOG8HYWO2Jy5J8E=;
        b=UkrSEOWsKU/ZGA9W48/FDmVW6vW+eRj0JYeMtV40ob2p/E4wL2408U5hLDh2eyfXhH
         1xRloD2J6nEFIEGOnQboktv6jFYFpYacx0vzIlrIPc5hEGV3HinPUeFZdU1GPHspXW3m
         VNXhBzHcF6o4CrejRa1IDNAuZ1n8HPd/CDbb5Qwszid+SIY4iEIH7uBXDBP7MfH8NOfL
         YSMumk+cePTyXMibL6rBUhZLnXWRJyLV410BcshxxjPBn/ppw3MIRQqy1IEeGcMsO+cd
         8VZsdYrmzN76T1HLmx2GK97+8uEAXhQFevmv8tlkLwv58pj0P02eNIUoTR/aYUAAC9xP
         OEKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798585169; x=1799189969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XGgei0Pu57/xdxZ037Jw3LQX/ceNCpKgoXwwF3dUsmc=;
        b=la+tu1QMiqJSNlFX54z/fcXFPjNkHAWCGRkF/noA+irSxno1nQnrq/dyQ1lNkhNS8H
         q5WAQmY1kUd/+Ldyric/nmrqrDD3L9MdkY5CMJUvu+EG+KSIzKKgOQxSb6VRw3uyC4Cm
         sD3hlW8+Mk0KMYjj/EtX/6y5HZJbKUBoFLfLA0qW3WgW2b97pOw9WTpCyp+jUMUUfcAW
         JsU65a/k37rdXiGB1tOB0WG+092ORRG5fSXS9YTwhMiy+t/d3V2ERGk4GCBddXn5dYr5
         13gOGziInNN5z6Qlr6zOZXGhozthba2FFXzUa77bE/i1GEXLj7T+aj1EQeDxL+tClood
         VuMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798585169; x=1799189969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XGgei0Pu57/xdxZ037Jw3LQX/ceNCpKgoXwwF3dUsmc=;
        b=FBkjTD7f5zZ0XMHeTvvtGxdxsPRStAiNuU+K3MvQycxyEXIMaDi+Cd1VPdJnGfd0Ee
         nE+UqQ189ErO40a3kFqYcWyNDlrJBFcbN0R93S/M00fNY0Hm1w2UEM325aMzbatxH9Tg
         zK2wtPoIZ+itSaiLvxqqS6xCiF65pgLUcjjzjeHKtOOmmq8hyUHLEfAVSZ79Ypu9Ku1M
         /+BNo5oJa/HsHlhyrBiphk3OS/cJNll6coUB3V9c3P1PuDi057G/JwYphRscfGJU2vcS
         w2fBL/9ZS3az/ze6Kukx2+WmYXbefANnF99FbGTgn8Zhhybl4zYQKSzG+BzGVxZsWj3d
         +a6Q==
X-Forwarded-Encrypted: i=1; AL+hErH2I36B3eCAD9mjzW6724Eo5R+lT+JeCWcc8W9vhLZXIk8P2wsE2rgPewGuDOf3ZQWVi5AR+2T0C/hrYJFlc7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEjn0Nmk/WJ4oreBuHq1P2IzdDoV89caawjBCTsxxA5fx/VoWw
	fJVRTOVWC0rjHLPlV8TET8XVeUzDQB7bifQeuHkMpd/HI+guRiL+ylyzeXYjpvmNleidPbyJn+0
	hMZYJ6twhx/6F8FY7A+zqjc6epv6lnF1qJA56E0oDtA==
X-Gm-Gg: AZFdTZd5suTNj44Hiu0KMxWT6TX0KlQL8GDiPVGUNtt3ukCap86iKFgdItV8zA6IQWP
	dWXWsJlaD9RKnClcuPHn7Z88KS8qUi9BKp5GZeMFWdFoXgZWJPb4UPpOMcoWwe9J3HVd9GgFz4/
	hKQw4KDCzTWaUb3rGdIi1isAWYxC1VYNmiAziGbSnz/cp6G/o5/TSENFtISR11EGzLo8OfJB2oK
	r3Ul7m1PixtWbjhT8X/zZjqo9AmbyXmTSnrrfdfY+eepGbnAR0DCmn0sHCkb9hsXqcvH69mZRYa
	xePTPnzCMleGVZ/ljzL3Cv9ugc74Yo9/IakLJ08sK1nFXGbkcekHkNYmvB8apTICcHKhTbkYVUo
	6tlJjW92dd3ztk0NBNq2whhgLwHKYjEkrG9t8nhD/YkcY3wxHfro3JvXaj+EnULPF3jpDDaMMUO
	ecWBMrHhLSF0gQLA==
X-Received: by 2002:a05:6808:538d:b0:580:3d1e:f6d1 with SMTP id
 5614622812f47-5899dccf405mr20851894b6e.31.1798585169572; Tue, 29 Dec 2026
 14:59:29 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229044130.2930603-1-nandan.recruit@gmail.com>
 <azQ1GDgMPmjCRArv@kernel.org> <azQ1mQrDbiULum5u@kernel.org>
In-Reply-To: <azQ1mQrDbiULum5u@kernel.org>
From: Nandan Desai <nandan.recruit@gmail.com>
Date: Tue, 29 Dec 2026 14:59:21 -0800
X-Gm-Features: Aa3M54rSoc8K1yUIf1V-0tKSqDKNq_9RBrysGVjWZqm3w0XGkk9kl0LeehSttdY
Message-ID: <CAPWkg3454jvTd-Gq_uZj7rMpze91d-=t4FJ0o+6Y4QhWb0-S_A@mail.gmail.com>
Subject: Re: [PATCH] tpm: Fix use-after-free by delaying character device removal
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, linux-integrity@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, LLM was used to draft the patch and run the tests, but I
discovered this bug in a different project of mine.

I expected a response/criticism related to the bug/fix itself and
not personal preferences on what word someone dislikes.

Maybe I should have added a disclosure statement regarding the use
of LLM to draft the patch but I didn't find any such policy here:
https://docs.kernel.org/process/submitting-patches.html.

I appreciate your time.

On Tue, Dec 29, 2026 at 2:35=E2=80=AFPM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Wed, Dec 30, 2026 at 12:33:00AM +0200, Jarkko Sakkinen wrote:
> > > Move cdev_device_del() after the ops_sem write-side drain and clearin=
g
> > > chip->ops. This keeps the command attribute table alive until admitte=
d
> > > operations finish; later attempts cannot acquire chip->ops. The chip
> > > still leaves the idr before TPM2_Shutdown is sent.
> > >
> > > Before the fix, the reproducer hit the UAF in a KASAN-enabled QEMU
> > > guest using swtpm. Three runs with the fix had no KASAN report.
> >
> > Why this LLM boilerplate is here?
> >
> > I'm tired of reproducers, qemu versions and swtpm noise.
> >
> > I give nak every time I see the word "reproducer" in the commit
> > message from now on.
>
> When the word reproducer gets mentioned it means the following
> three facts:
>
> 1. I did not read the code.
> 2. I did not write the code.
> 3. I did not test the code.
>
> It's not worth of time. If I had spotted RCE, I'd taken the
> code change, written a proper explanation, and added you
> as "reported-by" because that is rightful considering
> the effort.
>
> Br, Jarkko
