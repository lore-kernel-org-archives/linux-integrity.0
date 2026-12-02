Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240507;
	b=u831Lsieady6+Nl3nwimP5YAgvYNWmLUgD9ELmqs7tRinvG5x7lGWQM+aaBQpW8w39XF
	 y/k6iYWmPJTaNmGCn19fhVfe0NSLOAwW9FnuGFezpgUClOCDYe21VvP6EJRSJ/YtYxUn4
	 0buvCYSWggoOHSC5b/HxceZcTgDED0AyQXdmMPtD+uu8WdMZ4TVDUOMv1JKeeJACfrHoO
	 hNPPZcWcy9EifAlNaCn4t9xttm7OqFexgEQChWDT/CDXX2rkSwFWbNmqsbCpOuCtyYRhn
	 5tUiAJ4Ux0lh+runbNpCt56BRlt5q8iU1w3KUTdZ4t91YKlFWWPXT9+0aYAMDW/NhIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RQnX+mmGZKiCwew/SUR+vTR+dB13B80DEFPMyc1a6/I=;
	b=J/IeSuPPxrszIPQzGvGMAb6JJwD5+TQSak68LB/WivCbiqqFUSb6z4HJe4Pu3kHM+5Cx
	 RfRBxOYu4jVQKcTfrGBOspnEYybqoBeVJmeNpH94XO4gDpC89czmA9zzF+wdBdYVhQszt
	 i7jqsLUABg99qKTCWl9UUAh7ToWPS5VBRJXKMje/5OFObolqmnH2Sxw9tVjmKIAJeI5lV
	 8VcUpNaTx/Nrdnv5UCKLqryUNcVJ+y1ePYqR3V7evH9atGH+0b3NZqTt3KcvHmz6UXn5v
	 AjMmj6MJnnU52aYhL+wNaI985talf/kBlhfHpA2gVr7Lpby4a+XEtwXaPsRNP2yW1uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T0eombE+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSXNCout;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE58606A32D
	for <linux-integrity@vger.kernel.org>; Wed,  2 Dec 2026 19:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE58606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T0eombE+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSXNCout
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2IuFpq2496109
	for <linux-integrity@vger.kernel.org>; Wed, 2 Dec 2026 19:41:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RQnX+mmGZKiCwew/SUR+vTR+dB13B80DEFPMyc1a6/I=; b=T0eombE+LdgBWIEM
	JjjEA1vN1QMdDjk5A4yuk4WbTTFVPbowdQCirRhVIH5Rd1P7IwNvd0OS5lwXj93J
	+hTl6TTFnfhoKBedaRu3lNcSXd737suVOqsP6MZIE6Am0tq8JfblkCt56GbzkkgL
	nMILnvuPVdCj2h8ezIG0q1jYjRi6Yv6t2SOnOrCmO1cZr/s4cvnBNRB/+w26adgz
	ZDSnyptIFjPdMnuSpCTyFWaABrnFEET3ZRdQQ8DGmY5xC4ASLntdOyUOFY7KoOG+
	wjPwYcR7RHUyMns4crEfW0XIWQBpRe5L3VCPyy7TVA/Ibu/f7419VJSHQvUVzDGR
	+5OVyg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq1ww4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-integrity@vger.kernel.org>; Wed, 02 Dec 2026 19:41:45 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so15258046eec.1
        for <linux-integrity@vger.kernel.org>; Wed, 02 Dec 2026 11:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796240505; x=1796845305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RQnX+mmGZKiCwew/SUR+vTR+dB13B80DEFPMyc1a6/I=;
        b=FSXNCoutUf6z8rD++U4Zdi2DGGwiIjfoGZDzXjHELjoOzbITGP57WpSf5HGvF58/ia
         TdhSC/GHpZSsANQbGjJrVt0gBqPQBzR3JmXepLL/M9LokJENIp2JcjjusTLImwBMmcW4
         IWPz4AEKvO0Q5V06skupgcw8SvT1SnKDo45SbgoKNFlYUJeq9hIA3K9IlW/lWVU/G91e
         RrPnbfANaQZR3913e7KO5y/wkfhV8qx/5VJ3qLXq3xg+PovFnsFwKasbbXQP0Ya1VJ6A
         k5u6cLtOcw1h0/xo2dSD03V3PDDOVdfJ9wjp/NzapGgSAIyK96NPgNmzwnsOQ4Ns6HHw
         4ivQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240505; x=1796845305;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQnX+mmGZKiCwew/SUR+vTR+dB13B80DEFPMyc1a6/I=;
        b=lmP4ZJ+OSBQb3+Sjs0edWtbSs8zByrOIcXnt34rf6ChWgeRyKVG+LwyVK29Rhzq4mJ
         HSi5EznF943lzh3MWiiCqfk4PyqzSgwuyIWQVe3L1IJk5G2pzToESXnMZfYmeiQDHsxj
         Tcmq+Jqt818SG2aQkYyTWUNvi/jOxr8lsvuhebSBDDv1+TVbT7pXnB3/Q0Jm7vnV7Ss8
         GrnMRH4YsxRB/jb9P7JoLyqt0GbBMSGaE6/MJtGB+5TE51Ys3WV6q1JGLA+2dUaABc3r
         e93DVtPiq4oQPb1HpkbzpTziD58rzXbCTB4hqbToYDrzxeyTRRZaRf9s5Lr3WMPshslm
         sc/g==
