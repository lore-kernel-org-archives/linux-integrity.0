Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866459;
	b=AcCLYXxoBVU2h0kHIJ2HOotI9UtOIjW+0USP+39PcXvliLqo4ByFxW4asHRjHdZvj9rp
	 rrocNoGB139D8kWJaJjGAOWHIE8BLxPTYIvUfSKMBzZ5JJmfvrNs0CASAue+favivXUNT
	 QuAOpGc7kQdhLw9PZvHV+d1tBQNian0lNHVX5ywB3xk9KS3LxJKGC2mfBZOlfPz9fLi0Q
	 Xp5rbRgqE0UyIXxnAJzA6fdTuFAYmrGy378Q7OeSCLDNXcVyJ8WoZ5li8OBXS8pZ45XmY
	 QNlej5N6627a/tajVgNTgGiDIaYWjAZlZJT+oxT+bD1DZ5xjV2A5y9P94VR3dNGPs5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866459;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rsgeBkYXw7g6I/gLTnSOGuxcfUANaLu3FcU7synhbn0=;
	b=df54vnVpg6S7t1xt9oG0tGOnTNzRPzD9cZL2b+SQjSelt721ltlLc0HtnfCD+Vohljm5
	 +l91QWsxDOP7pLpnoO2qvl5MtuGjS+ifF1791vLMls5Iug2TS8yZG3C9V1xhg+iCqJrp3
	 0KFWCyRpwfB+18JcfifJvxi3M9vWhH2/ZRDk/ecyEzIbz6iLajxTpacYvDplneQ8A6Cdq
	 MaVuMFf/3kP0YklzeBFypxxKQLAFwuD5H0Umc674yl7W6WrZdfAuOAyR869XoRy35kv90
	 ND00jZnLrK+CmcvGlF10Fzc9PKGCCSrOP0hENKpX2dVO8Yc3euulwlJU07aFjTcKR7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjclzvu7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8XRHYoX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82E1606A685
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B82E1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjclzvu7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8XRHYoX
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUsLL344881
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:20:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rsgeBkYXw7g6I/gLTnSOGu
	xcfUANaLu3FcU7synhbn0=; b=jjclzvu7MLsZhULYoy/x3wbHnVxFeHFNuuGdSQ
	Qx0hTlbeD4zjPXOZ3auCIJYKu747125maz+vtF9edeqpAr/q2ljEecgI46Ui4X7S
	FzQPMS3n67lta0ER/NdRzQOF+4qJqSsZ/TLbrQBGf07+9vo7R6AGRyt7Qlt4Kow9
	81UeWVg3aPEAPeSQSqTCuzxPWDZ2Zcrt7WronOEdMFElAntEs9BS1A3UEmSuRy1E
	3ZlFPJeslVqK9xsGJcY+FJY6JAfzpcWlIoYueQd+M5+rttarHIiZotfgvaLxiPg1
	CJ7raUxFCOxq8l3PUpCTQbsT0Uj+WzMjPwE1p+TDHKm+e5IA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0uu2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 15:20:57 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4d184de76so38869615ad.3
        for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 07:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797866457; x=1798471257; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rsgeBkYXw7g6I/gLTnSOGuxcfUANaLu3FcU7synhbn0=;
        b=S8XRHYoXpSIzXwurFo7VgtyvuIyubMTUsCYhoge0tGVbOhgLsaSPkhVRxGxMVozosT
         RIuaFJ2ORUyGG5td+K/pkHUB+En5lyW0o7n5LnbgC4y76Kwd5dGcrtxdBbWCHWxf32Ve
         nDwojGNCzDLBN7JunchbCP7dgM1fmWAiXeJWCi36zSPymkDSJEKNNW4KThBW8HASXQdw
         Etpw6OkTZMK0xyo8RSpLjVec/lYRaIkp3SRerUpk5OfubviRgnw/1ls/VxYIb6iIfFZe
         G+N4BgZabTaqvTVI2iYtbcXQvSASDzqczn7Vv6K1E/ibGYIsxhS4GJ60kPB7WtkluHrM
         G9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866457; x=1798471257;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rsgeBkYXw7g6I/gLTnSOGuxcfUANaLu3FcU7synhbn0=;
        b=ulx6nyjrg/yCNpmJ073vmrQOE18K/Qt4XMhx3T7WkgOn0pGn8iF3juh1OfhFNGm2l4
         BhJFyCNjvN+HhJiouiyfZWiRxnbE24bHNEMluTENzI8lgiiFj4tSjPV4xedYNjmXMi27
         NCWweq+Es7Bv7g77dY1du81Vd0wQ+fBH1nifHxMDM04fqm7qj0kJ22C1YkK8kpx1Txhk
         c4dRpF8TFNEf09WNPSIJNnOBm2faPVyUbzp69dG2FbgJgvVQZr+loxFi25ha65oXxcmz
         4lcIDGaP3fQoFAA7C7fOr959h0TjXj59DJg6n4oX/xOx9evIvnHKSjDqtOth4oi7wf5x
         ib+A==
