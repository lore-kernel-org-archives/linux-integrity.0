Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302325;
	b=MLAFIZHLs/ohs9D8kY9TaubBg1ofbG+m72P1ZNKUWeVIWKVWCQJotM/td999UL0WhNLX
	 j5GiYb2TLQ4lZnxZ7iHkcJPDJFJ7ezwzg5hVh+opiQSNS86ha9gcizXQqyikSzJUyyuV+
	 8LumXztE9Gor6Vto7zC5R1BrvAg+su8yP2+xwD7hwzHlLbK7UsxyQ1ym+Tiz2QDhPZ6yU
	 xtLMRQ99OJdHuPbqqGp3t7x0HSv4aTABw2/dIxSon1Zwam4XqBBnEEOr0wVeRCXJZtkKZ
	 zw1Rnpzno5sSSrDU3MQ6g5Uhf2aMJV2YKvlX/G9M02At1CoZtOwYA1ciRs417RlUi+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xqjAqdOqN7At3wWg88lGOwf63rMNN6hwNfb+3TYNxd0=;
	b=o51Yun1aejRqGFFVPr6tAbZBzu4cUCxDPlNwSB/aBUHAd6xlkm/k7P2BI2FaeV4JLUSB
	 owsePsNPDCxfDHzDY/YMcUxDskL7zHJeqEPt/aubs/mN8dvNvaz6YMowLzo6xfk3xubGw
	 4EUH0oz3DnFCpMiuhXN5vj1GF+lLpkFHWAf/WrbHxI487MxXKdDC0oN5I2eYaPk060wgU
	 iqf933qpl7j715g6cG/rox1zahrQxlUEbN10gD5p3aLDOTiw7v4tBGYy5pCoSrII+jOc/
	 Xn8jE2y1OqEr40nE1j2fr+XNHscAom6F1Oi12BmlNdNu3SKj5hsp0XQY8M1SYqgcP2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r5G99K5E;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0BF606A32C
	for <linux-integrity@vger.kernel.org>; Thu,  3 Dec 2026 12:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0BF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r5G99K5E
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AYps63165987;
	Thu, 3 Dec 2026 12:51:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=xqjAqd
	OqN7At3wWg88lGOwf63rMNN6hwNfb+3TYNxd0=; b=r5G99K5EaPogLv6oj8V8Yy
	w8myOoajIvyiz5yRqhF8XyUzUhyg3cfBTz6Ft3SF5VeV4X6utz4hiY2QFRBLUvtJ
	KKviPw/c7K6dRXQ+PVhp4kQqcI1xEeTyTczNrU6e27cwUMY6GdlT9iA2AteYAvx1
	FjbtyFI092C8fICdvKZdz8qDKf08U+cJJQAtmBUWuRh6thkHpP2m5OKwKfOB+kL+
	/fFXuLznXIx9hi+jIgtjBK03ZWIxutJZ0UCAFbuUa/OfRM+w5yAb7jsFgc910elJ
	8yc2QyXFtM1ROc7zQzcQWqrQ2f66dKF8Nh604uJLDFr5FOtwqtJKaSnbooEFf4nA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pkuey47-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 12:51:32 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJLS71784740;
	Thu, 3 Dec 2026 12:51:32 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa1a75-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 12:51:32 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3CpVDj26935992
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 12:51:31 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 75F8E58045;
	Thu,  3 Dec 2026 12:51:31 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4E38B58050;
	Thu,  3 Dec 2026 12:51:30 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.4.246])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 12:51:30 +0000 (GMT)
