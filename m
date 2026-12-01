Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102126;
	b=C0CH0S7SF5/RaGHjXuaSlrubTrRVjum3z5cLwW1/epsexFEIzI65HX2P4JdF5qymg3fI
	 K4tHwFIBOZkxuJz2r5UlYDxPOMkp3TF1icusfzOJW6TOHtXYr1hPl2gnuf9qh8bZkTEnG
	 IHW6sA32uNT5JedGo8EaCAxei+kAkRU8WBb4lfmwueBV2AreFIDN8me88jikcOuzke9Fu
	 X/Zc73p1fuMflaHtNONDAWJHorn1TDb20PjL5wssGZqHr32EK1Pf0VrM4wd/3Sn+LCdP/
	 6LXTBCfV1S3f2ZfmSOTO9Y8EhHLvhN+5w9nOr7uSG1LyHCVfjcw1Q03navQbm/wxGQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102126;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=;
	b=5ivXBCIz0xSBEC3tCOSTsG3eJq3pflyAGe8cPvjOUJgi9uNZRkfc/Wk/5JVjLcedLayM
	 5NcUklUc0KkclfX7fRsgCUkeXyzmqkdszKUyDOVxYXuPKwczdcUltWj4JqVGKbHGKvQAH
	 H20mL7TDexz2PFBqvQp1eQQJNGmKyCulBQfMIWzAvpNUbbNMmv8rRko7VOUAGJk2s72Bo
	 pqj570sJMQFEZ+lYcjHMal98jXV36IA0/mDeTJNlt6Ix66iQJPjUJw4sGD0KbtUbQtV5M
	 cblHXK5XqvzHJnyKLJGmoLBH0MfICG1pwfQwedawt+dw2oZjE6nU6tobWZZt8qF/kOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyiFWWai;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4ioZ9P0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFFD606A31A
	for <linux-integrity@vger.kernel.org>; Tue,  1 Dec 2026 05:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyiFWWai;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4ioZ9P0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KwDI2580270
	for <linux-integrity@vger.kernel.org>; Tue, 1 Dec 2026 05:15:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=; b=WyiFWWai4rfdGgdf
	Jx8K6kErIMltNOESbNNqTpAX3rMXBVwMTM9zvsqa5ON1nrCfdWdKLOfglpCILnjh
	OJ8LQzWhaxaD7jLuNVoFt6RHmSHcH5O13oX1MeWF8D1HD8b9zjq9I32W7W4im5KF
	+7vsdnyErlwnZsaq3n2kNGjqw/fd+HhcHo29iAVysc7uUhYpSB+MTefcBZ5iBhM4
	GFy3ukZ7OsbnUumswsCJLb59MR31yuJdNmFM9D9CfEpvj++VFFCu8cT/p8EA1KXq
	2ZEOuK3TQdPAFYq3Cabsgaj1juQCmWbqSlw1cOAMHH6lTs1k9SiB64HqFGZFXGkd
	o+qKJA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3jpmh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-integrity@vger.kernel.org>; Tue, 01 Dec 2026 05:15:25 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1485117a91.1
        for <linux-integrity@vger.kernel.org>; Mon, 30 Nov 2026 21:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796102124; x=1796706924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=;
        b=J4ioZ9P0/AP9kq29/eQkwpJyp/eQ9cE0QHODBMGcnLDmsPBE9EhL75SyZgLy9CGIwx
         UZwQudAfJozwjYPvNbn1GHqB2te8VRhC13n1VEUElXKK2/qwfdnSS41m2MDdE9adag2O
         wLWalpus6MPQH26VXTEjb3vHpHP8AJHR8svS5GmO3vwYdGBNL9JXfTEcjrFIiVBCBbFA
         1ljICs/+nD2iD/p0zgZQdGVZoUi6kNYKPme2hs1gQebG0Rknzyi0HpTF8yZ3hMldGYfm
         sOHJPxvs8fzaoTl8k9KTRaHek7Ginm4t0d7iZJh/tAOTr5hSfBxcHhBMWpd3iOYR2FSg
         Qm8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102124; x=1796706924;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=;
        b=EzWcteXIgu1Uz/aB4AhDu97u6WoNs47XSBumJrQBlUoWSOTKqbNY9TzSatpoFVg4pw
         N9k21OM+3SLVifa2LJbeM047jzZchCcNJRj3MuIzuCtqkY5jaa5lCMU+TWml68WG59sJ
         hVx9KXZGlYCQ2BZ4DfLeG4qXSLNGGBBuNf0lAMS6g6XUHZkVzfMK9b6a0Bq+HTjZy9py
         ffGhhjvY1XdZDgsqswWmR93iFTGei+SdCMs7VQEF+B5mqufefymJqqY8RDlTgo7hyidr
         Ahgu/OuAffwEFZ3Jw2io1b85WFy5D3WNSOKAkVBxORCNirR1mrxxlrSHLPUIuqH2xr4x
         1bzg==
