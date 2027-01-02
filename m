Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896963;
	b=O3zgWP15fzL6N/SRjTtUlcJD69wrDKK16HLgVfkqwTJrgTwa3udE94bgumEHnXsEXvpy
	 4qOnMgH1dPqDGyax2aU0rF+mPnXDmCBMAL6iEoB0H0WIVbY6b7HJyqKNMxWCR4yws36tV
	 pPmjhKISqib5dWQkPkRFtrme637EjdBISI8Qgt8lwzNGWthteQlsiFtzw9VTHsXpGmfP1
	 i8sYOuWuAQZoUIzZ9QrZVGMVIqtJoWxIQk49uyfQfXFcOR51abofMegljeAc8DYHVtcyQ
	 39HZr1HENDki50j+2GA4SkFK3/kMcY5p44JZ2nL/ESy4rTIEtVODCyLJQvIaUyZ/laQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896963;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HO/9xcFsHnvcmZYbvWwLOv3aALSJngOj4V+JJ0FJPbQ=;
	b=ZEHFSrG5u23Idxd40ZbZCbAP6NeZBgbdBkT2OtbX/Rqup6SoTAP404y2TZMfeWEY1eu3
	 g8Mwg8IUxRl+2EDbOrbQevIfS+Y10SK6fer4b/SV0w4DIOmx1NUKGjK3xJ55CWuA/uzym
	 1+u3AshVrDSRL0kwUyfUvs/AZVzEBYrFjzWHTrROADjN8HG9AnLKY3jzY8q8zkEJDCn1K
	 pPWazrtcEbJmmRrz7eSI9bdwvxN6JQGavSZKzAn32fuEqQCZTmr/BLOAfvIfDIElqiFX0
	 nNBaKji7lqkOHha2Puwc9kn6oq9BY+9ouC5+KzvXdPqg6g8UCj9zTB7FeCiIP82v3eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+f8bm7S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9AC71606A31F;
	Sat,  2 Jan 2027 13:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+f8bm7S
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D725C1F000C4;
	Sat,  2 Jan 2027 13:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798896963;
	bh=HO/9xcFsHnvcmZYbvWwLOv3aALSJngOj4V+JJ0FJPbQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N+f8bm7SUsodtmHo0uayMyPxsyjc2b80VqgsnU3KXtubM3cM6Hc1pXCBDSv3Q/CRq
	 HcpGqMgysh+PUapaZ6AP2E5Jp3/Kxt/cZPqBslu5K5KRlIQL3FkXvhYMkfseQvDuBP
	 6mPPDH5d8NmI7s1ZXAtfs1deD2xZVnnUD9bPy9kY7RU3FjWRr+BXFR/PyhbZ026mQk
	 HCN4z7lAqO8BpK6buOtquMcy/HQGeTL16yetrlBGVvRJ5hRDG4uQna13lT+p557KbJ
	 rr+3X6Yzrytu9Zg/k7FmQREd9q9R0wayN5D9eeUh2Tk3emkjAl/wk9abjX4dyMOYKy
	 ppghMd27i6qNA==
Date: Sat, 2 Jan 2027 15:35:59 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: linux-doc@vger.kernel.org, linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH RFC v6 09/10] x86/efi: Reserve the pages allocated by
 efi_vtpm_proxy_load()
Message-ID: <azj9P0NFrsCxLYf5@kernel.org>
References: <20270102125027.2306243-1-jarkko@kernel.org>
 <20270102125027.2306243-10-jarkko@kernel.org>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270102125027.2306243-10-jarkko@kernel.org>

On Sat, Jan 02, 2027 at 02:50:26PM +0200, Jarkko Sakkinen wrote:
> The kernel can reuse EFI_LOADER_DATA pages before vtpm_module_init()
> runs. These pages hold the TPM 2.0 emulator, a statically linked 64-bit
> ELF executable.
> 
> Reserve the pages containing struct linux_efi_vtpm_proxy and its data in
> two steps:
> 
> 1. validate_vtpm_proxy() checks the table in efi_init(), as efi_init()
>    unmaps the EFI memory map when runtime services are disabled.
> 2. efi_vtpm_proxy_reserve() calls memblock_reserve_kern() right after
>    e820__memblock_setup(). By then the E820 table has been trimmed, e.g.
>    by mtrr_trim_uncached_memory(), and .brk has been reserved, so pages
>    outside the direct map and overlaps with .brk are refused.
> 
> Refuse a table below 1 MiB. reserve_real_mode() reserves that range
> permanently, but the driver would release the pages to the page allocator.
> 
> Refuse the table when SME is active. The EFI stub writes it before memory
> encryption is enabled, so the kernel would read garbage through its
> encrypted mappings.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

I won't send update for this but this addresses the single remaining
Sashiko issue:

diff --git a/arch/x86/kernel/setup.c b/arch/x86/kernel/setup.c
index 099064cfa348..3ba3ba958d32 100644
--- a/arch/x86/kernel/setup.c
+++ b/arch/x86/kernel/setup.c
@@ -1079,7 +1079,6 @@ void __init setup_arch(char **cmdline_p)
        cleanup_highmap();

        e820__memblock_setup();
-       efi_vtpm_proxy_reserve();

        /*
         * Needs to run after memblock setup because it needs the physical
@@ -1088,6 +1087,7 @@ void __init setup_arch(char **cmdline_p)
        mem_encrypt_setup_arch();
        cc_random_init();

+       efi_vtpm_proxy_reserve();
        efi_find_mirror();
        efi_esrt_init();
        efi_mokvar_table_init();

Also I change the wording just a bit commit message, and abstract out 
TPM 2.0 emulator, as it is a specific payload.

Br, Jarkko
