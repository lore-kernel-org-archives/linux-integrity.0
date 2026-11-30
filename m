Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022142;
	b=UU5OuqBA+L4NO7nam2pQq3JyAaNfQG+P2d01bMRN95zcL/lXqEw06seSnAgwRQSbN9oB
	 FJxqquchTVgHmbLoE0vHfbPAGmqdy2Sgzd6dGH65zAdcL99FxSP3ztGtbJkpu1g2Bj7W8
	 36ondSHwB87iASaVT/1MYPupgDv6lFrGDmA9ieQDIqYJIs4N4DoI5SKWqSFEIyGGqvYO4
	 KOzQ+/f0Kf0eCRIQbR/f/A49KfoV8hps3BLMI/U+PJlGfpj1tf9winNRNSGNsCC/NFNXG
	 a0JDAATCRuaSuYQapW9RSD5kxMAyyKH854xsKFvRcWihNEzISZwhW7pVA9UiA4w6Lmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022142;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=;
	b=TUY5XuebOYWxPLoPL5rG9Bhd6A5juodvd2m9DbM/S9cA1y9dpCR85XDAuXeoXD7Srocf
	 fjR8gIupVwEAKkRrRNr8Nd6ou0d8ZZgEd1a+KKLFl7kO4ClCfPsTshtCxlb7zeqWPZhem
	 U6xiKS4B3pnikye7IIF3O5HMzxiRylsd3Ae0gFIY5ql3DB72kVfB3958KMZBU8BCQxh+X
	 XlsYDWIYCPQW8EbYposajm5xZt3dOky2X9Qrf4VLn5PZY7bdB8Bx6SES8IgH3Ac5FAuc9
	 5/HjqM0bsVUiB0UjBFcpEjuQFyp4pKSifAVazfNgGIuL/H8AgMTFnnNYp5pnIbe5FCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOAj51Xf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="T/c4hu2l";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36500606A31C
	for <linux-integrity@vger.kernel.org>; Mon, 30 Nov 2026 07:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36500606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOAj51Xf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T/c4hu2l
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5H0272040281
	for <linux-integrity@vger.kernel.org>; Mon, 30 Nov 2026 07:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=; b=SOAj51Xf8L2529I0
	asKOdLy9LwjGnjburR00R8e6cdxC7RWfj9pqzfpjEr7D0hJ1IZOQEimvlpwIVbxi
	+rnKg/d14hSBOK7VkzlZcLqSwQ7MzteZyQ2vuSpbq5qWAV+zJynTT+j0TrQuNCov
	OcM+n8vcgsIE2NWYLZOQmxO6eagKdeTVd9rSoU3D+gC0kBmjvQJKfrwCeU4SYjiE
	a6PIvlZzLIBwgIztvr6i+p+PWAqMcpOmsdjjUsGtiJPof0AA7IL8XsGQuUYXhDLq
	mgx71P+AlWwYeB++OwBry1BhJOdWAcKyTE/uxkExa3SEy2mcB9opFMP5O1f2P4T2
	TAxv1g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurc37-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-integrity@vger.kernel.org>; Mon, 30 Nov 2026 07:02:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so2564581a91.0
        for <linux-integrity@vger.kernel.org>; Sun, 29 Nov 2026 23:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022140; x=1796626940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=;
        b=T/c4hu2lG47fVokZoQn416Rtn9afXh+q/tuZTrsyPW6gXMDdmNMxGZWOKW7VVkJAI9
         diEC+p+6ct/1DTMTXvwwUZTPF9mD/StVSjdPcOWyxhoTt8UT5ctZMulRPzXuJNIb2j8U
         01Snq5KhfWK7nU7d7SP89aldW0CYDz5O5a7ohINTiFsTXGDEil82dHE8I1ME05Q9UrY8
         u0dTh6WUSGTX0t81+bY2JxvpMv/qeXjPwCD/vCv7KjmtE0KIdiKm80aIVxxDoHrmWNkP
         sg/dDzRqQraCkwnEcMnDsi9IGKSesP66d/TvSB91H/OslpsR00DlDgYBoG/B2hbT8KiP
         pKOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022140; x=1796626940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=;
        b=uDy27Kqxv+lJ4aB2O7U9HoA/2nAJgo1dk3sXrKUIY4fzQbCV3gDXCWNKITJ1cCKjJo
         Wmb8Mt8dsohYdZUdg3M40rWy572ajMbnDFYJs29fhcLlec1QmAvefZkA8/q5clEQXA2g
         dr8Si1pDg22Sdy06fChFk/nnYKo+uDRD8k+ErTXLKYi9mbnU2QvNyveN9vYPJsHLprdZ
         9FaMTdFHThp1gPMDWxXZ1fwwI+OL+ArpLeVjeKBHgqF+UGYHQ95RKz0KC3fR6YQEXzLZ
         2uOrcF6t2s7a8+efZKOIQUCdh2wq3B+kq8z3yO5mHxGIu2ry9hcOOR3n+qguqrwVd9iF
         eC3g==