X-Forwarded-Encrypted: i=1; AL+hErGLWXaobTDqBJK0+pG98pSb5ivWqZ/Y3yrEp9Vf67TQ28GCKi6zbhkCAef8/mAw8LPZiWpjSQyZ07otuzEIxqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zDC9buqg0UE2pC7SAByjJQcM55hsqEuva5En6bXZ+zXP78NnN
	0YgycJmHcR7grjhdtCuqewuD6UtgLTCs/Mswpqq6jM2ttKl0ZBToZvttbDvcyFGl/0hW2VxItcK
	x9QKsoRiDHa3jnJY/N8SB7b5onRK/L2K9pNbVnZc6ANygjrSHQKYhmXkCK7T7m7CKCSmbiAI=
X-Gm-Gg: AZFdTZfX3uovged1urc1KgUsP8orRgNFYKfxkwh3I8C263RbmiHDhDZLP6m9n5To1E0
	O0rgBhk8lsCriTsHuqH6T3S01uc3vrqhS3m6TWwkfFfPYQD1ZjGBzm57qTppSwzQScKQfl9LMym
	Hcz2COWf9Ky8MFQUQYMdwV8R12G3aouROkvl5Uzagt6XH2igaUx9jjpJIYIK4Fx/nzlN3oOqVvw
	HygNdNpxaxeYCmV2lVmGDEHLCtrZK4dxfhM8orRpY5a084MnMuRanm5O1l8FnFId9ifnLeWu9fu
	TtPdjDJhW8Nd3/2ttQE1briuHvEI71UNvrxNz++h3A3+uvKmltekoiGs7oNfEofAYdUqUckOqhV
	nFaPMBpmvhO5AgzfDT1gS9C0BoaWVgrdbtsZoWPzmXjykI/kgJiV8GihgjDRKswUFx144hAzfxh
	DtxUu3gzvTz8v7/e49scJGpLOecaw=
X-Received: by 2002:a05:693c:414b:10b0:386:9e32:a65b with SMTP id 5a478bee46e88-3869e32aac6mr39761706eec.1.1796240504687;
        Wed, 02 Dec 2026 11:41:44 -0800 (PST)
X-Received: by 2002:a05:693c:414b:10b0:386:9e32:a65b with SMTP id 5a478bee46e88-3869e32aac6mr39761656eec.1.1796240504013;
        Wed, 02 Dec 2026 11:41:44 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm135235121eec.21.2026.12.02.11.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:41:43 -0800 (PST)
Date: Wed, 2 Dec 2026 11:41:38 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
        Ard
 Biesheuvel <ardb@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Jonathan Corbet <corbet@lwn.net>,
        Ilias Apalodimas
 <ilias.apalodimas@linaro.org>,
        Justin Stitt <justinstitt@google.com>,
        linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
        linux-efi@vger.kernel.org, linux-riscv@lists.infradead.org,
        llvm@lists.linux.dev, Mark Rutland <mark.rutland@arm.com>,
        Bill Wendling
 <morbo@google.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers
 <ndesaulniers@google.com>,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul
 Walmsley <pjw@kernel.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, Will Deacon <will@kernel.org>,
        linux-integrity@vger.kernel.org, patches@lists.linux.dev,
        Piotr
 =?ISO-8859-1?Q?Kr=F3l?= <piotr.krol@3mdeb.com>,
        Ross Philipson
 <ross.philipson@gmail.com>
Subject: Re: [PATCH v3 02/11] efi/libstub: Use free_addr/size as the arg to
 handle_kernel_image
