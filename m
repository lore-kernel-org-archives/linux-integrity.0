Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866472;
	b=0Xkzx2xCqANkZMbk+0/13BK17V4Ai1yHGTqQbmmszS7vJcXOGzw/9Ej+TPv+E3TYZWgs
	 9Ogm73GdWmDphWT50d5ppSyzIr/J5N3NLgnD7bUm9oDfZtadSGulkj5n/I3vn/kj44uNB
	 aw2cFYE3vR9LTyMLDyccHXOWxBEXVz3WtfbeoJE/wGjUsKf7KnjCVSGMtetJeiQEVup33
	 V6pmNV36bZQOks9v4LZsIxo3s2h0PZPWuuuZyAn6I6eFjuXvyYFbQtbsODTzYk4OlLG6P
	 s9IEkiqdAwOuqgzR3qVKoFptGbLbgRjpSI9gHhVBut4uFkHrn3Fd1mFVNsHCVim4R6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866472;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=;
	b=5jsSeahs2MMhEPvF02VsCKmOyjiDDpoW3IIKyRU+jfWkOLZCwot6wgcWgPvBz9ulIzIP
	 5hXnFLV5Z9XvPrOtWBt+PyLlCxrS1SX+EfeP+s8lKU0dQJl+26zmtkp6GohE5saqnCYWf
	 /sQpCXxnS7wrCqpSSkWbTW6T9kvuSWpW/yOeHCHqPhC9+Xi+HpJhIjsOlFs8s9uiXIh0r
	 DfXGCjjacHKUHXndIKVqSkob3t36NGoqXWPeoCEezFp5l5938joRVa7IvGS4j5tDmaNlZ
	 AmrD0Il+Gj+X9SWbU3kbzdVOMqo3Hr4CiAaKqDhfjV+qj80Ot8Bd9gPpdG+UVcGNl3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XXFLTKhY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHPLXvIm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA50606A334
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA50606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XXFLTKhY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHPLXvIm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAYk2349932
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:21:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=; b=XXFLTKhYoY6UjME0
	2TG7AmEoJNsjexbMFlj+gCdnoo4CKTIfAuXxidAtX97QEsdDW+eeXJq1tZJdnC9g
	gfg58QK1oax20s9y4j20NTvLWS3MVtUwrBc6MPlRL8DUM98dA2VpDfwFFmQljgTQ
	0qL9ATBLnqEvcbUpVfJKcRYQpnRQcGphhCYNGpBrI3h9S4tc+nVhNONfono/WN+i
	+ktoYMuCDPfRaW/FgeHJANMqzdo8R2/ErJlOURIXey/QQw8OaAnrxNRUEb8lfvaI
	vGuvuKPbXml5RxPcTPdSky8kJuQc0VuzborjSabn3bAdMtE6yi23Tm4MhqVrr+H1
	JCAIgA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j9qmv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:21:11 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f58b5fe292so2018435ad.1
        for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 07:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797866470; x=1798471270; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=;
        b=QHPLXvImmjj4IytrNzjomp/UGe+lbV2RO27Tcl6d62gtz9VamY/t67d4DxxtmVvDG5
         0RhAJ9F4sKXo6xquNg7fZltClGRpsPnP+iMRQH2lVVCKzfkPlTb/El5bvg1iXcGdpk3y
         bwfFOsxPuUbHo5+Ec2aGN+JWbmjthQ2S9RuDVpJAqnP5mP8yQ+l60mxT74bFrtfibk/N
         eY3IYE4wfbnypIWuXAnGgkoLXuLioZTYVD/QvULklEa2M/P8JRnmeY/lnl+E/3xs6fhE
         8ANlA7vYrWLbvWbHo1+PMDJwwqAK+/Ov8jIC/NaojW8/srVwrM3aezlBoMB66QDNunxC
         ysDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866470; x=1798471270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=;
        b=D5KwCnUZEYFWNPldGGV3QkXby3f+UBfCIqElvENa+XGt/cS0JNSitUglSbc+UrRZ9w
         +AkrLlttSrCbVafxKwz8RTDGH31gc9kXxVZNkTP2ikzXeJniU5AqGWmCr/Q0+CYyRMYT
         WiPscIghHQ/MCT82+dvhBTc+Q6dERfvGHSolUI+pt0zWaiymZRXOoDZ7/vsGrk2K+iqA
         DDAG9kzUv8gdDElgI7GWvLDpCB/2m6B2oK3hIDzw1RsnbesP0U9zI/4zocpq7t7eUfkR
         EDKq5yOmqrplFWte0NQ5xeINJ6zvYz+zcmC4Y6JuT+9nXPDFBYfMz+Pe6cvHGyPrYYYC
         ZzVA==
