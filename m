Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788417;
	b=fdqaCSJZc5iAkQxptvfNFZDhpJGX1A8M8NmYdXHVmPCiRg9dUYEx0sWMpxocJbBDAXa4
	 pdzX2ojsEg/WCgXPYmgsRTV1HNGW4SklUmwht0KMf2gNDdKdawOXcZ8HAlgF0h8vcm7nw
	 bq9p5fyKYqTXWaS379UWggVi8qWR6zxbvsUvvmMX7O/q/8VmVgNL+32BJFCBD/BaHphPq
	 xqGFjl7Z8BpHZOcwesc0MuKLxl9QmLsSnJRMwmkSk5FIlQic6pVV/BuYYXEOBdcK+eYyr
	 C8J1aYNu9qhkHtj6gqW8BULYspolQ9TU6W8IZgpZlXOAN1/+Mbu24dz8iMKMq0WTdtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788417;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dlGIFa/2fbzb7s/iWddhmjWBPYPjOvjXrQU3QJxHk+s=;
	b=4qezdNz5EBuFJg/K1zjN424Q0KQc4MCX13ek2JaJm4TVAiIPAwcnKMZMZ56lp/sl59Mj
	 EC+JUxYDK+4RP5mmnYVdvxayfw8H3hRUp9yuAxwGkm7qxa/qWAsZGsL1DZLwAwOqGZDqb
	 4y1pVq+9luXKGjw3CeWtdVPM6FoJblMHSV6OVdSJeuvknM/YEoRqfcYVewNOBPuiimFTc
	 CtamJhaQw87Cp+eDiAUSLBeg16Hi+pl12l80GrtMwqtoLIEd2nlgWy+y+jE2Ptxi21101
	 NhUAO+J4nI2bclyaEZ2VJ7HXJjTYkgrUpkvEVkza07DL1LZdG3gLNZO8nPcEeY9TzUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FQ99shle;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B3E606A31D;
	Wed,  9 Dec 2026 03:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FQ99shle
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8L0sGI1895871;
	Wed, 9 Dec 2026 03:53:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=dlGIFa
	/2fbzb7s/iWddhmjWBPYPjOvjXrQU3QJxHk+s=; b=FQ99shledTdFITEn7FgTjH
	VpmHJyyTsMBG7yAHCC8N9jfuWV9PWYJh/BPqiBTx+tpYPRXQ+BO1W1ukdGep6ZBL
	pOTqM2JYmcJ3XtgDNCXEtm1XuUtn3/4R2OJz1F9zYtl0P6trK4twLNK6j8Drc9g4
	oEFk6X/bJy8dcDwj0G7CFfBI6K/pCPyjaf6EGIpFB5S9CZvCl6GwQI8jTL5Vaqrg
	uWAJnE7anJxItvZBsQf654QYCiZGwqQ9Ni3NgYhNOEQale+KnZv7LXs6N/P1VJdc
	om7JEEo0aZLdUoTRJIRP7X9FQ7Ap8AhLnF0r2xQSh8wa9XcGhEeM+tM0nzwCGVWA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78udvbs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 03:53:19 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B92QO023960207;
	Wed, 9 Dec 2026 03:53:18 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavwcs4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 03:53:18 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B93rIIq9044874
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 03:53:18 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2B3D45805E;
	Wed,  9 Dec 2026 03:53:18 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9B0D15805A;
	Wed,  9 Dec 2026 03:53:17 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.176.108])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 03:53:17 +0000 (GMT)
Message-ID: <a24811139ecb657d3554f5e431c68be832a98bee.camel@linux.ibm.com>
Subject: Re: [PATCH] ima: allocate the new hash table before detaching
 staged measurements
From: Mimi Zohar <zohar@linux.ibm.com>
To: Cong Nguyen <congnt264@gmail.com>,
        Roberto Sassu
 <roberto.sassu@huawei.com>
Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
        Eric Snowberg
	 <eric.snowberg@oracle.com>,
        linux-integrity@vger.kernel.org, linux-security-module@vger.kernel.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261127075732.252471-1-congnt264@gmail.com>
References: <20261127075732.252471-1-congnt264@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 22:53:17 -0500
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxMCBTYWx0ZWRfX98B/vP9/r8RI
 yNICyDD3/ZJZJx6M4cbdAE1ycGs/cA/ZK9Eh8bqegVLWTrf93ffPJbc8OJXd7Cc3V0f+QZKu76d
 EGysnrZJM0nheY4AfdupBh+Gdpy+7ifMOFWlHKfNL0hF93FpexQp5gYNhibF+Cwn0+l7dRVxblp
 eC8K/vzvwweOcxrJzsjXEkZH+GsYPLJnGxXaPD9zD4cPmH6KZ8qiMuw8k2V5HxMbQrP+AfT5NaB
 AlwFYgH4Q78UFkLoljDBEe1kN0vHxDX5htNxi6HCts6ajl5JsKqXn0SnXDtztmOiNZ1myhibBqj
 y0ysAKsrDz1DTJRu3Bp7kWjFuyr5jq2jNAOcGIua3ZQh7B62I/F8ELi9RxS9q/bt9FTRsPbjBpd
 COMZA3faJD3xd8dAc8RvFHIuGhODnv6B2uCcXiadurJrdEaO7eyJUGEbp1hugP8kf0rN6IjLg+7
 Nbm3t1Yjom7lu/KtRSg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b18d0af cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=pGLkceISAAAA:8
 a=lcAAyXrFifh1x_cA0RUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: ywjTzagCnEuHP-OEe-9B0MmvkGorNXtU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxMCBTYWx0ZWRfX1lgyctnQcJ1y
 iivezisH+vxWFo88BaNsIrunNGBdVVA43hykjy6eKTBNFPsmbL6S8HMYEtk2qLBVupJCgeYvL3n
 aV+q9vjsVQa4bOoT4PeH1JDgT4DKFpM=
X-Proofpoint-ORIG-GUID: 2lSe3Bg_pUDv_BCXjlxnxf5BV3EO_L50
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090010

On Fri, 2026-11-27 at 14:57 +0700, Cong Nguyen wrote:
> ima_queue_staged_delete_all() moves the staged measurements to a local
> list and clears the staged counters before it allocates the replacement
> hash table with ima_alloc_replace_htable(). If that allocation fails, the
> function returns -ENOMEM with the entries already detached from
> ima_measurements_staged and never freed, because ima_queue_delete() is
> only reached on success. The entries are then on no list, and a retry
> finds nothing to delete.
>=20
> Allocate the hash table first, so that the -ENOMEM return leaves the
> staged state unchanged. Both steps run under ima_extend_list_mutex.
>=20
> Fixes: c26d9d9246cc ("ima: Add support for flushing the hash table when s=
taging measurements")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Thank you for the three patches:
- ima: allocate the new hash table before detaching staged measurements
- ima: free the restored template entry on error in
ima_restore_measurement_list()
- ima: free the rule label list in ima_free_rule()

All three patches are now queued in the next-integrity branch of
kernel/git/zohar/linux-integrity.git.

Mimi