X-Forwarded-Encrypted: i=1; AL+hErGuga2Mtc96aDkFXXi4qYUErYD+zhw1hhzoTz1NJRc5WyAMNsfiOVH+Q4NFrlEdwqQyNuE9xz+1wYY6/xsQDVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4og1wmGapWuxCF/L6Ym9DRfsPk8Ky3vG7wGfwuJEn6igSn10c
	G1cmmy4H0l3I3DfKCd/am73DOrhdp6lo68y11CX4zdQe3gi8/6niGtW3tr2DLbSC9MWdtFyUYu+
	6kust/OG9/msJEZvS6Tm0J5SMocYYB7VgmLSmThg4j6cfLCy5WqSDv0peyH7DtT5mrETv9Fw=
X-Gm-Gg: AZFdTZfRL8ndYr9gb7iQwPTRgB6sprT2fC/uWoZw2uayyf4raMhNslx4PBowz89rlAv
	kIlrx5dc89zbHy7w/0jSaaUEVV10gD9ZuA7M/ZDuE/gCRPmtrZk5wDCYWNx2jgWS2COZv0M3A2K
	KwIXuDfhJX+vvPrgNhIAYuDWMT1xCCCNXWaQ8YsjTeQsPIw7IP5TS1YMf5VPOTht4dnVbTtLP+B
	OEh0MJ3JCqLl0czPWZFKseBJuI9wdjC8u3OEBfleH8I7LdaAEXwW/pKNsMl0Kp9Q/lhiNvthQmD
	bNIuuBfPoTZH9yiv7ZQKEQnq/XaW2PmX9m5BE3d7o2fCychTqjUTu6DHnJqmNM2EZtuMuvNFCM7
	uNbk13tOw+m7wekBEP+J6WvflN7TCIunmYWGV9rTYfgUrfbYcPg1XMj5SwcD/hJkD5a42Qe+46V
	PJxNnTW3FJT7h2o7U/
X-Received: by 2002:a17:902:e541:b0:2f7:5ca1:d78d with SMTP id d9443c01a7336-2f75ca1d9b6mr11310525ad.64.1797866457207;
        Mon, 21 Dec 2026 07:20:57 -0800 (PST)
X-Received: by 2002:a17:902:e541:b0:2f7:5ca1:d78d with SMTP id d9443c01a7336-2f75ca1d9b6mr11310145ad.64.1797866456615;
        Mon, 21 Dec 2026 07:20:56 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm22230175ad.57.2026.12.21.07.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:20:56 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Subject: [PATCH v6 0/3] Add TPM support via Qualcomm TEE TPM TA
Date: Mon, 21 Dec 2026 20:50:34 +0530
Message-Id: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMVDKWsC/3XQS2rDMBAG4KsEr+ug98Or3KOUIEujVKWObUk2L
 SF3r+yUpuBkIxg0+v4ZXaoEMUCqmt2lijCHFPpzKcTLrrLv5nyCOrhSVwQRgRTFdR6642j77uh
 imCHWjmArCQJJW1KVV0MEH75W8fXtVqep/QCbF+a3I8I4lah8a7snNbs1hyFVrxlTsRJYMwzHL
 pyiybBmZ4AaUyW0YxwQZs0sFrg1Cepy3YXc7IyzxknPQFBKrPfUCSex4J5hrpjS2nOtOGXVMuR
 7SLmP3+svzHid6enCM65RLTwW3ghNmDeHPqX9OJnPJXpfjpWcyZ3RSG4ZUhiJjWix5MQZ9YShf
 wxGmG8ZWhjCpFXAEeEIDmMODxj2n9Fbhi1LKaVbrRBrjXwyDb8zmKAtwwtDnaYEGwsYPWKu1+s
 PguEJ5HYCAAA=
X-Change-ID: 20260831-tpm_qcom_driver-d21c720e73b2
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org,
        Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX1qrfcmWrMH4s
 Ps+a1nMoGyr55qLtEPSDiBF32KhEaTnjaGve5VGDgMR5IU9hhbXA/S7ep5YsyJZWq6R5TlKv1eW
 SX2TNh+RFmyFVkc+R7DGEfTO/ApGKXmRwXdto0JOikQAaqF0HiGXyyoSJAYOZXfzPkLmQ+vJLX2
 twP/+IRjtlGnNp5jYEPdkHSce3WW7OdYFejG77n4IfKkrBWkOMxh2ESHvS6wSuZngQC4fZCZbo0
 i3k72p1sT/qbwCgSdreIQUmEUd1N2+8DazbxmxQvNa2kAyNN5HMNzYo13QI1BNt2zyHczzqOg+M
 psh0DY/DutO9PaoAGcT+dFAbnFTtcyBD5BAQsP6rC/lAixKO84BAyXd6hJkXYvESuZTLAis1t26
 Ze72OJcjfKnZkop4aqnbzDZuatj/ALYz91MI2pIBIJMmujLdfJ1XjC157nGcckVb4pGfsD/u3GU
 hM1TIBTtbnO+dANUcug==