X-Forwarded-Encrypted: i=1; AL+hErFhjsA8AwFyPPZcs2EZC5yspNpW179zkAC7csr53QPwa0oT0cXMsWNl95HYDay4wue0DyYXpnFRu3R0qXVrspw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRrfhmkdmFK4/eWDmbC5FTfw3wxlH9xaOnv6OIpTOhskrxR4sU
	S3YlzLLQHrkUVly3WkIXJMU4ha2TB54IcBwtOPG/haivEwkFNsVhMUMd/qpG7zvinPpXCnA4jZ9
	0Hi1TNkMPgddhwmO9d3sald11E6ZxoHEq6TVw51g6UV5ttQ+aHaqTznGTJvKgl1Mdh7ADCpw=
X-Gm-Gg: AZFdTZftShjgUxxfgvDnnw0SUv6gMsIA0EP7jO2zb4f9yS7NpVsSSY7Pn+6o6JqotRU
	wGyEgrww6D+LCr9gISR0gDcefT/6QX5+i90RVmTCY6Q0DUiH84q4x05DTFxO9RNqZFgR91hOsFM
	xy7DX9t08rXMTyrRmKPfeTocfspkvuK7XDJHUMOA+y7nR/BeixLmTGCdQ84UJcxI8sQpZUMj36Z
	PIsqC9Qg3O1dPyJEVAcRkkbTSfQy8csWayyPLuHT9Uy+8DmHDpfkBfGpcRSrkfdGQschQOJjBFt
	AfEGdj92iFBTiV8soSnwIuroMXJRYQu+kfJlwvNBnUYM4ugtlbcfN8fVa2q6/Vd0mctUrNOEb1E
	hsv+Lzdth5jRz+tNEhGZNxk/FkHGywrw9NfuruL91GzdfzmoM3pqUsEw4lFlAW//pzny6+oagzn
	krlQrl1l6tT7MnpFON
X-Received: by 2002:a17:903:8c4:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f7654c6befmr1926805ad.10.1797866470492;
        Mon, 21 Dec 2026 07:21:10 -0800 (PST)
X-Received: by 2002:a17:903:8c4:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f7654c6befmr1926475ad.10.1797866469844;
        Mon, 21 Dec 2026 07:21:09 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm22230175ad.57.2026.12.21.07.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:21:09 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:50:37 +0530
Subject: [PATCH v6 3/3] MAINTAINERS: Add Qualcomm TPM driver entry
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-tpm_qcom_driver-v6-3-56e85a9ce48c@oss.qualcomm.com>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
In-Reply-To: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX2IEhgULCMxLk
 r0LfHpofKFuhoGzYh+4y68bjrbX93MYD5+qEYhEU1WKZV+RSiCRpLeyPC84vaXWxJLkEBOUcWCh
 LGmtnCwdSbN51wH6sra6+vEjqooYea0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX1KB7Grf3EJsX
 KcKxgTnjAvSJvmNkSUs96yAiQM42gWnLBio/7y6hj7WzeZJYLwiIhHh2dxWKY6V0CicPJUAMxww
 +rav6IA8ze9iIQ5Hcg4cprF9q3NUbHK96xbH005o49WVGtshqks5G0FdWbD0xWRmRDfC2k+UkJb
 5PKRilOCl7oHp2M3lgul84PNkioTnKX5g8JQvzXRcAV2mYNFuFiarjm4596ZN/Udjbq/yOP4fou
 4YIFe7f9KiAfWrlBAZyZxa+oXA1zTxy2F8hmscGF+DkgRWHAAJObW5aHW5hEtx20RZRQBKi7DYx
 EcRhS4aj0V5BXcEPFpfAZjzgEYnkETcjnorrC3FXiUWmUpq3x3ut1W5CWNujW+OTRzNeyFK5ohM
 94p2p1EsKLPK8TpM72GxwrSsa+gNK7tatKZqfqdsr9wTM5x66zTOWzEGz14CskLUo++/NDTUcMJ
 JLvtCQ6tr7sHgxoJ0Iw==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b2943e7 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tHMf5gnvwFDjO4kcr9MA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: zQzD-mS2MCmO8otq6j5qwo2pN0kSucX2
X-Proofpoint-GUID: zQzD-mS2MCmO8otq6j5qwo2pN0kSucX2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210037

Add a dedicated MAINTAINERS entry for the Qualcomm TPM driver, which
uses the Qualcomm TEE interface (qcomtee) to communicate with a TPM
Trusted Application running in TrustZone.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 37bd0dbd65d5..91651256ddb0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23722,6 +23722,12 @@ S:	Maintained
 F:	Documentation/tee/qtee.rst
 F:	drivers/tee/qcomtee/
 
+QUALCOMM TPM DRIVER
+M:	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	drivers/char/tpm/tpm_qcom.c
+
 QUALCOMM TRUST ZONE MEMORY ALLOCATOR
 M:	Bartosz Golaszewski <brgl@kernel.org>
 L:	linux-arm-msm@vger.kernel.org

-- 
2.34.1