Message-ID: <20261202114138.000076af@oss.qualcomm.com>
In-Reply-To: <2-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<2-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b107479 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=WqhlrvaR58K3jduf9mQA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX7ykBuWgHjjao
 IGmQSQqkH+NuRcum8LlwQhzm9yCZ57IJP9yjLzYjdcU9juHxPlwfI9A7ytgx9qDFuxuCJ8jcROq
 lPQVxT4j1Z2NaRYRe9YRbwWJ3u6NJ3M=
X-Proofpoint-ORIG-GUID: RthBuamHb9fzIN9mistMRjxJfQkaUc1D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX15SDmgDdBciG
 zzPQ0aDU3pnOUzmnZ6KKGApjg+JMGjspzqXAINv96J1Zs8PPJKuPYf7xc7he08OpIkz78YkVSqq
 dUr13MPhmwT0B6PrLC7xMF5C4cuFFhFpi6p/dla8L/SSI1NG+3BvKTtJsJmtHz4BY4drdbrocpm
 vgYx/DjcTb3K8p7Y5Alb8HrJQmuUv2Cf62Cjf5GgtRGSXYnuAWoWqnTKE5+eN3qOGMam39iahiz
 z2kY2z4CBk8oot2pifb3t8Ue/lniVTdHjAlJMvrl1UqYkMol5SXioRQqLwLpXFwbc3v3IzfVrrf
 lDBO39hUmOO1O0zoLXBRYu1cc3miEljgne3cJlMuuMMdMRJP+W2BIggvOXACHSVnID0pkhTcfGh
 HHTHH6AU5pzw+/jZdivjgH/KEa6FQ1Asws3LoYNSjB/fDEiq7R2SY1n7453lKO2CC8sMxbKgoZN
 brfzNDhII16UBjORUJg==
X-Proofpoint-GUID: RthBuamHb9fzIN9mistMRjxJfQkaUc1D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020078

On Fri, 20 Nov 2026 13:51:55 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> The only use for these values is to trigger a memory free if the boot is
> aborted by efi_pe_entry(), make it clear through the call chain.
> 
> This cleanly allows them to be used to describe something that is not the
> image in the next patch.
> 
> Reorganize efi_kaslr_relocate_kernel() with a efi_kaslr_copy_kernel()
> helper as clang isn't able to grok the original control flow once
> image_addr is only set by allocation.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

One small thing inline.  I think the code flow is a little missleading
with the update of *free_addr and *free_size inside a function that
wasn't responsible for the allocation.

With that changed.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>



