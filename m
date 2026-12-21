Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891552;
	b=wdwb5v3QchUU7oYT96Zb7JsFPMaB8p+VhRYI/n03yWbjL65s5ByLkUd9kZ0+ICYEAB5u
	 OoXzyFvreFiMNKpcqsQzRBMIW2Fded90gC11vzvdpBZEnjc8QqG521AHNZegfCgLCIsfz
	 XAmxdfrfy5aYWsVE9sp04u0atLtJUXgNX1bO+byUc2Dk5nA7/Ni1fIfbdDN2yNH6rYcEP
	 z1jWZXBo4VjmtFllivbUaBy1FoyBoCbbLqIDI6AKuEkX3s2L0TiuskCrQaOlRL/y2B8GJ
	 flArQgop0NLlb7cN8ZsV18IvWOV2BLzo2AyaXuXdjewBjRRz383HMoVkEqTYjWecHxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891552;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S8U5vjF3QmBN27RI+AT85PgGI7lb8aGYRu0iq8UDRdw=;
	b=PoKyK14sZUcrfwKEEz4+AUimWgHPE1KnVAoi3AOl0cbBNr4hi4QBqdRN6VoUCiVgDV7G
	 l8IWkzIfOe6Vkuexrr0dD/RQUmLprS71WydYi8zqzuuw1CH3ygEHl+WhOIz7UjqpRdLAo
	 j87Shf8Zz0jAtPWq0gHEGU+ux30fpii7GLtyfP4FPmFBYcGwpvC5Og/EyPz6s6OzkSS+b
	 k965EQtkVihBRlagwCQfuK3jNy4n4VgJBlLtf+BSBge0+HeMFE9V31l035q1VOFmmCbSl
	 Hfnm/0GhMt+ieeLQbsTIerBYgrnv4ysjKPN6ToElmOH5s/dyf1woaFTx3nntkdFHd3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lmk0BZnW;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2844606A330
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 22:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2844606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lmk0BZnW
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLK0E3Q901647;
	Mon, 21 Dec 2026 22:18:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=S8U5vj
	F3QmBN27RI+AT85PgGI7lb8aGYRu0iq8UDRdw=; b=lmk0BZnWXLtdVJckodMwPL
	eC+tUNReP4esIL5byU4WyOlrcAnObhp2eZtxQDLjriSb/sLQ0bCZyP8fYrnottDa
	T9FBuQi8Fjw+DdZybMxHRVTaVc/vA+ipAb6Y3c8J54ga/ml1X07MtPBosyaFKF9z
	ED+yfih8Ts7weKyjFZV549vW5fgPCxhyrUuQrJdjDcNDDRzeUGvgmlQLAgi5p7I/
	xFH/WdSY8ZDX0IPDUfTmF1sb1w64qtmMk/4KcOwivwj+qT9UfnZDWSYj10zPypnb
	50d40sSzFnrk2b87ZZ6ZN0yibshj4e91ZVClVAlOcPEaWgyvCgPtgyAN3M5vjXOg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm2vch-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 22:18:55 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJnfnA816492;
	Mon, 21 Dec 2026 22:18:54 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgxeke-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 22:18:54 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLMIrvn54657374
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 22:18:54 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C66FA58056;
	Mon, 21 Dec 2026 22:18:53 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 303775803F;
	Mon, 21 Dec 2026 22:18:53 +0000 (GMT)
