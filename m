Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867680;
	b=n2f4CjmYHO7FozWbZjnO9/XkGBOwgkNrjuy8ovkU0wmNA3puWGelqfN95KhKEn67LMfa
	 jfQz8y4SwacX1YYM8KH/Chfvw0wJc9TWiS9q5inZ1QkcKYJpcq4MUmuP5LCdDaK+itsme
	 u92QeJBQYytE3kLWCggDhRsu6ru/1i61SXmtBr5J20PLLENAmg/CBTj6O+GIVIqjezvpp
	 P6bd9iIOnuBHmiQC2JsVs4Ms3pDcibWZxma8MVljCKE03arxZu4fS+CqMeS6szlp1TF23
	 Z7ih2iBtwyLZvh/4WqRh9a35VK4rC1mjAEXT4zQvUGD0AQ7AuijumCGgEBB+rqxGVHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CDFzWz8jimS0KQ+zKLdZyJvSUbzYMA/shmWBbSDkj5g=;
	b=ORa9cozCwa1JR2N/RLHxHr6XMRJGBUTUTtwk+h/Ek1srn+pS9eP6JpSDMTBWOnrhYMhf
	 8tYxsuQnI8Xxo1ClY81Ot2+pt/BbNRkiduu0bz1Mr4LbysfdL35bxUuF/umI1vB/MYrlM
	 mlqofAzOywSVQ0eVAmhEVc9J1uwAV3LXpIAZEqvcO7Ca39zFR9WWkWg6ZRZ05dx6FjzAU
	 Kxex+xSuU12dNm/MV6+GAGkOlHdF5YJZP1osaAu6UfdvA7XMaHzAGcamGdezKlWZlRjDm
	 yhbDJu7hwfNzKG++uALHuR08IdWXPjmU6Y/Usif6DXY80QvWqzhHe7Q4TbS6Ay84X1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HCVaCXvS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=St30JzuK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB75606A687
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB75606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HCVaCXvS;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=St30JzuK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQNhP874775
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:41:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=CDFzWz8jimS0KQ+zKLdZyJvS
	UbzYMA/shmWBbSDkj5g=; b=HCVaCXvSKv6HiWrtzGc0BoSjoxRqK72XsbtiUw53
	3W63TUFpEf7DqUYuxncmSGidQBbLwD8OTE7844M+Pw9eiL7rWpaVXEXjxZta58Xn
	hWCHGrCVL0Y3dXpZf/sVgdY3QrwcKBT5+Dk+EPJA51dD8O9ZQ1D4MRBrk61cBMgK
	yTGyYp2fbPnNW11RTX+51aO+JWBaER60XtfVCDJCsw6pRQkcV5XMLXExzvzRgm+D
	XX4GyrW9/wqixKjxtIboAdROZVFUsqrNjtjFL/c5NR2DvIIPzwwC5LGsgVWM7jdA
	6Akr7Bc1nH47wliwG9RIFDaf4m99OFS8aJGByqRMVs1GKg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0xaa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:41:18 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37beso1152351385a.1
        for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 07:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797867678; x=1798472478; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CDFzWz8jimS0KQ+zKLdZyJvSUbzYMA/shmWBbSDkj5g=;
        b=St30JzuKDWGbTTeLd2ATrxJ+71ptrzD77alZ9ipvxR99nSNMHnBiao1f+y2+CxknYb
         81zH2IeGFPXsZ7q7fc/ugGkJECcgwS/M9PDn5GVOxnmZKi7sJkwtezt++MA2OhouGPAl
         4eIa6Mq3C4Yy7yhOYE6ZefBRWkCDtSHRzBqQkWggvawBeaWhxIotrgugVmNn+Kf8FQa1
         6RXLlpnTbFkfuQs+HargINHcILklgz8nzssBA7bMz3+fjXy4PRSifC92TnCnpdWpWUEp
         m9wSiccmEJ21gXmrw5KLZ9bCTj/1nEAS7HHbYLTm/OaeuCnLFdpkH21cqhUGw3xm5QYH
         gPPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867678; x=1798472478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CDFzWz8jimS0KQ+zKLdZyJvSUbzYMA/shmWBbSDkj5g=;
        b=RR54cIcBu4PErEDzsEUiXr2XqLZWh7w4pXtgNOeErL/sdO+E4K4iugf+EXzc5q7gHw
         cm3MOKrXeyaeFJQsSxgZIyD1mUkkmmIvbXKBxTuRHYM6wdNvIVMtDEM+fVI62cbvFPfa
         boJ6XsscWEX+T0C9V5TpsPvEVmggO3uhYwnSNDIo/JrTPqCp1HiaJQPyTiBQitpJj/cC
         OyCEnMpYUsaW1cVzuLKJK5VlJMWK3/B/9EqpJaUfer0RZ7S6FvslaTs+67YPXTbVq4r1
         wSOmXXhO2Y8oNbWPNT2ak1gelVIrS6QpZhNFh0xA1QF2yRyHLYlwapbl/0eC69FEEQI0
         KsXQ==
