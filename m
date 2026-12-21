Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866464;
	b=rkkn0ztfn9ff4D/a3ysDZgnIFbKkXCuZ81J1TEStVkSdhW4H+mpJDmDJUrzkPVG46CZo
	 xkPpUiMjcVMAAm9Y91WYhNFbgD3Cnv6owYYv2sDRXV4p0nd9YaCM5BM4hX2ViG+f1qopU
	 rLDHfSLmH8T2/t5S9W33m5ZxgJY/aZwmNvHNCsVI4E3yroXBdqGkyA5LK+7Qyc82D1qzC
	 8QGIM1ElzhTzimd1M5gXopRov6B1QRzgh3MPlI8uzLhBFGf27Tf+KZpkkdt+f01iC6bbg
	 Fby2MGwx7Fb4mAraPWWz/ETi1GZGPSXbBRrWEj8PXnv/gnzE25BcXLSyJJtilw0HgFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=;
	b=Z0tTgMZHsLQ0Ynx88zbUU6kVrxw0nuuLE5C5Y605BfRGWqa7oKi5JFfbLrHttD7AGHQl
	 08uxbEmlGsyqPGpPgY6UdNPlAtOYrLeFW2wRMcOJ+qxsOLW4OASdLUJgNd8uUJ8xFIZye
	 +gx6DCkf3SXR9Sudcjbet/5ZcHlQvyGcTRjCixdvsEkGTp3tBApSCX72TmpqrR87wRYly
	 31ZGJxg7Qn8GSqZxR/urpj8E86ZtcAcUfiFdYI3DVleIF275hRsYpk3+2PYpToWifvTmc
	 kHC48bNysqzAxlb74qRer7zqr+XibZPQypwd7dKKJdVUp6Au2plMSLA318+Os/XkEoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lsueJlFs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQcqAovV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1F7606A33B
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1F7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lsueJlFs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQcqAovV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLEfb8K1715947
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:21:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=; b=lsueJlFsLaAIJ9oH
	bBFHK+Zzn76zXGEb6yphIe8vlsiuyYqiZws3LGDdnMxHWxbESFOhaoe8DhhlHRmj
	8Q/yb84bDj33rXmpXvG6bMBPvRy6/XF/BlEt8iwK2j2iFPtqGj7JQc2d/Re0RbGo
	hqHG3rwTN5NgH89j92SY7COAldiSXM/h9ElRPisYgJxO4KP2a4K5/8b488trYA9N
	N2YvD0sqnzA0GWPscZuWJgBCBckk9Y+6RtHAUmGr9dwHyT4uZdB0G0HRjo5PWZdN
	IjPRzDNm5XVyjKEmTMNJih32ulW2R2nY03pgSWrBEkTw3YbUSqEPSBx2Y4xrpIwK
	wDVkmA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pg4fq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:21:02 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f72c98ec39so8656345ad.1
        for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 07:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797866462; x=1798471262; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=;
        b=bQcqAovVLi4RyxSOebL1c2cxhnhq3QeZU/D4l9oPlfU3cqfplh8qNIa1dedu/mMuRT
         +vif6I7XOmvWbtPD/2cBuQ/qoxFeCSw/K9Jm61cWd4h8Sv2vLBu+uZsPbHzcAEpNnZxf
         02YWL8ppMMZfSNtGckMDvBvc5VzhsqVorw0BJ4e4MuiSbBwcHNTihfUmHuSSdS2cv77S
         9jl9+rSi47jr5uHo+Ks/Ot7rxLov/HWt9Ro2M2+b0BxHdL83bVTW7n7ACc+NbV914Ciw
         DKS4klJO0iNZksQi9cgPe+Kwn2uEwkcYyTSczHfsTMCbFayZoABNaJEMXx0zpULvksuS
         HXbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866462; x=1798471262;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=;
        b=dpAtTrVnFBXBCSraZfbcVUEQeLQOjDmwlhV5huoCM5LHyI67kL68Cx7NxA0oOdpJ1i
         Po7WRNFID2tPfwq9wZS1ZHHkBbuDPU4HJSHBOKRLgpZVt1GyLdeDPk6c564+yXVDbma1
         eGkblQd6YliT4zy4IEn1rgv8yUugX5ycGiehx4fxks0528BSLsTQV9yccCdirS1cqqnV
         s6oLVfbgPuG9mLjqST54ZGJ37+9engqPbX/KZzkYNUyVZHai1YbV5ZHV/jz3TlthaWPU
         RBZnTLJMmtOFJsVJfgEPEQBGE09FqskulIL7hHOf0znlPnllqin66hdstYoonJcxhm6m
         K78w==
X-Forwarded-Encrypted: i=1; AL+hErGLXbIyHiX0Sx8PGLCdhGtpgB5qKThzx8GyHwyXN7dbu4HTJMZrsmQfWFB2rowa7ZVQeG4br0VM4xjG7Puddhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcTuDMO4QgHjv+xziiyDj3z6o9z5BFzbS89rvSMzBrCfzxlgZR
	lqB6O7G1yVx5AjScatVS7fE2HuaJsTXE6gmAyXtvcs9vuXBcoeeNbOn+n4OpRYxQIg3rg9dc9C5
	IY3SP3399Dsigz3pNU9bhvv1pvKmQyNEeKQdTPul+fa4D8oNt6xcnUo4/6oHUEFRs2g4iuMpc9Q
	bhmPs=
