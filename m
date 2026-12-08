Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765833;
	b=ZtrDQGwG+sOtutZSEJ7dKyrJ1kz04WrCD50bzf4BasXJTIjlJZ9yImuRWORo1e94hHIn
	 uDfCteESxuiCOwTzZQrqUE2SwpdKOXKB95oy/KjEMA45EoXXXhr1zIO+SZ5RBSzBfT0r0
	 ctnKbO0328I7T5HGw+QSavYSx3W1UyTiGjGELuJ6UAh6buoJ1cCLFb2aUfSGpu9qysNgR
	 R/sWm4B83FPC9OlzX9xuLWY98+p/7ulEL2t1ufGtd3xPWnu8H7QcPYVVj40F3dyh9ck2N
	 tRTxDsLUnMAweP1BbUXBY5+kKqv9Bbn89kj0kp0zBxHs5ekTlhZ9+PBZUhT5tP3oKRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
	b=JOJtPYroKVa2n8nA6ZJUWU91/d2K2GcPaA+IBt1bhYRDK2JtaHOUG66MKsXmyx+iKUA0
	 EphQgClVQFnuoTMwHzxfm0A+G4MHtbAYH3bHv7iH49Br75fLiPRqJ/n3Z1lhI8bQcU1TE
	 voX3JC69klTAxi1dx0Sz6QFemjvBaG3GAnven+axWc8iqBkrvGhsUpTo3YGEdzFNXXojS
	 Z7x9QEkJpVMNG6xfpkZ7f2L30/9FS7CMUDRgKCI6TykQYOiRGDqOR3bUkQ1rAgnw2/yWC
	 HOhUKryWIXsrvida7l9gIrOzk5q7oi9DElSlAkHAT3QQkKbqtFLGisWMIuz/fZKVcNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="IyPLt/Xk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DD8606A32F
	for <linux-integrity@vger.kernel.org>; Tue,  8 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13DD8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IyPLt/Xk
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso2044035ad.0
        for <linux-integrity@vger.kernel.org>; Tue, 08 Dec 2026 13:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765832; cv=none;
        d=google.com; s=arc-20260327;
        b=BfkFJDPenXuHIW4VnhDQrrSSFHA2toz4umnon5h6+ehj2yIkiSpwhKRhADKDloUTvb
         gSLdwTXLipZdvCdq5WjkSse/VnH5ZR3bjGFP8lQHVQ4dypSTRcbtvo3RDvMgG5d0Hk3v
         AJnj9zyGnWMc3LonhSoq7qAX0EWY1cLRyThO++q4AAPEX28GBQpuV0Wfj9nw1b2v4/eX
         sdg+dsUPlB22WZxWReZcA+Vt7oAUkbBtSbgw/s6dni7t8x6SXzVg+pYl1cEzCefqTtFF
         dCbx/KLoJb//M0dUOpeSOXdb4cG4ArzR4bBrbzr7sz9z/vqS1tac//cfQEWu2nY9fR1V
         MQAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        fh=SyubieAMnbqjubZZ8HOFe32maP7Qn1nLqEgChWnc52o=;
        b=HtxPVbNEtwe+YEHf5o+6nApLjCYQZzCv5ec480LEGBvBD327esx9LeW7CyGV3hivMe
         U7z77HP8qHt5kB3j9QIZdpPpllOop4mIz1ExhR3AXn/88Ccmj5NnyhAvvdkdcR1rap7S
         O88PSrQUtmNkKLpYNDjO3Pr9FDte3Z+nqMPJosGvRWRxWTZecRdH+P1/MZJa+bcNPPle
         ZjYnfbL9bTkBj41XBV35fPybMNUdtUA5FdLmM+HHUXB9RVfsykWcB+IaGzmTo4ALoM5N
         ZKuqCGb7rHtLiu6queichTvKfyLR9oeQBvMB2yLGKO+TwqU8E8B3AvJAOkUhQ2iNgqrg
         jlbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796765832; x=1797370632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=IyPLt/XkbFncc3z5CqaiXhMaoLvcXYfSaeJ+5FwLNgP1bHOMA/hSndNmNax9RYzl/t
         IvTf1x37vV5tnpfTuCHKzY7AilyS+4ymUp4pTiLmGFFOWNIzNGX8ENnio6p9f6OInsKi
         jdHGc5OJ6ShJe1+vQhB5DdQ9hiLtuKc6Ui7KEKcPMh8k4slVeNrzvobKkPr0ix9B9Y/y
         mUlyMXnnAmoe6qFrxon7a5Av4j1bCBIbNZw+5DTMbIdrDtvFeWyM3WVsxwWRJ7b2TgAX
         YvtEqkcyxhLPZtklb/TzFkYR4KJ9FZjxHk7OFFCj15dj0LsR5RARK8oOiO2OudynQADO
         BtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765832; x=1797370632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=wW6ocvZg/5WVJt+y8gqjllsnTetskdnFVIXZA93CORl4zmlveU6u50ogbhlegM2Xc/
         Pv25BA5H30NtU+gteHb50wrgmyVFFI2Lsl1v8ziUzIHk6uNPi4nFKuwZkpgYHFocwB+M
         u+XUm6wc641luzAg7PtmhFvVyfcYXDO2Bgwhn2GsY57mornsqz5iCJKEIjWgChmNfn+S
         Kp00RBc/5IjLOBc3IIbWoYZtGB3EqJoAAEAJ7xc8UuM/knL3a5TGwB/IbkSFB3jTQ2ho
         mdzJhRk96ml75OqhEAP3Yqmhll/TNMU8A8VYiKxcPryNnGSf4b7dPFsairThuP9+M6xL
         Thmw==
