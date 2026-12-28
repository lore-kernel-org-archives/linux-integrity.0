Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498617;
	b=vjP3M99mf2CzkmdQP71xfoXnEW1C/U3F+wis6yWjYYswQeGcWMzdDhxVOKrMvs5sxB2D
	 7EI291XYRbvl+fvcIc51xnniJhG+KFf2SdQsyN7VFrs/o7GqY5EWiYyPoosVRLlSk93w2
	 UL/+3/lqc/tWVcbCvgC7PYrmAz2I2M+NlaMthlZatzmTP77aGH8taITcu8Ql0xqLdAI8E
	 mVSpNMqgBGR57DJ0zl1pMvXEkEj6Ry38ILwyYrsk0sUePDIpl9zxQaCKQHA7PmbQIjNBm
	 YoCyL2Rh4PZaTX3HHWU33aKiGkbxakyFzqsND7iMplVbDeIdiFraKcEFxQ6sSI/XE7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=rZ3qsDhxsB19rKF59RttisFJqZ4RVTflG0OSa2LRxCA=;
	b=Gv/UvdvVHws5lCP4hobXYGgHn40Ybq0TMASnb8TXbdBB3m7k92rsoMb/5+0pFlefYDa/
	 6KQIEQjL3i13ssAeK/81HtObsJLiNTezpovxZWwTBuJTt+8YqabVeQ76KaNlLOPRuXTnO
	 6VdKH+P+ZcZO2hPlcrwQNdhl0QdtOZcfdDyePcRS6FQSonPXsnv6EEzgi54mvTBvL4y45
	 lDXG6zdgWLvGAijmjF54YXhzV6chAYf+pBk2cSqVA+uxMsW+/0W7dIHfiZuMPj1CMlofI
	 tn8A0wkBOM9a/7oLy1FyBvgVt/RIwTn9Qm2ir4ez9ubxp8tmNX8BDPJPuLJ8Pfqh37w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYmPvZ1n;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D98606A335
	for <linux-integrity@vger.kernel.org>; Mon, 28 Dec 2026 22:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D98606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYmPvZ1n
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f1c5dd24fcso1893987e0c.3
        for <linux-integrity@vger.kernel.org>; Mon, 28 Dec 2026 14:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498616; x=1799103416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rZ3qsDhxsB19rKF59RttisFJqZ4RVTflG0OSa2LRxCA=;
        b=XYmPvZ1nU/q600R+ESgz35baM5dvXYjaSNTVdapC41wL9r0c/pMYscUhnXDZUE5X77
         Y9zmguvv3hREy9pkGBePZlzi/WPaFUxemVWiH1VZU9uUAkNsEjER0QOBxnmHGvYbRAqZ
         0cI0E4Je/hbh+FgsPFxcs5UmrSX7fpMFlhHf12r1qQ6gQRd+vd2aiudjFPC3AlgcR65c
         zZgg67ERZuPPhL3qpdkKGU5x1qrCzmqsq9o1XmtWPXEj+R2C5NQru8hTAhJV1EngGf5T
         zxA/nYRi0wbdz37qveGs//1kq54Wug6ZIQ11X/j3iL09KwRKP9CXjd0hQR+U57wjHHJ0
         desQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498616; x=1799103416;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZ3qsDhxsB19rKF59RttisFJqZ4RVTflG0OSa2LRxCA=;
        b=ji7yJraM1FWuZLtICblgv2cN+Q3v3TP4Xcu97xheIM3U/QISUPqf3hX5SLABq2z/tm
         qQ0mVWkhbkoeRrVmLBr7IohjWPk/c71CiAJljN19yz+Hx/pat6NW4kyNIeMNhPjGH7tM
         74N1Kqr1TXW3rkHKMRYQR5l+IXD8ALuS6uMhq6pwqNeW4pHptlsswUEilXWtGvBj6QNY
         JjkNnBzJ150Lpsa4C1RXk2LOci+OIWQzbjyPO8k+yNXo6/Z0e+EdL9Lfp6GdLTKNcsnX
         EFnW2QjpqB5AKtRp9ex2NmmRUIci2Kilx55nGIEzA8cZNeNcv+V5uPk1MWn3FG3E7A1f
         DTbQ==
X-Forwarded-Encrypted: i=1; AL+hErFnkoU+swa0wWEAyg+HYVuSWneaEAhaigX1Aj9FEpWX7W0KTwh4R9D+Yd7N2O5/V7XGOz9Gr9xgp9AAyOCm7GI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbqBQXqTJJ7oZMiRLkCUg5MukuaO71cwXN3Zdk9CeiuKCNR172
	SMYxlTAD0T00G5cRqOqlKIrQZHQs1e+q8GuEK94RyyS5OEjgcDEXI7MsTDmFhg==