X-Gm-Gg: AZFdTZdyp4nZGZ63SF2jueq+XqkAD1LzReFLM3MOosqdHHLL0jwYtX0UzRDic6eEOy1
	/IdO3WAiW+WHXFZ+eL7KygXkCVgHszqUx331/XTYAJ7MnInl/+m0by0J9/SOiH5KkLyKFFmtCaU
	I26mvqJBUk52RaG+8s2WMWeA0k4dEOHzHm35heOZK77d/ue805Wrue7gX5nk6c+VOfvYtZ8+Fb/
	8fJZ/kh74uWHNmWRe8KdEwY2b64vBxh3/iDQXi530qzStVT3YfbfTZh/nJwv0D5R+Vv1fEmYpgP
	axfg4yjaGrt5ohqoGI+bRDrZjyKCVpoFlUXE/f0Ji1rtP5Wjh11dz8tns7l5299wzST5WAP30VW
	LQ7Tx2YXMKg3WuAcbxZkOF4sIUlhHN2UcbrJHQlDJkZZ+eK+NKB6uYK94owdrVVb1UpUNLZqpnS
	vciqk5EX6cxphnk5QI
X-Received: by 2002:a17:903:983:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f72a256606mr29545645ad.60.1797866461710;
        Mon, 21 Dec 2026 07:21:01 -0800 (PST)
X-Received: by 2002:a17:903:983:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f72a256606mr29545345ad.60.1797866461187;
        Mon, 21 Dec 2026 07:21:01 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm22230175ad.57.2026.12.21.07.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:21:00 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:50:35 +0530
Subject: [PATCH v6 1/3] tee: qcomtee: Register qcom.tz.tpm service for
 discovery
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
Message-Id: <20261221-tpm_qcom_driver-v6-1-56e85a9ce48c@oss.qualcomm.com>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
In-Reply-To: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org,
        Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b2943de cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JgD-YUzshqXqmXQyjHwA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX5b2GPi62nERs
 6++CN2saCeIrEqEYHiwmj+upl/ooHfy+KDy54Lw9EszRX9kSRG7z+0FmlDVjjNGIwuBiQBtDOfX
 sWcbnS2rmHyp1rcDxZFI4bDKFXsflxg=
X-Proofpoint-GUID: c0NcqTWKGZwuCZWuAve73c35Ye8koGPV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX64Aym/qBNjaJ
 /Ski2nGHj1Va3jLOFG3ekXKv+ANgEBq0NdoRzZTsb/dDBJSR+H4FNHxObW1UisJSV5ayFtdWg9z
 apmaAh1138dOVFyxOGu38TD65IlRNSWxPksaazBEiYN58N9QzbLCiDib+1oWVa5PioKe9y81Mr2
 LJDkrhWsJHUBXvOIC2uighNP6QhMC8sVDAc66FzxzH3CAbazu01Y5EBs+TTx6tY8YQZ/2iQdewf
 W/zZSXCw216g/14ctmDGTW8IDSHK6EBo8R3fUNc52bQTnGW43a/6fKLh5ngI0w8393GVxNVwqV9
 QQ2/4vZiBgh7vR2CaACdD2Yl6WbtzSge8+c0epxClRQ+3ZVcyUX5Ervc9P+BlCMIKB6mDXyHVBg
 2SNF1d5+hauPtA3pMQ8QNiEAGJjnRYhUry5PXTL2KUA2VKEvjHjyWB4w2D5gPisqBH40OSdj7Uq
 p/JVbmqoB9jGb4NoQhQ==
X-Proofpoint-ORIG-GUID: c0NcqTWKGZwuCZWuAve73c35Ye8koGPV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210037

Add "qcom.tz.tpm" (QCOMTEE_TPM_UID) to qtee_services[] so the TPM TA
is enumerated as a TEE-bus device, allowing a client driver to bind to
it via its generated UUID.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Reviewed-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/tee/qcomtee/call.c        | 4 +++-
 drivers/tee/qcomtee/qcomtee_msg.h | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
index 96badaf98795..0c9fec95c9aa 100644
--- a/drivers/tee/qcomtee/call.c
+++ b/drivers/tee/qcomtee/call.c
@@ -747,7 +747,9 @@ static const uuid_t qtee_service_uuid_ns = UUID_INIT(0xe1b48857, 0x6154, 0x49f9,
 
 static const struct qtee_service qtee_services[] = {
 	{ "qcom.tz.uefisecapp",
-	   QCOMTEE_UEFI_SEC_UID }
+	   QCOMTEE_UEFI_SEC_UID },
+	{ "qcom.tz.tpm",
+	   QCOMTEE_TPM_UID }
 };
 
 static void qtee_release_service(struct device *dev)
diff --git a/drivers/tee/qcomtee/qcomtee_msg.h b/drivers/tee/qcomtee/qcomtee_msg.h
index 9278a361dc70..9fff9dc5fffb 100644
--- a/drivers/tee/qcomtee/qcomtee_msg.h
+++ b/drivers/tee/qcomtee/qcomtee_msg.h
@@ -106,6 +106,8 @@ union qcomtee_msg_arg {
 #define QTEE_VERSION_GET_PATCH(x) ((x) >> 0 & 0xfffU)
 
 #define QCOMTEE_UEFI_SEC_UID            413
+#define QCOMTEE_TPM_UID			81
+
 /* Response types as returned from qcomtee_object_invoke_ctx_invoke(). */
 
 /* The message contains a callback request. */

-- 
2.34.1

