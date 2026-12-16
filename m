Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465415;
	b=yko52vmU6tAqfcQYNkKhbncCKjQu3Ve8SX/09Om4Z6QXn6qFBSITJ4p2bqxCU66bgVZf
	 7Y5o/f3FwwjgOnucg0Ez6TiQC28NCXZvN3VxXTHNMjPB+h07ZS6SruN+Qs/+IB5IfBCI7
	 N1KvI2MRm2DK85QSeeTvfFdCM8+iItYFNumoxhdFvWiPICam0dsa6FAfpixU9n4cZGqz3
	 s3d3BAppp2z1vsmgBBbE2rh9focG8L/kuhRE/LuY8CZpzlChV76b0JofiNAsCzhr2Cost
	 /BnpX6Pzebj3/bEyCtlfnMS4SyArmfrtukDLP4EIqU6reld8r9UNd/+d4h5n2ur4TjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465415;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XiuM8r1jBvQXbNeAoDqGS4bnsXYrJhBgVATQz3Ig9co=;
	b=TZivDolXifm4hupyt0bTc1HL0nUQxNCws97MIJzxSuT3axRJ+kxzCN2aiCIhwtZ956IS
	 F39IIi3vQBtoLcS1mjyeKR2cNO4eN2y50aahHfIe++HIhxInhe6b+EU4H+2rsl9jt/1Z4
	 XOru84fcz0jZbPNnxhMjkGhcFpSI+63A0donmZds1ZrJjhcJIezXwElSCI2OvFAH/EEcq
	 399/lVwxD6ZyeWXvxRb8MeTMiy6QL7FdWjuBxVFIosF5xhV+xXng0rcCTFc7Pj5SQGtMN
	 SFv1eOi1iji77YUFAoU8I+jG56O3jErRYexp0Dff6QqTq2X1geHymBA+9y95d8iCYmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QvjEQonO;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE05C606A31D;
	Wed, 16 Dec 2026 23:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE05C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QvjEQonO
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGKUS3T3431175;
	Wed, 16 Dec 2026 23:56:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=XiuM8r
	1jBvQXbNeAoDqGS4bnsXYrJhBgVATQz3Ig9co=; b=QvjEQonOPCXTBeZ6XX8QgY
	i3v7rYkrTEl7aIBEvUDy+997IaIMEb3KN9OXMKsuDzuhh7E0/3OrVB93wCZ0bRNG
	DSgsiUotHnV6H8GyR/3hoqU/fOHtZ4n7BQXPzYYeS9AdNANP6/m6PD/H52sg95Zo
	BbFjdElIquLaXBFewdJt0jFVPLHOaVoAqp1f90pe+mpKN9Vi0fppqAthTr28bPl/
	I39pTh9JUXPsIocwvjW8+Pywy5IyqNIOuJGMQGUBTHhjCDUWsJnEc5V6pJ0kwes/
	VgzZl3Q+7SXKF7p8RabO/pFzP9ZiWSNCs56tvgiPfgMUMkZGl36nslac6pzxfZ9Q
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfyhgj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 23:56:42 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK8OHJ3864128;
	Wed, 16 Dec 2026 23:56:41 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvfbbbn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 23:56:41 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGNufqJ61735238
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 23:56:41 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3313B58065;
	Wed, 16 Dec 2026 23:56:41 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 77D4758057;
	Wed, 16 Dec 2026 23:56:40 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.93.167])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 23:56:40 +0000 (GMT)
Message-ID: <bee2ef91348bd2a7fa081f969b805ecf19ede760.camel@linux.ibm.com>
Subject: Re: [PATCH] ima: don't print the raw value of a kuid_t
From: Mimi Zohar <zohar@linux.ibm.com>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Josef Bacik <josef@bacik.io>, Roberto Sassu <roberto.sassu@huawei.com>,
        Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
        Eric Snowberg
 <eric.snowberg@oracle.com>,
        Alexander Mikhalitsyn	 <alex@amutable.com>,
        linux-integrity@vger.kernel.org, linux-security-module@vger.kernel.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <ayMJqQ8tNQvMmQ7x@hallyn.com>
References: <20261215-b4-ima-show-ids-v1-1-ab25149a44c5@bacik.io>
	 <85375dc867b33a59cc40e5ea8e6b5fc74cc27b28.camel@linux.ibm.com>
	 <ayMJqQ8tNQvMmQ7x@hallyn.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 18:56:39 -0500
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
X-Proofpoint-ORIG-GUID: YbNH-pkCtdTKeYlDySXjWwye3yIkTV6M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfXzjqd4k7quUYk
 eeA6K9965FmmgiSD/qSyp2SpIVAwFyy3H3mtW0TL+rVHY14li3L+LcTOlLpONYqRIoCBgFagD5k
 AedcclNw74AA/ojgFredbIj0OaVgCyw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfX17gPr0/32f1T
 2VGECSJcBVwdA6kXpQhKaO4eqNWDokQOqHuhRKFg/I7CVbKLkZv+VU1Fg5E4qAkSDRxmeuZ9B0b
 Gf62dRNt9LfDvhaaWLAW2oXF7F888oEPVGQZOm9aXAtu6IjIWZbB7CkoGFUgAifwugc23vp5EYy
 82SNwhF6po04s4H88gP3kOztDnmS6a6uCYtqRsRmtR0FMMvlD55aVI5JJjh8+PsgMIIwfULsmWt
 4ibBP6XPKYmdQkr6BFkZeH7eHrhOWt/NUiHcHTvOGtIVbQcZR1X6u/FXUzS8nJzUPPNhQlzHmBJ
 da8IzVbk+vhX3X8/lFcivsHT+skcoo9XilWLoWRRm4VcpUSFnnNFS8+2eRKM784zPh5O+bJ0OR+
 cWRXMtenf2JatPQNCDQ4v7Ws0uZcNc1qX+BD4Q0tw645ZtgxxswznH5/FrRHRhl6RRXV8fz6Tat
 mZnc1ZQ+ihaTr1dQjSg==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b23253a cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=UmUhAAQtpiCGfr4elRMA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Hp1sdhjWWAATC-gMuaVm1rWVioK5sbHS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160093

On Wed, 2026-12-16 at 15:59 -0600, Serge E. Hallyn wrote:
> On Wed, Dec 16, 2026 at 04:49:49PM -0500, Mimi Zohar wrote:
> > Hi Josef,
> >=20
> > On Wed, 2026-12-16 at 15:18 -0500, Josef Bacik wrote:
> > > ima_policy_show() prints the raw values of kuid_t and kgid_t, which o=
nly
> > > happen to be the ids in the initial user namespace.
> > >=20
> > > Use from_kuid() and from_kgid() instead.  No functional change.
> > >=20
> > > Signed-off-by: Josef Bacik <josef@bacik.io>
> >=20
> > The patch looks fine, but what is the motivation for it? Reading the se=
curityfs
> > IMA policy file requires CAP_SYS_ADMIN in the initial user namespace, s=
o the IDs
> > displayed will be the same as before.
> >=20
> > Is there a cover letter, or a link to an LWN article, that explains the=
 reason
> > for the change?
>=20
> And again, as with 20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io ,
> the from_kuid(&init_user_ns, kuid) is effectively the same as __kuid_val(=
kuid),
> just with a bit more work.

Josef,

As I said above, the patch looks fine. However, I don't understand why it's
needed. Is it preparation for changes to kuid_t/kgid_t?  If so, the patch
description should say so.

Mimi
