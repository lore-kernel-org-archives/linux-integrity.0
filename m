Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240925;
	b=Yhd93feS7hbQn49Hi0sHx1pX6RKBZ0cU88oFGmVfvj5x1f0MpKENdTB8ZmTc5ZUr73JB
	 +XqkkshPMpQEUny9ETq505OL9anB8vqGbZiN3Dsxjfa2yyxKzZLxg7/RfT5OoRBfvCeTX
	 WI2eAvpoUnXCT3HWaTtlo8CxFWYYCPl6OReniHsxFIIb/RmBLfa8IfjnKJzUgufyn3X+w
	 ymuxNHhTAdYxI7AO3OSGlLZSqpGcenVgmqSu2CkDlCF9dqswm8nyotUZcUZ/5P+KP63j4
	 V+yMd5gS/CWWTwMREA7o9dMGa+p8ZuXBRI5ArH70YtrnwCAZZsTKsHnZGGlKxupDIsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=;
	b=ocIAuyDk3fD3RFnVLv4zPBWr+P9da1Ar6tyuNdt1UmEhmCnGz3zl/+SQ5mbg28Zu8SuR
	 hiQ5MD74StvwJmix3sz5PyK+cN8+S+RQwCuHZOnaIGpEZAplGzdAzolgBxrz6gNxPAM+S
	 F5aVKFW8jiv59DbZ/LxIT8HTtUSdecW7s95xKLC2qVuJZosGiu7IQ3lumicXVagYAJQOH
	 9f24j7o3Yh8gea1nDrsQbGtm0ELW3YStMAPjGcuQTyOq3i7iuQ+EInBfRayD89KdS3PTL
	 0kqq3cBY+czIcpmBNK/VZw0tlqrFUNKPIXp4TUAFhnfYx7NgRN1UK7BkJVZNFx+Z3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYYq1S3G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XFSsW65S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B74606A322
	for <linux-integrity@vger.kernel.org>; Wed,  2 Dec 2026 19:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B74606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYYq1S3G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XFSsW65S
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Iu4lk1554173
	for <linux-integrity@vger.kernel.org>; Wed, 2 Dec 2026 19:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=; b=jYYq1S3GRZHefD5/
	9yzh2DXZhF2f76im/kCz98FBsJ3ARrjJmtNWZbKtsIwnTr7kA/ybgQI/sf4bk45I
	d9h9z55dVmvOD1mR7BJupEaRm8wnU4bUr0gYCYine3aFuqZDeI4Gq/sHtemRHodP
	FGD4WIkEeRAqhYqUBFRPpAuHngvBZsJzp7gcL4XlTlOL9Tyo+kgWoLmZmWFPqqEM
	aRuhbZvHAAJfM8bBObaEWUb9+mXLDt0VPp8eyyWksRHl4PKblUI/IeiaJ5DTXYnq
	1ClPOZQDbkWaTX74W5F5/WmGq63KD6tvfYT+LvY5qXSj3odf56fOVIeaPHPAT0d7
	+ZLVeQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjt4pg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-integrity@vger.kernel.org>; Wed, 02 Dec 2026 19:48:43 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso19828492eec.0
        for <linux-integrity@vger.kernel.org>; Wed, 02 Dec 2026 11:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796240923; x=1796845723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=;
        b=XFSsW65Sc0eEAH2B2uSY46mjkBkGl7K5OzGyXLvRmCGUqHwXk6kwQuZIi5YsU20Hb/
         Ur5E/TdG0jZLXuy/Ed9dcSrX2+UOdn3z49wPsnZpozIX4DQTM2fJGvKaC1oYkj2noZ39
         crD1tfTxSCFV4Alk0GSFRAPS5/StmsoVipnpIS6/tAluDOH05sMvs8Wogs4gFRy2ncQX
         wnuBb8B3f6RWhtCrV27vKVdzg+DEQikiVuk54wfwKN0LqGgWi7d7DV8GnLG1hrcb82/S
         W58ql72YveCtJlgBGCCV8C2nwtDaJ71MFyaXhIIvDemEeqPzr/uFYocUpQItZmYpeGo6
         B0rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240923; x=1796845723;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=;
        b=VsAA4Naf+LMY3iZjFq1DGSroqyLg1HDKSx9nQUd1qFHL6zX0TK1Fpx1CoRW+Q5dgPw
         UzGnsSB/eQ2vvvVx6+SlFHEy3Q3Wlapim0sdtST+UKhXEQphlkHfQQ2cz9id/lTq+fXg
         PjhrORqZql8iBtuEUkTy/Yr2/AqmhSmFiZ3CSlRzqMm0eBzg48qiRIzhUBKFDtv9zXIX
         7KfUuBi3Mql/ZyIWH6Zjb4iU2ZNAowRD+EwMonnuQWQR1RI1dw/zND+cHtikaZQAXf5s
         O+uXaJdMLDxqtXKKZPMathWZF5oXHczoRVdH0NN4bxRIkpHKsFyo32rc0UeU/j0ZVuDw
         0SCg==