> diff --git a/drivers/firmware/efi/libstub/kaslr.c b/drivers/firmware/efi/libstub/kaslr.c
> index 7cf68a6123946a..2f1f3e19583def 100644
> --- a/drivers/firmware/efi/libstub/kaslr.c
> +++ b/drivers/firmware/efi/libstub/kaslr.c
> @@ -80,10 +80,30 @@ static bool check_image_region(u64 base, u64 size)
>  	return false;
>  }
>  
> +static void efi_kaslr_copy_kernel(unsigned long image_addr,
> +				  unsigned long *free_addr,
> +				  unsigned long *free_size,
> +				  const struct efi_image_info **image_info)
> +{
> +	unsigned long kernel_base	= efistub_kernel_base(*image_info);
> +	unsigned long kernel_size	= efistub_kernel_size(*image_info);
> +	unsigned long kernel_codesize	= efistub_kernel_codesize(*image_info);
> +	unsigned long kernel_memsize	= efistub_kernel_memsize(*image_info);
> +
> +	memcpy((void *)image_addr, (void *)kernel_base, kernel_size);
> +	*free_addr = image_addr;
> +	*free_size = kernel_memsize;

This feels like it's in slightly the wrong place.  The allocation
was what made these necessary to free not the copy.

Could we set those two just before calling this copy function?
Means duplicating these two lines which isn't ideal.

Or does that not avoid the llvm issue?

> +
> +	efi_icache_sync(image_addr, image_addr + kernel_codesize);
> +	efi_remap_image(image_addr, kernel_memsize, kernel_codesize);
> +
> +	*(unsigned long *)image_info += image_addr - kernel_base;
> +}
> +
>  /**
>   * efi_kaslr_relocate_kernel() - Relocate the kernel (random if KASLR enabled)
> - * @image_addr:		Pointer to variable carrying the image base address
> - * @alloc_size:		Pointer to variable carrying the allocated size
> + * @free_addr:		Pointer to variable carrying the address to free
> + * @free_size:		Pointer to variable carrying the size to free
>   * @image_info:		Pointer to struct efi_image_info pointer
>   * @phys_seed:		Random seed used for the relocation
>   *
> @@ -93,16 +113,15 @@ static bool check_image_region(u64 base, u64 size)
>   *
>   * Return:	status code, EFI_SUCCESS if relocation is successful
>   */
> -efi_status_t efi_kaslr_relocate_kernel(unsigned long *image_addr,
> -				       unsigned long *alloc_size,
> +efi_status_t efi_kaslr_relocate_kernel(unsigned long *free_addr,
> +				       unsigned long *free_size,
>  				       const struct efi_image_info **image_info,
>  				       u32 phys_seed)
>  {
>  	unsigned long kernel_base	= efistub_kernel_base(*image_info);
> -	unsigned long kernel_size	= efistub_kernel_size(*image_info);
> -	unsigned long kernel_codesize	= efistub_kernel_codesize(*image_info);
>  	unsigned long kernel_memsize	= efistub_kernel_memsize(*image_info);
>  	u64 min_kimg_align		= efi_get_kimg_min_align();
> +	unsigned long image_addr;
>  	efi_status_t status;
>  
>  	if (IS_ENABLED(CONFIG_RANDOMIZE_BASE) && phys_seed != 0) {
> @@ -111,43 +130,36 @@ efi_status_t efi_kaslr_relocate_kernel(unsigned long *image_addr,
>  		 * locate the kernel at a randomized offset in physical memory.
>  		 */
>  		status = efi_random_alloc(kernel_memsize, min_kimg_align,
> -					  image_addr, phys_seed,
> +					  &image_addr, phys_seed,
>  					  EFI_LOADER_CODE, 0, EFI_ALLOC_LIMIT);
> -		if (status != EFI_SUCCESS)
> -			efi_warn("efi_random_alloc() failed: 0x%lx\n", status);
> -	} else {
> -		status = EFI_OUT_OF_RESOURCES;
> -	}
> -
> -	if (status != EFI_SUCCESS) {
> -		if (!check_image_region(kernel_base, kernel_memsize)) {
> -			efi_err("FIRMWARE BUG: Image BSS overlaps adjacent EFI memory region\n");
> -		} else if (IS_ALIGNED(kernel_base, min_kimg_align) &&
> -			   (kernel_base + kernel_memsize) < EFI_ALLOC_LIMIT) {
> -			/*
> -			 * Just execute from wherever we were loaded by the
> -			 * UEFI PE/COFF loader if the placement is suitable.
> -			 */
> +		if (status == EFI_SUCCESS) {
That means setting free_addr and free_size here...
> +			efi_kaslr_copy_kernel(image_addr, free_addr, free_size,
> +					      image_info);
>  			return EFI_SUCCESS;
>  		}
> -
> -		status = efi_allocate_pages_aligned(kernel_memsize, image_addr,
> -						    ULONG_MAX, min_kimg_align,
> -						    EFI_LOADER_CODE);
> -
> -		if (status != EFI_SUCCESS) {
> -			efi_err("Failed to relocate kernel\n");
> -			return status;
> -		}
> +		efi_warn("efi_random_alloc() failed: 0x%lx\n", status);
>  	}
>  
> -	memcpy((void *)*image_addr, (void *)kernel_base, kernel_size);
> -	*alloc_size = kernel_memsize;
> +	/* Try to use the image in place */
> +	if (!check_image_region(kernel_base, kernel_memsize)) {
> +		efi_err("FIRMWARE BUG: Image BSS overlaps adjacent EFI memory region\n");
> +	} else if (IS_ALIGNED(kernel_base, min_kimg_align) &&
> +		   (kernel_base + kernel_memsize) < EFI_ALLOC_LIMIT) {
> +		/*
> +		 * Just execute from wherever we were loaded by the UEFI PE/COFF
> +		 * loader if the placement is suitable.
> +		 */
> +		return EFI_SUCCESS;
> +	}
>  
> -	efi_icache_sync(*image_addr, *image_addr + kernel_codesize);
> -	efi_remap_image(*image_addr, kernel_memsize, kernel_codesize);
> +	status = efi_allocate_pages_aligned(kernel_memsize, &image_addr,
> +					    ULONG_MAX, min_kimg_align,
> +					    EFI_LOADER_CODE);
> +	if (status != EFI_SUCCESS) {
> +		efi_err("Failed to relocate kernel\n");
> +		return status;
> +	}
>  
> -	*(unsigned long *)image_info += *image_addr - kernel_base;
> -
> -	return status;
and here...
> +	efi_kaslr_copy_kernel(image_addr, free_addr, free_size, image_info);
> +	return EFI_SUCCESS;
>  }

