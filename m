Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769479;
	b=LsOvVPo05mjnt3hS6vgrsSbmsQ9aeic8JtJ2KI8nxvtSP9jo0bQHDC7qV8OqFp0N1x7t
	 98ejYg1J1zFOZMpu8RudJ0SKnQlD8SpDBG2uTNbVCSkfwKEc2+jbx3NXo2wTgMSlYw4Lp
	 UmklfzGVXzp/wBdIB17BH8+s9We4Mgsdo4NYAENj10fjPY5wEF+hEtC3PtPqjmGoXvIjD
	 HItOdMu+ZsvLYNFc5CjK7s0UuW8gYAAFYWieQbNztPaB3YxbgYt2qPyqJVwuY4ZF2G38A
	 lorB74BAwna5INJB5a5lrM2YzV8NQuLW3rmssT8NkBNQt43ohrd9TxVGL11E4nvPolA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BBqLa2oFDzCPhi4fvK5VAT4SBjh76rmZmmzGuTcn1L4=;
	b=SEC3xXw6matiNwrFsipfB8LvuyXnT1bphuTNj4hp7R0jE/aKp4JAzUlSEiJiLaXHjaZm
	 lHjAfenP56m+vVdVmcZjsbyZMQUEvWQImPBrn5wsv20m+EQtf9Kc5PJYYBrifRIskDGPV
	 i3CLq0UeO+f7kJnKVzImJ2Nfd6RdRcjAhSnPzzDD2RHvz4XDbYpb0i4nvZkQdOn2O72P0
	 lrrYdrkH2mS9aktjljikRBQXgJDWGAYlAb3K7AKCnOqSVTajoITnPEd0tDAndqS3aiben
	 sfN6ThI6aawO0DsqYKoJv1HESKe/3CA0AjE7PgGp+yulAs/ZAcQiXKN396mOpl2ZLZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SmKBvGkd;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C356E606A31D;
	Tue,  8 Dec 2026 22:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C356E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SmKBvGkd
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8L0AbZ246422;
	Tue, 8 Dec 2026 22:37:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=BBqLa2
	oFDzCPhi4fvK5VAT4SBjh76rmZmmzGuTcn1L4=; b=SmKBvGkd8AUJzvBdIN1O9Q
	Jf4nf2rCpDR5YVqBqjbcWdFvWhB71FqyngHHMKQE9ZxKJ4i110xIUsQgkTNzpxuM
	hm3Bd0lgsZnp1aSxnPSBP8vJNfpMaEM6w56xPABIOHf9y40/rCumDRDSfx1/8Vkh
	f2NlKi9pB3k/x7eUXjwyqPHfKN1dRmmoj2C1dgZ0T6Q8NWMra3WCNAvrk3geG7u2
	nK2uPtUTnq2QGh6PB0I2st6cIiQZ9fUHJKNZsbuEAPL/NmTolrHJo+/YT3+bnCGf
	la77S0k3tkgqd7XhXtP8rhA+MDBtgShaxojugToqSWZcbbH+hwKo5/8oBrDVMjcw
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qrfnd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 22:37:40 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KnJJS523672;
	Tue, 8 Dec 2026 22:37:40 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6je9a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 22:37:39 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8Mbd6h32899700
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 22:37:39 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E17165806E;
	Tue,  8 Dec 2026 22:37:38 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6340C5803F;
	Tue,  8 Dec 2026 22:37:38 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.77.162.217])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 22:37:38 +0000 (GMT)
Message-ID: <a81770f167e11928b6625d69296d5f5e4fec6265.camel@linux.ibm.com>
Subject: Re: [PATCH v2] ima: Honor pcr=0 policy rules for buffer
 measurements
From: Mimi Zohar <zohar@linux.ibm.com>
To: Gong Ruiqi <ruiqi.gong@huawei.com>,
        Roberto Sassu
 <roberto.sassu@huawei.com>,
        Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
        Eric Snowberg <eric.snowberg@oracle.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nayna Jain
 <nayna@linux.ibm.com>,
        linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
        Weng Jiaxuan	 <weng_jiaxuan@163.com>