Message-ID: <941e6b76d97c3e7fc81dda44802cf3b47f0e53a7.camel@linux.ibm.com>
Subject: Re: [PATCH] ima: Honor pcr=0 policy rules for buffer measurements
From: Mimi Zohar <zohar@linux.ibm.com>
To: GONG Ruiqi <gongruiqi1@huawei.com>,
        Roberto Sassu	
 <roberto.sassu@huaweicloud.com>,
        Gong Ruiqi <ruiqi.gong@huawei.com>,
        Roberto Sassu <roberto.sassu@huawei.com>,
        Dmitry Kasatkin
 <dmitry.kasatkin@gmail.com>,
        Eric Snowberg	 <eric.snowberg@oracle.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nayna Jain
 <nayna@linux.ibm.com>,
        linux-integrity@vger.kernel.org, Weng Jiaxuan
 <weng_jiaxuan@163.com>,
        Lu Jialin	 <lujialin4@huawei.com>
In-Reply-To: <30f23576-e4d4-4195-9f8d-98c080f5ddf2@huawei.com>
References: <20261201015448.2340726-1-ruiqi.gong@huawei.com>
	 <073e15e2db3880b706caf45b9ad069a5aab2cc28.camel@huaweicloud.com>
	 <30f23576-e4d4-4195-9f8d-98c080f5ddf2@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 07:51:29 -0500
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b1165d5 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=fxJcL_dCAAAA:8 a=pgrjZUrBW3xQ2MrI2lkA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX4pZL38MF4A9q
 9abdjCaOtcen+O0e8oC4pzM4a6yXc/orL+hlK+7zbW/YCNcVyLhYRC4KY72avRtPjXK/vgUgjxP
 Mz1H0kanNZ94R/Ngq2umvp/kd2BnG+eO25K2o9RjbyIESOUR23WffrOMAbYdfIBMzjh5ZNExnW3
 A0fOeVJMDEaYlyibGtDv8nAH4iIGkIwhOs8Q/P1vPNGgQT6rPmtnizADmA3GWAsDQHPBgdoIytP
 VtDLf0SNo82pwQm1546Yxe7M58DXu7YXYWpgkvFKag/3Dfyyu/MdLr3S6soxA/OeyHAXvRgqbQA
 W0eTLxV3FFrP2kUVunUxWUzDDOabvy90xy8mUAa619JRQeNiB+gYOa/Lhi4rc3VtYYHV2q3WeDs
 5wTQvJh3eCxpIsYYrF3JUxf96rEOWMH7vb33Vm6AHF0bN0pqoIQjrck1CI5JWqxvAMNpaIvCKn+
 f2OddBUPbW1tjG2IR0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX0yuIOCcPO2i+
 CPp1AkwnLbELQ18xAV+luyTxZXmK366i6s5htxX9xAm1Iu0xeA4egeOWV7BdR2eoOHJLlHyztpc
 KL+daqnpgVzu+bG/kOx46a2/pI+RW80=
X-Proofpoint-ORIG-GUID: 9IBJNyMuUBOJZaLLkvISZVN-pPJLx0h5
X-Proofpoint-GUID: e3XLywFg4OSwIAEfe36FFL-VjYtGw04-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030050

On Thu, 2026-12-03 at 15:38 +0800, GONG Ruiqi wrote:
> On 12/2/2026 8:50 PM, Roberto Sassu wrote:
>=20
> Hi Roberto.
>=20
> > On Tue, 2026-12-01 at 09:54 +0800, Gong Ruiqi wrote:
> >=20
> > Hi Ruiqi
> >=20
> > in general, I think it is a good practice to CC the linux-security-
> > module and linux-kernel mailing lists too.
>=20
> Oops, my mistake. Will do when sending v2.

Ruiqi, Roberto,

A clarification on when to Cc other lists. get_maintainer.pl includes the l=
inux-
security-module list for IMA patches, but there's no need to flood it. The
individual LSMs have their own lists, for example selinux@vger.kernel.org f=
or
SELinux and apparmor@lists.ubuntu.com for AppArmor. The linux-security-modu=
le
list only needs to be Cc'd on patches that affect or change the security ho=
oks
or other LSMs. Patches that only touch IMA should go to
linux-integrity@vger.kernel.org.

get_maintainer.pl should really be updated so it no longer suggests the sec=
urity
list for IMA-only patches.

thanks,

Mimi
>=20