X-Forwarded-Encrypted: i=1; AL+hErE/qqmrittVGHzb36VPiB+jlzKzwjZcETVWdBMmfeQllsFbg2ONmvUPHzB4So0yYZ+yokaQAKVAi9oRjPfbrsk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yP2rZn9zd3U3lrkNNvftrYoiNUMKvqqyIQhjmSezd/AoUmJlX
	IHjahT9LobkrExTf4nIDPQI3wyB2Vl6Q3vb1OvQSK5Q4ZeHtWffVe5awqLlTq0jE9TcNfaGvkgt
	0RgHodd1R3Ojn+bCO06LekPkqIKRjerNcWh/5TYGBHR5MP2+UiLzPXsfB2Wu7UU8+Ee9KnaU=
X-Gm-Gg: AZFdTZeaLAT1W9xHdpFakRnau+ohsZuWJiv4D8v2n63tBM7G+DP5gCxn9h/nUeaGFE1
	m0iJF3TEd+phiMOzJJ4yq5qmM79G2VIsPgKEL7eWGRN8b9QiEkSUqL0jifNPCn/LdIs+QvqexU2
	L0Ayr50h9/VVXavUoNL9C9IETcWR4Sx3qoH53sCUeghRMlPyRfx742W9LYXQiO5SARKjwaFg8p/
	jSFa/WGRoZa7szwRcCs5UITMzlJ6ZfwJgMi4z2hBy7km4mjQXzXA6IDepPj4glY17YSPICxTwlQ
	Wa96rIVdQKZQQxHb991KPh/fALvU9NsOiUDsai6kyMgCMJyLxUne4Ta4EFaxtIYHFC1To02DAZY
	fmTOeqH1bB3Nz9hDpbvsDPN/KDvvzYT9oFK4t85Q4L+ZBNkk3mDEMJMVNnNWOTJ0g96LnR1jeFs
	mRfZG81SDVvqmPpibUp5o/6wGQsTg=
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr42823163eec.13.1796240922783;
        Wed, 02 Dec 2026 11:48:42 -0800 (PST)
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr42823124eec.13.1796240922096;
        Wed, 02 Dec 2026 11:48:42 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm83117845eec.17.2026.12.02.11.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:48:41 -0800 (PST)
Date: Wed, 2 Dec 2026 11:48:37 -0800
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
Subject: Re: [PATCH v3 03/11] efi/libstub: Have efi_kaslr_relocate_kernel()
 handle extra_size
Message-ID: <20261202114837.00004961@oss.qualcomm.com>
In-Reply-To: <3-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<3-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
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
X-Proofpoint-ORIG-GUID: u-w9-MYq-wizgAr_Wq0h3nxUwFEJPh61
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX9UjiBNLJYXUV
 rvOhVbqbJP+zuEKAC3yLx7qvdp1VO4s0FKVEIKmJr5TO21kmG5+RSu4CEEXvAX4v0kcDRdd8X8f
 87O/HFmin71Nk6VcIYF0bzRtnotw9u4=
X-Proofpoint-GUID: u-w9-MYq-wizgAr_Wq0h3nxUwFEJPh61
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b10761b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=Jw3Q2Ysju7ncA0wcSGUA:9 a=CjuIK1q_8ugA:10
 a=ZXulRonScM0A:10 a=zZCYzV9kfG8A:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX4dUWZEyEcZNZ
 gxIdlkhcBkqjQru11JNPRez1Z1aw3AcD5BxmXjkLZqvAaZ++eFlLub/ZXOntiEoAJwsfIqTt1V+
 bNMwlCfkcgeh9/QXCdjc73p59J7Me1+t020gjTb0j/spX+9BCs72THolf9DZ+dP/d+rRjxa7be+
 gTunToaJERDLEP9lFTDT2G+Bkg8COX0Sagj6O3fmlb01pQdjkjRXYpClCTpEPb7o6/mQ4s9rnwd
 RA7Lz1d+aRkO7YApsJqx0nur9514BIZ74SU9BwgAez7Ct1LtyAkq+QHQ/tu5Hez3O1a5udc49CT
 8BbMTxZwfm10aV+GiIuahH15zIvUdJaQoUQr9A/QIIJica2+H0EasxpoqlI9MyTQQsu6FQmLyL2
 jmE3eD39I6YhLkbS5klFPY70dtUq19drbTtkf5J3LsL6EX1IOMMocCMbGlo+ktObwXHZ/YzolRy
 GVca2sBI74DRphUUv9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020078

On Fri, 20 Nov 2026 13:51:56 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> extra_size is additional memory required that must be immediately after
> the image.
> 
> There are three possibilities here, each a little different:
> - relocating for kaslr, just request extra_size like the zboot flow does
>   when allocating the random placement from EFI
> - in place, attempt to allocate from EFI precisely after Image to
>   confirm nothing weird is there, failing that
> - like any other error with the in place EFI location allocate
>   non-randomly with extra_size included
> 
> Adjust things to use a kernel_allocsize which is >= the memsize computed
> from the image_info.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

Comment on patch 2 follows through.  Assuming you'll either resolve
that or convince me otherwise,

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

