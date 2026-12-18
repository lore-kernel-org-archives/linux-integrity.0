Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591860;
	b=D9CR8/SPf+d7xOyUG+/MvsaqizPTH0ltR+4vceW8Rv8K7MfVFdlQ8G4DP8QvBu8AJ/dt
	 o+/ZJemxuTLfN+YufPCo8w+SJTSSlZfxs90rQuCIevRBl3unQKmNNT7+fDknhPzH+8r3y
	 66DMDPYped7WT+RdvrITHgUuUtWVEoCaaS63XistJK3ZLvgElqVuuc6yvR9tgq9sdN7bW
	 FGlsRJARRtMATGAMdpdzHCYEhBj5/94KV4QZ1vZVPprLoPbBotIZwZnItBbjdnQLi/I9h
	 b2KGahaiFx0Ip+98vuMB1kp3bpWgG3oTvJUtjjxmFcEB3tHu8QINsm5FJOiQD3w3tJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UcNxZV2N8M8/UYvejETng1JoadMkwoFM32Neu5aoYCE=;
	b=CKXqMcsuy3JJ1g9aLU68I4kXqsyZootfBg4I93vb5beQ1qsLnI3MKo1qvgPxsWv/hfXy
	 krdsS7bO/486g/0+T17EI0VdS9hGwWqsLMGDpqzKArWL5rW7G5bJm+C7h25XI/g1ypxxC
	 n+qbLaZoJ4VOaFN61kLrVpQQ3dGod35ZJNqw1sqH6C5qVJdPGllcos3KIYFpaOlRy9wBo
	 tTaozclZldwWHZUPoz4AItz/EiiMimAIPKPZp1S7IUxEFYl9CwtAlRBy+Kj5yogcD6B+V
	 lbWJgJrgnEjJyiSOhxO9GjUslOtBZ6A/AhqFKUtJL3jNsYKJtvLI0kXyozMQWHBaBSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GBor688M;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93321606A32D;
	Fri, 18 Dec 2026 11:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93321606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GBor688M
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7UGra686176;
	Fri, 18 Dec 2026 11:03:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=UcNxZV
	2N8M8/UYvejETng1JoadMkwoFM32Neu5aoYCE=; b=GBor688M/r+vUp+FofM9ul
	FBzH4i57BuE0Ur8uqEcM+pvcVTksFktil76adHntiiqHGY+iP9q6OZuPtQ+CvyuJ
	Y0f7G7HE/j7tPRBbyD97bXss0REy29ZrhuMzgs6CHEFFSXGlWh1lRvHMiFknwilg
	0zbwhN3n3HS/dygTubTmRowA9ozUgLafh7+bIaJIVF1zPZXD9F0IdzCwxFpPI9Q8
	Oeh82bfJqGK5cegx3kPo3iAimfg4oCkUHcbNA4Qec/2mVE/3FPVhT1qD2cnQKEET
	YYZc/+efLOf7fNJZIPRMihZORflWFnJzbzp2HtcosDVZA2Y1er7uzlaBRV9qhZkA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwrbpx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 11:03:55 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7YTKL003261;
	Fri, 18 Dec 2026 11:03:54 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmdg64rne-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 11:03:54 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BIB3rH519923688
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 11:03:54 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B1BE958068;
	Fri, 18 Dec 2026 11:03:53 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B67655806F;
	Fri, 18 Dec 2026 11:03:52 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.145.71])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 11:03:52 +0000 (GMT)
Message-ID: <c738f5bd22a428cc09d1790730f5b7fd79bfcd26.camel@linux.ibm.com>
Subject: Re: [PATCH v2] ima: don't print the raw value of a kuid_t
From: Mimi Zohar <zohar@linux.ibm.com>
To: Josef Bacik <josef@bacik.io>, Roberto Sassu <roberto.sassu@huawei.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>,
        Dmitry Kasatkin
	 <dmitry.kasatkin@gmail.com>,
        Eric Snowberg <eric.snowberg@oracle.com>,
        Alexander Mikhalitsyn
	 <alex@amutable.com>,
        linux-integrity@vger.kernel.org, linux-security-module@vger.kernel.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261217-b4-ima-show-ids-v2-1-815be5f27d3d@bacik.io>
References: <20261217-b4-ima-show-ids-v2-1-815be5f27d3d@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 18 Dec 2026 06:03:52 -0500
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b25131c cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=6mXwUsK-DJQG4BmjnEAA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: JLFqgqElQei40U7bkZvBd_VZyLMdiwdr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX2t9afB0O5Z/4
 8UfMc4HXf3UNKTdtgBBCkTQ2bl8ZQwdUJDV+waAeOT5IpRRsSTlXd1HgyhAd5prStyNwuLj/B36
 BV2MZrAbXEgSAT1NlaCj3zZh8bIdQlI=
X-Proofpoint-GUID: 6cct8PvyxCA4LjNsO50FZavkqeuCOEBa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX10/kqbOhOHZ3
 H+f8238t60f2/2GSXt3cW+cpN6d+F0qTF4Yyl5Q3qMJjY4hvN8tYmXmt341pedB8kV1AciS75JV
 4Fx0GOqBM56bKeKnR357foCl76BvRzYrg97tYrqEfty3nSvU/nz8/Z/EWS69CFNrTaBb1MLJhRE
 u/5tt8/HOA5nZpTnJVtmuwFJaCwMxsazmuGpCiIue3MNOtUyBH9oQdsikS975mCTYYo82pWle5C
 rgR9kxBoOC7uUnX0RG37jDRbO3JNcRt1esyq8pSuqOXtylfNOrP8Ufhznc21liG+lgj7gVdcMhQ
 rZE5y1mpcyyWTmsOoflUHm8bcLUn2N2jaAiHRNUXznylMpIg9RJBlaJFu9roi2+VXkfuo5e5fop
 peV4PALDnZaqb+78bkCBCVnSie13fbra7vieAixwV0zMsJe+AaGT8f9x/zzym/1u9Mm61Thx2WX
 jONhXI0sMknU2GOG6Qw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

On Thu, 2026-12-17 at 10:34 -0500, Josef Bacik wrote:
> ima_policy_show() prints the raw values of kuid_t and kgid_t, which only
> happen to be the ids in the initial user namespace.  Use from_kuid() and
> from_kgid() instead.  We have these helpers so that we don't have to audi=
t
> all the users when we change something about these types.
>=20
> And this prepares such a change.  With isolated user namespaces a contain=
er
> gets all the uids and gids for itself, and doesn't need a range of the
> host's.  kuid_t and kgid_t get 64 bits for that, and the upper half says
> which user namespace the id is from.  So the raw values don't fit in a %d
> anymore.
>=20
> No functional change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

Josef, Alex, thank you for the explanation and updated patch description. I=
 just
pushed the patch out.

Mimi