Received: from [9.47.158.153] (unknown [9.47.158.153])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 22:18:53 +0000 (GMT)
Message-ID: <8cfb25ff-f26b-466f-acd7-7088dcf16ecc@linux.ibm.com>
Date: Mon, 21 Dec 2026 17:18:52 -0500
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
Subject: Re: [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
To: Jarkko Sakkinen <jarkko@kernel.org>, linux-integrity@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>, Eric Biggers <ebiggers@kernel.org>,
        James Bottomley <James.Bottomley@hansenpartnership.com>,
        James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
        Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
        "Serge E. Hallyn" <serge@hallyn.com>,
        ". Stefano Garzarella" <sgarzare@redhat.com>
References: <20261220174406.2545901-1-jarkko@kernel.org>
 <aygcc17Ce1uH4E0d@kernel.org> <aygfATlo2eAFbbER@kernel.org>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <aygfATlo2eAFbbER@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX0JSKGzijLtfJ
 UE0umEUICjW3D12Mu2xNPkxPZAWv9JsJJyqGWVrK4OI67SKG0wOgih8st3RCzFzLzYjxtj7/+ZB
 CvW/wNkvml9hsqUeyuMUSYE0zDgq1YrNluXc0pRME7E3+w7ShNHW3VspOFQOThvWmDzjFi2gNon
 N29g54JgFER32GYMx+hHeR1Jj8MFZgwJTzGRnVvK1GSNDlXSoc1gcOC6jRh78tZ6kW2Zr7+6YiI
 f7Ydufjlt0PqMVYO0POecBAuW99nmbAwaBe+hPyr95lRQW/WwYYthGtz4YwDKs8r7yogWMFUQV+
 SCZc5NIQsq0ZLCmoEnkho+zDRwKQBySMqS2uuWi31BcB+4J+OyaBTqiHKS29xgrNNjFsizB5Xha
 JrGzTLeaedQSfHQhKtCIuEVnvhKHBnTBh5XgE2t4BMB7BAiwIa6BoUAAfGvARMsrTCQXTZM1M4S
 /S1IRqS5ZcQvUWAou3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfXzFBfJDgCeuiY
 6sDFrcFttGCQkCRCXcET4sr7Ma5Ejq1Y/edC+3DhaOFLWhjc+Ac3U3Ez07ToDbLeo0941se8Lkz
 ASZHXcZP3wJWjQzKQXtFiMOo7wm3IH0=
X-Proofpoint-GUID: lB8m6mrwUKV3h2e1LtU7yOp1cWZFEcGc
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b29a5cf cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=dtAyVPuTlxt1nIyUvl4A:9 a=QEXdDO2ut3YA:10
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: lB8m6mrwUKV3h2e1LtU7yOp1cWZFEcGc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1011 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210054



On 12/20/26 1:31 PM, Jarkko Sakkinen wrote:
> On Sun, Dec 20, 2026 at 08:20:39PM +0200, Jarkko Sakkinen wrote:
>> On Sun, Dec 20, 2026 at 07:43:58PM +0200, Jarkko Sakkinen wrote:
>>> OVERVIEW
>>> ========
>>>
>>> I ran into long TPM initialization times a few years ago while working
>>> on a RISC-V SoC prototyped on an FPGA [1].
>>>
>>> VTPM_PROXY_IOC_NEW_DEV on /dev/vtpmx returns a file descriptor. Userspace
>>> reads TPM commands from it and writes the responses back to it. For each
>>> command issued by tpm_chip_register(), the following can happen:
>>>
>>> 1. tpm_try_transmit() finds no response and calls tpm_msleep().
>>> 2. Userspace writes the response. vtpm_proxy_fops_write() wakes up the
>>>     waiters on proxy_dev->wq but not the task in tpm_msleep().
>>> 3. The response sits in proxy_dev->buffer until the next status poll.
>>>
>>> With TPM_CHIP_FLAG_SYNC set, vtpm_proxy_tpm_op_send() waits on
>>> proxy_dev->wq. A write() on the same file descriptor wakes it up.
>>
>> Sorry for the noise but it is done now:
>>
>> 	https://sashiko.dev/#/patchset/20261220174406.2545901-1-jarkko%40kernel.org
> 
> I recalled my issue with tpm_vtpm_proxy when I saw Stefano's patch
> (2026-06-20):
> 
> 	$ git log --oneline -1 04fe47015d7726b42c34615c124697c7a3537bf0
> 	04fe47015d77 tpm: support devices with synchronous send()
> 
> This lowered the barrier enough to finally do something.

Please also apply this patch unless you already did:

https://lore.kernel.org/linux-integrity/20261113001135.1355215-1-stefanb@linux.ibm.com/

I will have a look at this series in a few days.

> 
> Br, Jarkko