X-Gm-Gg: AZFdTZfYHC+Nw3fntPxDBw8mQz8Ptun1qsFtmyD7ooNB1/wBaOcvH94Eb+XLT0VLdW9
	fgPfhdPx7NScod8DQ1jXz2SeY+Jq3uXNL7RpO941mSeI4BDxNW2SW4jw1ori+nUIUmyNtyprkuk
	6fJ1CYicppHN1c9YRF7eQWGdJV7/sA0TYwWIPPaZb+k9YE8Hh79cG5FPtxjV2d1w2cAWjYytUD7
	J2ri1r3WLmKxhvqc4AbOFC64HpDOJQIjiOH340+dlVtPcGX3iESX4S0p7Gt6Y/qkXdszvq9zSGj
	5iqxhs8do6KbhiBECYd+r41k22RMckCnzjpxZ+m6Clr5mzVKI8DQGgfFfdvO6xy3h6UA0EZQ/pY
	1zVeuNsuocYFtoLl+Ah/QEfU4x/hA2ZANzw8PwZP13dy9VYEoIO/adDPoYG6kYe/kzqF0whI0N+
	ATovRg8MdKWLOPw85kZBy4TOb+N7nU2XNLvwZSfBeB59VEgVXyX15HnTrGqKYZhI6B7Tuw03mi/
	X+65pOJzPL+8ZCQXSqQIzCnC5xfcBU2s3YNlCxcM5nav1LbQz+EEKxebGzeRJKAvnIWwZ47sfTX
	QIVmLX8fDXVkDYBPd/xf8EPiQZX+Lvczy8jKJW1RVZNJ1dNpLo5QglQv8AYYNJRXeA+RnBq5GIK
	2Gt2zCIQegu+AW8XcAMj/HhCpjglNQCKe6ODZ67O8fNXyJpqw1RunNKxw+aUdjwfzLA7XA2LdtQ
	==
X-Received: by 2002:a05:6122:e225:b0:5f0:42e1:d0b3 with SMTP id 71dfb90a1353d-5f1f4b88ad3mr5645189e0c.11.1798498615695;
        Mon, 28 Dec 2026 14:56:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f20cbb2595sm3457408e0c.3.2026.12.28.14.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:56:54 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 14:56:50 -0800
Message-Id: <DNWQJRNPT0CT.2QEBDYQEBAQBV@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Henry Qiu" <linux@cbcicada.com>, <linux-integrity@vger.kernel.org>
Cc: "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto Sassu"
 <roberto.sassu@huawei.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>,
 "Eric Snowberg" <eric.snowberg@oracle.com>, "Paul Moore"
 <paul@paul-moore.com>, "James Morris" <jmorris@namei.org>, "Serge E.
 Hallyn" <serge@hallyn.com>, <linux-kernel@vger.kernel.org>,
 <linux-security-module@vger.kernel.org>, <bpf@vger.kernel.org>
Subject: Re: [RFC PATCH] ima: measure BPF program load attempts as critical
 data
In-Reply-To: <20261228084816.60894-1-linux@cbcicada.com>
References: <20261228084816.60894-1-linux@cbcicada.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 28, 2026 at 12:48 AM Henry Qiu <linux@cbcicada.com> wrote:
> bpf_prog_calc_tag() already clears map FDs when computing the program
> tag. IMA applies the same principle when measuring instructions: it
> hashes a copy with direct map FDs set to zero. For BTF references, zero

Nack.
LSMs should not parse bpf insns or keep their own copy of
bpf_prog_calc_tag(). That's a layering violation.

> When the hook runs, IMA records the event as "bpf_load" if the policy
> selects it for measurement. Since BPF events are critical data, the rule
> "measure func=CRITICAL_DATA" covers them, as does the
> ima_policy=critical_data boot option. To select only BPF events, use

sashiko is right about the cost.
It hits hosts that didn't ask to measure bpf.

With ima_policy=critical_data a container with a bpf token can now
OOM the host. Every load with a new prog name adds a record, even when
the verifier rejects the prog. IMA keeps the record and doesn't charge
it to memcg.

With ima_policy=tcb IMA copies and hashes the insns on every load.
Then it finds no rule for bpf and drops the digest.

> To generate a reference value for the insn_digest field shown above, use
> the instruction array the loader is about to submit via the bpf()
> syscall with the BPF_PROG_LOAD command, after any relocations.

This digest doesn't identify the prog.
libbpf patches CO-RE offsets and kfunc ids into the insns,
so the same prog has a different digest on another kernel.

Different progs can have the same digest too.
Take an unsigned xdp prog and add one BPF_CORE_TYPE_ID_LOCAL relo:

  bpf_check()
    security_bpf_prog_load()   r0 = XDP_DROP; exit   <- IMA hashes this
    bpf_check_core_relo()      r0 = XDP_PASS; exit   <- this runs

libbpf loads progs that share a subprog as entries.
Every entry gets a record with the digest of one insn:

  bpf_prog_alloc_entries()
    eattr.insn_cnt = 1;
    entry = bpf_prog_alloc_attr(&eattr, uattr);
    security_bpf_prog_load(entry, ...);      <- entry->len == 1

> A future BPF change could expose their digest so that measurements could
> distinguish programs with identical instructions but different signed
> map data.

No need. A light skeleton embeds the loader insns, the map data and
the signature in the binary.
IMA can measure that binary and the signing keys today:

  measure func=BPRM_CHECK
  measure func=KEY_CHECK keyrings=.bpf

Use these rules instead, and let bpf-lsm reject unsigned loads.
See Documentation/bpf/signing.rst.

pw-bot: cr