X-Forwarded-Encrypted: i=1; AL+hErGrHHVtiyGv3WqeEf8eF4hjTJ7CPjivjxW4bwlkPxZqf6WpO+2xu+RnAYXaBsoCwRUjSdjilgOShccKgAPWrPM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yBZiupzgVuclC4eD9Cmgnvz249ElRcrLgl/DlWOMo26RiJKL1
	HBTU1hrpavNy/8f/Hzfsh3xiPAt8CvB1oIZIj/GeLRE3ezarn3aIYAYA/N0BzP9waetZYFfrLw4
	nhD1Arq7T+vS28qpNjHf5TfN2AOtPD5FCH4QbnktJRHr1h2Pd0Z4sOtTSlu6itMhFAq3Zun4=
X-Gm-Gg: AZFdTZf3AHs8hA/kw8Oo7tAylLtX3tHGuenj0fvE3UAcFRGzbCKUzWs4myCDQW5Hv2N
	Z/ICGEyV+kT+zwAm81AH9A1k29+fIfGu1L3K2n4WJ9/g7UVwQHkiRroq8/zmVPtosZpITuRcJ9W
	cqInfg+tyYBtqPmOvfQo6g0ECHP/+I0l7Qf43DvFqf+NbPUScR8ef5gaxdWQCLI4MB+r6z6z2oc
	tg6pEwFxeLiI/6msvXrWWFQJd3a9fAzBVv5BDZlbqZAp5HfMnxTzAo5xQRaB2pQ6d3zOkP39DGU
	x0HR8dZe1jpmaJmTniWdEQwg4kmf4XsLZxE8o1g+kXNhm+js4CEZFAkfHMB191AT/1VyMiCXfU6
	qHndIa6rnbtAdODayWx3s6Q8b4qKnxz8eSUDwdykIjHk7QDUP97LSuB97HkEIuQq9/2dFKCq5BC
	9znVHC
X-Received: by 2002:a17:90b:3d4d:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b41c959e14mr32115718a91.44.1796022139767;
        Sun, 29 Nov 2026 23:02:19 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b41c959e14mr32115674a91.44.1796022139263;
        Sun, 29 Nov 2026 23:02:19 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm38099679a91.0.2026.11.29.23.02.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:02:18 -0800 (PST)
Message-ID: <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:32:14 +0530
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/3] Add TPM support via Qualcomm TEE TPM TA
To: Jens Wiklander <jenswi@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org,
        Jason Gunthorpe <jgg@ziepe.ca>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: i8GeyXKHGwXivrmNE0tCJlnHlfMs8bCa
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d1f7c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QTb_0JKWY7oM6lVZCfEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX8Qkeps4DNVL5
 4pa7Vrs1qZnqIVlcC0wCECLvLwOgsyzZzAjgG8v8Zug0mBmMLnTV9IcafILMNapCDuxTuE2oJDd
 0nmrepka7MhPys1BsBA/Rh8lUTO2SdXSVyybBQQKIzVhVw53YFd2RhufNhoM+HOYDySOKKDKOMr
 W7uhWqx1jZYHFjQzYyIf7l8uHB+4mGzEpzb9hoqUeLF/EINgRAksHKPOyQsw8gFg8QOOq17nZoD
 uiu6QpOgpQRPxjpC2PvUHvA2Y1r8HbMTAnh7YXstsdVH6S7xCStngP2bL/0xWJNeYLTvOItcJ6/
 +cmOVxx2pTnawGEKKleIkulgLSCi/oAt/mPl+PKharAL2U/gX873luzNq5csqiHOauaIvtxvXJ5
 1qAeAIQ0vb65rgl7kL5AAA72qvABIWZNZ4KECOHE4nOE8nC6fcxlccXL413ikBLBjYdil7U/RVx
 r1TSGG9zSmTqQBIHukg==
X-Proofpoint-ORIG-GUID: i8GeyXKHGwXivrmNE0tCJlnHlfMs8bCa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX4QXKMLXE5bA1
 3N3JaQszVnnKSow4RWs6uPqoZh9zH2KRMx3LjwfcTM6sftUkMQkHtBGyAx5IvdEq05aO/1hT2xR
 WsJAo56eSv6xVicL48WYaz1ZcuEO9u0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027

On 20-11-2026 16:23, Kuldeep Singh wrote:
> Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
> a non-secure SPI channel from the kernel. Arm's Base Boot Security
> Requirements (BBSR) v1.4 require that access to go through TrustZone
> instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
> fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
> Execution Environment (QTEE), which talks to the dTPM (or implements an
> fTPM) on the kernel's behalf.
> 
> This series adds a kernel driver for that TA, built on the QCOMTEE
> object-IPC transport (drivers/tee/qcomtee/) already used to reach other
> QTEE services.
> 
> This patch series functionally depends on below(first 5 changes specially)
> for qtee service discovery.
> - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> 
> Tested on Glymur-crd target with tpm2-tools utility.
> 
> Validations:
> - Get capabilities
> - Random number generator
> - RSA key creation, encryption and decryption.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

Hi Jens,
FYI, The dependent series[1] and this series both are now in ready to
pick state.

[1]
https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/

-- 
Regards
Kuldeep