In-Reply-To: <20261207040424.2842841-1-ruiqi.gong@huawei.com>
References: <20261207040424.2842841-1-ruiqi.gong@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 17:37:38 -0500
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
X-Proofpoint-GUID: uU1dR-UWNV_bVza9_O_JRY_Dwv7IVC-s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MiBTYWx0ZWRfX+pKpAy3AeiiS
 YagqX8wR7A/0rTsfABsMxZF64qE4HJc0wO+O0ceuyyTEltJR3WEvW3bFfTmr6yLH0gR3lwJeKDb
 UyVsHwVNwb0//lkx+ykNvqv6bR64CvgS+lx3FqU4uVuO8ijhN3wpvLgekRs5AQ4G20EQhaQWOHk
 bYG/Rj0mW/nbNln4/PCl48lUrnos/XzHE1eVLC/ErLDmfeLCWf5RF7FYWnY/PggmRw4uh3x3zyB
 tCTmzfpb1CfarRdfxDIIrlcUUGUfttPiC/bnKMFIgxF8XwZ/eGNqMbjBkr/kj7dZMQo694mPswk
 TSy9C/CTZzPiF4zU6GQZKp5Jpm3UeyCqfS6J1Zy/uE95vKTd89Z+zWTq+O+WdCHFHuqWY4ZOnOq
 Ox2FupAPhrk6/TQDAwDLpLf4Se5SjjZxlGWVYU6NfjNR6HwnDmW1TkDHl3GxkvithjCJEm8QcVY
 y9R/Yc5pmik8DOFKbtA==
X-Proofpoint-ORIG-GUID: 7xN0U-yhMJ5rR43CNIHnj0AaY3lYhevU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MiBTYWx0ZWRfXySKhangkGHGb
 yVVNY1BU+lGCtvw6m7LIMiGWtZJU5SByvt6A/q57oguvWoplMVSflti+2VUC+67Ug3pCoPQS5Z5
 +myO12m3T9CG+mEN5wiTuAAG+tIPPX0=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1886b5 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=i0EeH86SAAAA:8
 a=Byx-y9mGAAAA:8 a=Yo_BlQ8-wFmzRArpqYkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080082

Hi Ruiqi,

On Mon, 2026-12-07 at 12:04 +0800, Gong Ruiqi wrote:
> process_buffer_measurement() takes the target PCR as an int argument
> and treats 0 as "no PCR given", replacing it with
> CONFIG_IMA_MEASURE_PCR_IDX. PCR 0 is a legitimate index: it passes
> INVALID_PCR() and ima_parse_rule() accepts a rule with pcr=3D0, setting
> IMA_PCR on it. ima_match_policy() then writes that 0 back into the
> caller's variable, and the fallback immediately overwrites it with the
> default.
>=20
> As a result every buffer measurement governed by a pcr=3D0 rule lands in
> the default PCR instead: critical data, keys, kexec cmdline, raw policy
> writes, and the auxiliary blacklisted-hash record when the file's rule
> says pcr=3D0.
>=20
> Have the callers pass CONFIG_IMA_MEASURE_PCR_IDX themselves and drop
> the fallback, as process_measurement() already does. ima_match_policy()
> only overrides the value when a matching rule carries pcr=3D, so the
> callers' value stands as the default and no special value is needed.
> ima_check_blacklist() passes the PCR of the file's rule and needs no
> change.
>=20
> Fixes: e14555e3d0e9e ("ima: Make process_buffer_measurement() generic")
> Suggested-by: Roberto Sassu <roberto.sassu@huawei.com>
> Signed-off-by: Weng Jiaxuan <weng_jiaxuan@163.com>
> Signed-off-by: Gong Ruiqi <ruiqi.gong@huawei.com>

The code looks fine, but I'm not clear what the motivation is for this chan=
ge.
On PC Client platforms, PCR 0 is reserved for platform firmware measurement=
s, so
the kernel shouldn't normally be extending it.

Is there an actual use case for a pcr=3D0 rule, or was this found by code
inspection? If there is a use case, please describe it in the patch descrip=
tion.
If the concern is only that the rule is silently redirected to the default =
PCR,
we should discuss whether honoring it is the right fix, as opposed to rejec=
ting
or documenting it. Note that file measurements already honor pcr=3D0, so re=
jecting
it would change existing behaviour.

If we do make this change, please mention that existing pcr=3D0 rules will =
start
extending PCR 0, which may affect attestation or sealed secrets.

Also:
- Please limit the line length to 80 columns (scripts/checkpatch.pl --max-l=
ine
length=3D80).
- Weng Jiaxuan's Signed-off-by needs either a matching Co-developed-by tag =
or a
From: line, depending on who wrote the patch.

thanks,

Mimi