X-Forwarded-Encrypted: i=1; AL+hErHDniJ7SB0uFLPCwZPgpmJUo0mTE2kd9ax4xMQ/Ha4IkV5Spi1wO7LvGB2r7Fn1VbbuA/wchFTvFeUK0CwDo48=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+JEMUQnd0yNnyekGKqZaqtMm8ZOLvyAMKN8zQjPKgI/z4S48O
	YhIN2GL4azcr9hGz9GkCXfTR875XsKQe15WKaB4UMh+XCFtOlNBwAm4X3n2DgEvYtsmTgDlwRxX
	KNrng4RwUlJyrJ9qElgRKgsHFgjAUgPNXYYGaJBuP
X-Gm-Gg: AZFdTZekLFkAxlQfw3Dggm5A/U/ybE30dLyJqBvZuVaP84SD9bgThAPwQpIhVHjgWoS
	plrl/ofzzpsbOE8p8Nl/incoMfXBAcUYiJReMMGvnxb583MoK95SwalbBAJJYhrc8/RrsbGcjg5
	Amp6XwCFILhJekKrNKghMEhO+hL1HSiFWx4Kbj4I/S/I+BY21safyqEc6oypEojJSLsvNisjn5+
	DW8SRwdf1kkh5KTHXJxPCP83qsZvJtsEmuiMrFWkBVjMJwqOVrxsRb336rhQ1u7ROMONNLbmiK4
	dytr5T7rRBpq1QeIpSpsUdBiB7wr4fY88mCYFXDtOxf2B1kHfuDh2KZRfsHvCAdrN09PxlZ7+JG
	4oOPIU7DxSqU2FKhWB19NAcpvlT+/8H9itqaGVepbMgSDRYP/018WsVtO7qrTCQNkF0Tc
X-Received: by 2002:a17:902:f291:b0:2f3:ff8d:10fa with SMTP id
 d9443c01a7336-2f42c58b877mr3098845ad.36.1796765832386; Tue, 08 Dec 2026
 13:37:12 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com> <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
