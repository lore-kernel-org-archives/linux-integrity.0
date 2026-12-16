Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457801;
	b=B7i7xvEEMYu0brPIEaVt7Al1vIDR81LPwgKyXvvs7GQJ0/lyByro6eX+2Lgt4ERks0TX
	 T7gDEoyLISJLF2zxmP0s2JInq7cm0UgbNgULsmiqeX0FgVIl5v4R2JoonADdLpDN1Do1S
	 v3pXSSjB5d8uH7mS/fpwkSHL6peiOiPvGbElyjULWtOALUHYjcTqRh1FqO1NeryYlOjwJ
	 fFrunKqZXHMls6UolqWcDp2K/cwYakmrIV4YACvRfszIOwmEZHmh41PZq1AiESlvUlc4A
	 0lMpal/+HoJVMMGmjWhIs/HHWsgEvhoIIacJcbY/FnVLvutBNb9o0ORk8WiEMII737Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=G+IHzq8UYuzTASjpVgzDup0ZmBizTysPpgsJSkADDAM=;
	b=oaOfHWfZUClxBKQ4d/f29eEPRAfRYsYOqqQ3uVgCCLAAlRYw7vVrOZ3cVxr8+zmr101N
	 mWSrXaN0u2oi70qB4Vire7Bt/93yyMeSK39TAcpAPPbhMeMAmfq+GIT5SQg8cvLqdpV8D
	 5MtF9CdjOAOKjRkJe941IKbD+Eg+mjpRFElNj8V6Prl6+kX7HmhC2LrK/NPCiRYiKWRhl
	 oQ2lIVFQMzh/qd33iSmW8FHrXFHZsxIlmutRtnbszR052wyNJZcJzpxg9XBqGNtVZ5BvM
	 8DxTXlhETjWEAUshS7TQN3m+JKLrPixiXODhN1H0veEPrKU9HUn9g8v5dNYsF0Ku4pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SIN27wTw;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0DD606A336;
	Wed, 16 Dec 2026 21:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE0DD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SIN27wTw
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGKUSvR3431175;
	Wed, 16 Dec 2026 21:49:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=G+IHzq
	8UYuzTASjpVgzDup0ZmBizTysPpgsJSkADDAM=; b=SIN27wTw2YX40ugaHAwNNv
	YfeXdB6xI/Jg4fH8HP82FMgSNYSkXGkqUJDi/3a7WTwqgT4ZKGREq7eiTVq/onT4
	NDl8biimoSoW7qqJkrPl9HWi5NeH+meGOdfIXJTW2dn74wG9XxYI/FlfDZszcVVE
	syb0ljnIcj8ROXoqw7Ve/hArrZrMhR1ZilQbG98yvKPi46kMqp4t7gltXhMoUWfX
	3fxGtIxNChEUBNju9SAKMjqAocbwn9GnQ2vGzQ3KyvV3Vyg7JgQ9KQF2Ifr/41AT
	S/fv/ty+5ObKjd7ONKR/l5XBpj41WdRjdmYAUavFDlDGaV9jhKoONaz/6IWmtb1A
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfy731-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 21:49:53 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK8PA6400102;
	Wed, 16 Dec 2026 21:49:52 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725xkjn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 21:49:52 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGLmvTc1901220
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 21:48:57 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 75E965805D;
	Wed, 16 Dec 2026 21:49:51 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6EA3558054;
	Wed, 16 Dec 2026 21:49:50 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.63.41])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 21:49:50 +0000 (GMT)
Message-ID: <85375dc867b33a59cc40e5ea8e6b5fc74cc27b28.camel@linux.ibm.com>
Subject: Re: [PATCH] ima: don't print the raw value of a kuid_t
From: Mimi Zohar <zohar@linux.ibm.com>
To: Josef Bacik <josef@bacik.io>, Roberto Sassu <roberto.sassu@huawei.com>
Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
        Eric Snowberg
	 <eric.snowberg@oracle.com>,
        Alexander Mikhalitsyn <alex@amutable.com>,
        linux-integrity@vger.kernel.org, linux-security-module@vger.kernel.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261215-b4-ima-show-ids-v1-1-ab25149a44c5@bacik.io>
References: <20261215-b4-ima-show-ids-v1-1-ab25149a44c5@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 16:49:49 -0500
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
X-Proofpoint-ORIG-GUID: SwAfQUYIWZI43_VOGgGoDs-a3T5W_uwE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NSBTYWx0ZWRfX4C7EFLB36rNH
 tuS9rn0rgsgfBePhIAU6w+MhGeOZ+GaNDAsmFdN9UJiBn/dROmQWM4BRuHErf99N/2EUSiB15Js
 aW/BK2hKJZcObOzQ2cQinZHjSibZnxM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NSBTYWx0ZWRfX8tWC2qhunxB4
 8BAc3JXcCnIAKkKmj9S7aAFUYoOY2tAGLt+GDZHz/s5MOH7/V52SVuYZwHJGW/olmuT1o2QN2tH
 shASg8SRFr68/LrmYnmATsEUFJJfesGGw7x5umOK91hEvHOk7O5i2hB5rpOHfY72SS81CRuUrCo
 q2Kg4wxhBXavMsV1ZccAHg+ehx4Ak0bZlSCPVjzyoyQCEBG70AUSJ4LOuF8iVKVUIEfKj5pV1jZ
 zQJIbYn7UefEcFL6morvWP6u5eU0ptBJNpD37lGimjy8+s1pOEPZHU51KRrennpaSaBo0oZ7KIb
 k7yQQPcrsPb1QZKT3sN0p/EF/KE5LxPoTAQirh3YYTURLQxFtAo9zBK3jvvxhMH6X3AuwNu+fYQ
 b9GxQwC7yZTbpr47kI+D8Ls4H2ozWxXtl8QTleYMQjuSyy7dARcy3kf7PY/lZtTU7ZnT4XfFk4O
 AUC9I0J/RhK3ph0ODjA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b230781 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=gPwQcsSB4MzWNLxFhfkA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Mj9XTdEioWuPxjGtpQXgHNPEwlQdcJQV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160085

Hi Josef,

On Wed, 2026-12-16 at 15:18 -0500, Josef Bacik wrote:
> ima_policy_show() prints the raw values of kuid_t and kgid_t, which only
> happen to be the ids in the initial user namespace.
>=20
> Use from_kuid() and from_kgid() instead.  No functional change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

The patch looks fine, but what is the motivation for it? Reading the securi=
tyfs
IMA policy file requires CAP_SYS_ADMIN in the initial user namespace, so th=
e IDs
displayed will be the same as before.

Is there a cover letter, or a link to an LWN article, that explains the rea=
son
for the change?

thanks,

Mimi