X-Forwarded-Encrypted: i=1; AL+hErFrvMzsBASJp5cYDTUcyEp5AgHK0blaEhIiUuWhi/Zhu0m9AzbsE8KGi+7LRTe6q5pZoUW2n0GHIocsNM7PtlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPwWZsoKCA5irA6XsPAwAcTKZEV+tGFPyclT7xMokjUSJbwR6r
	CCL4CSIqFlRiPnl2CVgLjCZLYzR+K0+c6fZeG8lNl4ijh5R2liBVnrwAgZpBYD1MnOlyN04S6LM
	c8nKxSJUsT//fMQTzTxJ8Fbl+gBm5E2OPyC7ED5naA37lrD3+FO7KEtISED3uZyh2HhMsu+E=
X-Gm-Gg: AZFdTZevaYaxJCyflpskq4zRqlRX6zSmXJl3z9sM0zYm37cPF10+EVLsP0q+G3tBVYb
	sK1qpAq60TFgg/HL+/LiAlylft22Bo3KkrR0s+2JJs06CONBJX21eqi9HYc8PaR6pglEzdgye6G
	krcDABvDP2uzNBsOlclznrpkgV4aOa8rWqcO1IUxi5P9kw5n6+jjU/zIWgeKfjJmJAd+HYZxLvt
	TOsMEv3r7/90jkFOx3WcgIDTnxTOEVK6rnnD88RgKjcMxHJaA9wPMe2Z5GM87iYKAcHfv0qX+rU
	HgPg14ks1wFSzB/BkQ13mSE+7AHYOHPYKNU1gZZYElld/gX6cpNb4KOlYNTeMBNBLrgzG5jI1iF
	g1E7gZ0rrQmQliOWMhV+5NOt0Ct4wy1t2fSZxN9nCLSU6eQcP6J3OmQ1MEjsDHfe/Gs6SEy+E7i
	7LeGp5/u0rzrLSBpVHf7pSu/jnJcrtHKts4sDUaA4lUOw8kg1XOQzFbcn9kNxHC1vcEggpeeuJ
X-Received: by 2002:a05:620a:28ce:b0:94c:9193:af3d with SMTP id af79cd13be357-951dd0dc35amr1452419985a.36.1797867677889;
        Mon, 21 Dec 2026 07:41:17 -0800 (PST)
X-Received: by 2002:a05:620a:28ce:b0:94c:9193:af3d with SMTP id af79cd13be357-951dd0dc35amr1452413585a.36.1797867677335;
        Mon, 21 Dec 2026 07:41:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a85bsm1489520e87.72.2026.12.21.07.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:41:16 -0800 (PST)
Date: Mon, 21 Dec 2026 17:41:13 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>, linux-arm-msm@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
        linux-integrity@vger.kernel.org,
        Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/3] Add TPM support via Qualcomm TEE TPM TA
Message-ID: <hf4dtpauttlxyeilhn462nwe3k5mkefuztzgqkkwd4z3auyzae@7e7xbvsjk5ah>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfX7pL/tsz/MS1O
 RokrkhPh9qBPVoSIWgASqxnIEmhlW5UWgmbrX41ofi7Mdx/4jZ/98/of4LhDmx7O/V5aXzal81a
 uQ4ZmlkoFLMp85/2ykhJyLL0K5ppj29C/Sg9iITECw+uTDGWFHiH7v0o050GBNBF8eUN5yf3ypm
 WINIWSRfFCzhe9DrJerYT8OlTzENoZBGF3WGvFh0y/rx9eKUyiNGyuxuwWqlQM7XdMNO7kY1AWb
 ClvyXIbh/O5dWk1InE6Sc2EFIYK0IXpvoBOszLlzf/sIsUJbvwIfBR220Q0i+mldv83Tmriy8pe
 WaSgmYNCgBmKTI6fLwtbuRlD2+/o2gmFh8cppk91OD5wviGg7eXteMD7BjfGtnVsm0FZA5mqWfm
 rp+Q54t6NqaJ5qoTUDrOfrAkhUlFum+fIityL3mkznlC8JpfRfmCTAhUdDZIRrb0kQxP8T5Si0k
 4NsjrLTXMfLha0dxMdQ==
X-Proofpoint-ORIG-GUID: sNYD_XdoW3RMOHKaFa-uslgARwfsAPXk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfX0ILwEY21LrGX
 K4QtE9U/MtB3b0nmmPdKufswmw7YJy97NG+FM4E4MjLvONgkLTMkzWmqz5KN2TMtzYOBTqUqk4A
 g+7As7d4/yTXWriksgFt5tAp/TigPgE=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b29489e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=QTb_0JKWY7oM6lVZCfEA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: sNYD_XdoW3RMOHKaFa-uslgARwfsAPXk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210038

On Mon, Dec 21, 2026 at 08:50:34PM +0530, Kuldeep Singh wrote:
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

Please mention, does it work with the standard WP firmware? Would it
work on the COTS Glymur laptops?

> 
> Validations:
> - Get capabilities
> - Random number generator
> - RSA key creation, encryption and decryption.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

-- 
With best wishes
Dmitry