In-Reply-To: <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:37:00 -0500
X-Gm-Features: Aa3M54oQWLI2kT0fA5VcihjQJeV0x059coQjZHZFc4LAXIQBXjbZ8lO2rGtbJwo
Message-ID: <CAHC9VhQYLnBMFKHxnc29sOuMXbujCHX=v4UXx3nF0nB9iiT3Yw@mail.gmail.com>
Subject: Re: [PATCH v7 11/20] digest_cache: Populate the digest cache from a
 digest list
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, mcgrof@kernel.org, 
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com, 
	atomlin@atomlin.com, akpm@linux-foundation.org, wufan@kernel.org, 
	jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com, 
	omosnacek@gmail.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, 
	selinux@vger.kernel.org, linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, 
	zohar@linux.ibm.com, dmitry.kasatkin@gmail.com, eric.snowberg@oracle.com, 
	linux-integrity@vger.kernel.org, pbrobinson@gmail.com, zbyszek@in.waw.pl, 
	hch@lst.de, mjg59@srcf.ucam.org, pmatilai@redhat.com, jannh@google.com, 
	dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com, petr.vorel@gmail.com, 
	lennart@poettering.net, kgold@linux.ibm.com, linux@weissschuh.net, 
	Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:01=E2=80=AFAM Roberto Sassu
<roberto.sassu@huaweicloud.com> wrote:
> From: Roberto Sassu <roberto.sassu@huawei.com>
>
> Introduce digest_cache_populate() to populate the digest cache from a
> digest list. Call it from digest_cache_init() if the inode is a regular
> file.
>
> It opens the file, adds a file/digest_cache pair to the digest_cache_file=
s
> xarray, so that digest_cache_from_file() can retrieve the digest cache fr=
om
> the file, and schedules a work to read the content (with new file type
> READING_DIGEST_LIST, so that it can be mapped to a new hook in IMA; for n=
ow
> handle it in SELinux and IPE). Scheduling a work solves the problem of
> kernel_read_file() returning -EINTR.
>
> Once the work is done, this function removes the file/digest cache pair
> from the xarray, calls digest_cache_strip_modsig() to strip a module-styl=
e
> appended signature, if present, and finally calls
> digest_cache_parse_digest_list() to parse the data.
>
> digest_cache_strip_modsig() does not verify the signature, it just preven=
ts
> parsing from failing due to the unexpected data. Data verification alread=
y
> occurred during the kernel_read_file() call.
>
> The -ENOMEM, -ETXTBSY, -EBUSY, -EAGAIN, -EINTR and -ENOKEY errors are
> considered transient and cause the INVALID_CLEAR flag to be set in the
> digest cache, so that dig_owner is replaced at the next
> digest_cache_create() call. The remaining errors are considered permanent
> and cause INVALID_KEEP to be set, so that dig_owner is kept in the inode
> mark and the population is not retried.
>
> Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
> ---
>  fs/digest_cache/Makefile         |   2 +-
>  fs/digest_cache/internal.h       |  26 ++++++
>  fs/digest_cache/main.c           |  37 +++++++++
>  fs/digest_cache/modsig.c         |  67 ++++++++++++++++
>  fs/digest_cache/populate.c       | 131 +++++++++++++++++++++++++++++++
>  include/linux/kernel_read_file.h |   1 +
>  security/ipe/hooks.c             |   4 +
>  security/selinux/hooks.c         |   4 +-
>  8 files changed, 269 insertions(+), 3 deletions(-)
>  create mode 100644 fs/digest_cache/modsig.c
>  create mode 100644 fs/digest_cache/populate.c

...

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 3f4a6ddee322..f294a47586e9 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -4528,7 +4528,7 @@ static int selinux_kernel_read_file(struct file *fi=
le,
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(READING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(READING_MAX_ID > 9,
>                          "New kernel_read_file_id introduced; update SELi=
nux!");
>
>         switch (id) {
> @@ -4565,7 +4565,7 @@ static int selinux_kernel_load_data(enum kernel_loa=
d_data_id id, bool contents)
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 9,
>                          "New kernel_load_data_id introduced; update SELi=
nux!");
>
>         switch (id) {

Instead of just bumping the BUILD_BUG_ON_MSG() test, we should add a
READING_DIGEST_LIST case to both selinux_kernel_read_file() and
selinux_kernel_load_data().  In both cases the code would be just
three lines, looking something like this:

  case READING_DIGEST_LIST:
    rc =3D selinux_kernel_load_file_file(file, SYSTEM__DIGEST_LIST);
    break;

... you would also need to add the "digest_list" permission to the
system object class, but that's a one-liner in
security/selinux/include/classmap.h:

  { "system",
    { "ipc_info", ..., "digest_list", NULL } },

--=20
paul-moore.com