X-Forwarded-Encrypted: i=1; AL+hErGgLjg3W7WkMnUyPBIk2ucrHJddBBjYE6up4vnXpyKXEO/aw+QPEqDWyV9qBQ7M9tjKO+fFOR8/3Ot6tRYlULU=@vger.kernel.org
X-Gm-Message-State: APuU4Z84sM8xYdfUroxTHIGfrHAEIK7LXPKGTaGPjInAlBo/C6lqTnpr
	XhoxnoiK+oa4Do7S5wTpW1wPiSwd9KdXHbiZBMUZxkSI+w94COM5tKPU3Io9zS265t1cmQ2FxkE
	X0j/zFx7iRQmgaC0ldbLtozHf5CpAzL2L5YGU/NVI51iRCftQobqnVeNaUGvY7x0mPjIi+54=
X-Gm-Gg: AZFdTZegE7aSMKuFraLf5IseAiYhtpPIVnEkJ7M21a7u2a8VReP8KIYq1skABH7T/21
	LoLFNKwAS5cfjgDgJa9ya8wGsbasRCoWJrdMqI9QGZ0uovshlhgxV9RjXY9XKJqAewBkArSxvT/
	kM9dy2UL+nExCK9M6sUOw2ueekJaFdqMkfmCbf+r7wDFFWa+QNnb+diW34M2A6veZ67NcMQ586A
	hKrfpB9DBTc6BlZhTt6b4e7qxcMSQeIKF7hF9YtmJFB43yhLjBPeZ0wDgSnNXt9YUMEL7C1C7QN
	R/w5cFhrj590AfldMYQBDAqHpabZCMr0GRXlPyoB3uS7PH8xgddROzn8sxX6axhSe6MUAtmCxal
	KdTteyW2DTtucLDMqhUkGDn7nOH8zKYKCkPSB08yLjIO4s8Hhak8WQk4pS3QlVl3nBZj/k635kI
	6tiCY=
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b41c95967emr36994983a91.45.1796102123946;
        Mon, 30 Nov 2026 21:15:23 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b41c95967emr36994954a91.45.1796102123523;
        Mon, 30 Nov 2026 21:15:23 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a33fsm56597090a91.6.2026.11.30.21.15.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:15:22 -0800 (PST)
Message-ID: <6a053fc8-d646-418c-b885-23876b617921@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:45:18 +0530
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
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jens Wiklander <jenswi@kernel.org>, linux-arm-msm@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
        linux-integrity@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>,
        Sumit Garg <sumit.garg@kernel.org>, Peter Huewe <peterhuewe@gmx.de>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
 <aw2nAsAvYvMolv3X@kernel.org>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <aw2nAsAvYvMolv3X@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: LdIi737KbPkUxKBBHCbWvwdt4N8tbfcQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMCBTYWx0ZWRfXxH9jff932Zyw
 2OhMjpe4jhmBD0ciOhyGLRvxSpOpzdLihGSfPz68d+OVWAfGJSRC+OeGkR3FeYg/32B4m+ImhJS
 ncMe0tW9krWZiCFw+hEgqI/c1isHhwf7MTrCcceCV+PvdkkSvCASPruTLGm0NuXiAbObBinsj6X
 4wMRGYNusvpyGAxg9RDEmOX+larWoQqhAbk6f7H13EZu8WgEsiQgFvjw6zlb656eSksepN2qBAl
 OtzF5MAzWPIZg1mC8cVY0C8Q1P9CIOLZVm7VPZS+rH5Jt4IazMQD0I7eR2RArA8BfpwXm6Jybhe
 VK+7q5RywJHjUuscZlKW7rA2y0psmnf9dvNXN79j/0MMO3ccnc0WB7P1ILvHjOJ7gqpfUckGUlC
 5jK4WShnFgE7yb5YMGA4eDXhhonETS1rmDQXdLtsBpXaeMSj3t9L7sptlJpqWZQAI3bNrdyXG9R
 69NF8kcKWPghQ1bdMWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMCBTYWx0ZWRfX6Fq/AtwRU+Yp
 Jrst2yCf10X3LzdhfHvMs9TRmnUxQahFmAfZS2q2g6XR2RNtTEuU4hAPl2fc0EkY+sZwdrC/MHY
 yxycoKl5jMT0JerzfgbKp42iCgmfZmw=
X-Proofpoint-GUID: LdIi737KbPkUxKBBHCbWvwdt4N8tbfcQ
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e57ed cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cmcjJ67XBXA7Fmqbw2IA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010020

>> Hi Jens,
>> FYI, The dependent series[1] and this series both are now in ready to
>> pick state.
>>
>> [1]
>> https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
>>
>> -- 
>> Regards
>> Kuldeep
>>
> 
> I thought that I ack these and they get pulled through tee tree? Not
> sure what is expected but this looks TEE patch dominated.

Hi Jarkko,
Yes, you R-b'ed series[1] and this is expected to be picked from TEE
tree due to the dependencies. Likewise you highlighted in older
thread[2] too.

Jens will be able to collect your R-b tags while picking the series as
b4 will auto populate it. If needed I can send next rev with tags added.

[1] https://lore.kernel.org/all/awBEwJf3CIjTvtid@kernel.org/
[2] https://lore.kernel.org/all/athuhfkfGPZp_YXT@kernel.org/

-- 
Regards
Kuldeep