X-Proofpoint-ORIG-GUID: TDE8xUGfjLg95cT4gigyTUWwVJ-7i8_3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX6ipSc4aLag+9
 VgisShICBbZI1kmxYR/kddBNidZEsCaZUM38XUafE8FfsQmw2XkhkU8KZ0M6YLjP7gvf2i47n0D
 cMWr2x52LykVEvk4O37iixLrkOKTZoY=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b2943da cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=9jRdOu3wAAAA:8
 a=b45o4kL6AAAA:8 a=06eRtniramezx-Kds98A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=FO4_E8m0qiDe52t0p3_H:22 a=ZE6KLimJVUuLrTuGpvhn:22
 a=dhdsR-PFWuPJUldTnwXm:22
X-Proofpoint-GUID: TDE8xUGfjLg95cT4gigyTUWwVJ-7i8_3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210037

Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
a non-secure SPI channel from the kernel. Arm's Base Boot Security
Requirements (BBSR) v1.4 require that access to go through TrustZone
instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
Execution Environment (QTEE), which talks to the dTPM (or implements an
fTPM) on the kernel's behalf.

This series adds a kernel driver for that TA, built on the QCOMTEE
object-IPC transport (drivers/tee/qcomtee/) already used to reach other
QTEE services.

This patch series functionally depends on below(first 5 changes specially)
for qtee service discovery.
- https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/

Tested on Glymur-crd target with tpm2-tools utility.

Validations:
- Get capabilities
- Random number generator
- RSA key creation, encryption and decryption.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
Changes in v6:
- Rebase on next-20261218.
- Drop bounce buffer usage in tpm_qcom_send_command(Sumit)
- Drop error return on cmd_ready and go_idle.
- Link to v5: https://patch.msgid.link/20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com

Changes in v5:
- Rebase on next-20261119.
- Fix qcom_send_command resp_len computation(Amir)
- Use dev_err_probe in _probe and return appropriate failures.
- Propagate dtpm transfer/end error to callers.
- Fix drv_data after tpmm_chip_alloc call.
- Link to v4: https://patch.msgid.link/20261019-tpm_qcom_driver-v4-0-6889b9804ba7@oss.qualcomm.com

Changes in v4:
- Add new line before goto label(Jarkko).
- Link to v3: https://patch.msgid.link/20261015-tpm_qcom_driver-v3-0-247c8e50250e@qti.qualcomm.com

Changes in v3:
- Merge tpm_qcom.h into tpm_qcom.c(Amir comments)
- Update return values of functions and drop certain error prints.
- Define locality_arg as default value.
- Add Jarkko's tag on all but drop from 2/3 as significant changes done.
- Link to v2: https://patch.msgid.link/20260907-tpm_qcom_driver-v2-0-71a6b1752da8@oss.qualcomm.com

Changes in v2:
- Use QCOMTEE_TPM_UID as 81 for service discovery in patch 1.
- Use FIELD_GET, zero initialised array and log improvement (Konrad)
- Improve commit title and other fixes (Jarkko)
- Split MAINTAINERS entry as separate patch.
- Link to v1: https://patch.msgid.link/20260831-tpm_qcom_driver-v1-0-6f16fa6924fa@oss.qualcomm.com

To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
To: Jens Wiklander <jenswi@kernel.org>
To: Sumit Garg <sumit.garg@kernel.org>
To: Peter Huewe <peterhuewe@gmx.de>
To: Jarkko Sakkinen <jarkko@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-integrity@vger.kernel.org

---
Kuldeep Singh (3):
      tee: qcomtee: Register qcom.tz.tpm service for discovery
      tpm: Introduce Qualcomm TPM driver
      MAINTAINERS: Add Qualcomm TPM driver entry

 MAINTAINERS                       |   6 +
 drivers/char/tpm/Kconfig          |   9 +
 drivers/char/tpm/Makefile         |   1 +
 drivers/char/tpm/tpm_qcom.c       | 402 ++++++++++++++++++++++++++++++++++++++
 drivers/tee/qcomtee/call.c        |   4 +-
 drivers/tee/qcomtee/qcomtee_msg.h |   2 +
 6 files changed, 423 insertions(+), 1 deletion(-)
---
base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
change-id: 20260831-tpm_qcom_driver-d21c720e73b2
prerequisite-change-id: 20260408-qcom_uefisecapp_migrate_qcomtee-13869d45e014:v6
prerequisite-patch-id: faf4520d818abf0d7533f71d9c8b9a8aade34626
prerequisite-patch-id: b487dfe2fbc076f4815dc6c73b9e68b0b78c961f
prerequisite-patch-id: 9f2c4ee37ba173bdc860f253d44974379f2cf125
prerequisite-patch-id: e86905ac6289821db30fd9a17f73e276e0a88363
prerequisite-patch-id: 09a86ee4de34e0c9cd2e4664c54a6473d7998299
prerequisite-patch-id: a940a0624f1e130d1fe5213952965aa469bf9547
prerequisite-patch-id: 7be993abea2ca36057d9352381a5890f50996dda

Best regards,
--  
Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

