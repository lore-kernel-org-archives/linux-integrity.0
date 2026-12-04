Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369757;
	b=AQbQj0sgWiFJcs6i/7Yj98cb1axqbbIMh1NGheumLua7+LMrjNrXXP/UF1Ywm0O26CsL
	 LzQry/yb+yo+JrPJgC+vVErxGlhMz+0w3fpfCruJ6pO0xZ62GP+u/rK9Afm8X7moqI28S
	 G3xbOh5NrwlSbNbzhsOcswIM/wDI3me5srAwPRIZq4Ft8RfwqUmKjK0S6MIRSivYAIa22
	 n8posbETqaN1cXVf7Vk40vS2q0+dABdWPVNREu5c+++V1vDhbKiPJF1ktw7m68kt4VU85
	 JRex1Awm4z3QkNlGMj2/b53heMmnaFEon5irQ4i5pF8Q5z+qbOxrQZV8MDat+UEeJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369757;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=fXf46hbogGDLcTqcQznPrbd0wmkZKpAPl8jrJ2u+3KE=;
	b=Tnv9vS8mYR6yEExm2EE2ivnCCIRE+wqV1R9JG7D6t9dmHuk84YH//9CaTeA7IZbcc2+o
	 f1S5mrLRc84mlGWmc1pTYO91a9aIMFmsjw257d16uvS2vg8lx2hzMY4rSQ0kpReF3RXVS
	 zuLHhtv5xWOVrBUHCWuMho6TtWmAt/jZD5//+Fp+DN5usnzKwgymyKEYYDY2l1KIyWPdB
	 /D1iEbGd1LnhYMJl2BuFjI8IKZqyOkaJxhG8O1IDme8b7y3opyMKNS9UqfZJ7lX3CaluY
	 bRZ9KWPsNEHvir4aAFCxiYEmJcbJbJwFnxJ6lfrSxP9yx557umxeIurPbzKQ10BJTTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=p0rXr5Hs;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DE4606A322
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 07:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36DE4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=p0rXr5Hs
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=fXf46hbogGDLcTqcQznPrbd0wmkZKpAPl8jrJ2u+3KE=;
	b=p0rXr5HsyXCsrJwbDamEgtB/PhuDgtUEUJCM7llT/kcibgHZON6cJspfUqjKHKlSWiCvFgO1z
	GGiI2wJcG5+b+/09li6MpXxc9ptU5aX65RhMAKzvWca0SCwOjyYy/vc7tWBwKdF9yFmiIO7vkh7
	an4iAcLN7q4q689dO126IdE=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jgjtQ0vvMz1prL8;
	Fri,  4 Dec 2026 15:34:22 +0800 (CST)
Received: from kwepemo100015.china.huawei.com (unknown [7.202.195.69])
	by mail.maildlp.com (Postfix) with ESMTPS id 4CF8D20333;
	Fri,  4 Dec 2026 15:35:47 +0800 (CST)
Received: from [10.67.111.244] (10.67.111.244) by
 kwepemo100015.china.huawei.com (7.202.195.69) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 15:35:46 +0800
Message-ID: <6d5d43fe-3109-4b92-81fa-b5dfd57407bf@huawei.com>
Date: Fri, 4 Dec 2026 15:35:46 +0800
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
Subject: Re: [PATCH] ima: Honor pcr=0 policy rules for buffer measurements
To: Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu
	<roberto.sassu@huaweicloud.com>, Gong Ruiqi <ruiqi.gong@huawei.com>, Roberto
 Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin
	<dmitry.kasatkin@gmail.com>, Eric Snowberg <eric.snowberg@oracle.com>
CC: Michael Ellerman <mpe@ellerman.id.au>, Nayna Jain <nayna@linux.ibm.com>,
	<linux-integrity@vger.kernel.org>, Weng Jiaxuan <weng_jiaxuan@163.com>, Lu
 Jialin <lujialin4@huawei.com>
References: <20261201015448.2340726-1-ruiqi.gong@huawei.com>
 <073e15e2db3880b706caf45b9ad069a5aab2cc28.camel@huaweicloud.com>
 <30f23576-e4d4-4195-9f8d-98c080f5ddf2@huawei.com>
 <941e6b76d97c3e7fc81dda44802cf3b47f0e53a7.camel@linux.ibm.com>
Content-Language: en-US
From: GONG Ruiqi <gongruiqi1@huawei.com>
In-Reply-To: <941e6b76d97c3e7fc81dda44802cf3b47f0e53a7.camel@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemo100015.china.huawei.com (7.202.195.69)



On 12/3/2026 8:51 PM, Mimi Zohar wrote:
> On Thu, 2026-12-03 at 15:38 +0800, GONG Ruiqi wrote:
>> On 12/2/2026 8:50 PM, Roberto Sassu wrote:
>>
>> Hi Roberto.
>>
>>> On Tue, 2026-12-01 at 09:54 +0800, Gong Ruiqi wrote:
>>>
>>> Hi Ruiqi
>>>
>>> in general, I think it is a good practice to CC the linux-security-
>>> module and linux-kernel mailing lists too.
>>
>> Oops, my mistake. Will do when sending v2.
> 
> Ruiqi, Roberto,
> 
> A clarification on when to Cc other lists. get_maintainer.pl includes the linux-
> security-module list for IMA patches, but there's no need to flood it. The
> individual LSMs have their own lists, for example selinux@vger.kernel.org for
> SELinux and apparmor@lists.ubuntu.com for AppArmor. The linux-security-module
> list only needs to be Cc'd on patches that affect or change the security hooks
> or other LSMs. Patches that only touch IMA should go to
> linux-integrity@vger.kernel.org.
> 
> get_maintainer.pl should really be updated so it no longer suggests the security
> list for IMA-only patches.

Hi Mimi,

Thanks for the clarification. I will send v2 to only the integrity and
the linux-kernel mailing lists.

BR,
Ruiqi

> 
> thanks,
> 
> Mimi
>>

