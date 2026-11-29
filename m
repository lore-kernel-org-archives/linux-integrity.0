Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990001;
	b=RN6uRmWuG6ySVSbXkY7QWXGKcgexg9+LSiHu/HsdSqYGkfhUSw6IEIM3vxY/8wQQBctm
	 AOSmFnwAzUNDT4/qr+0UnPW8HVnofkPBzIfd0S3YA9UPRP1OinIoakoy7nhquh6axUmBL
	 OW9Jr6s0H9fSU1o1eH3jcHrTTjh7UpTCanYMVotb45+xAnBvEbB2QbIxhXBckqtRVm0Ww
	 lOnkh2QI9OGKXNEc7YLiTrFcPNUaUO6E31f4MCpgMRaC0iSi9WoBLgmGUauCjQ7/N7i5+
	 orhBVzwLHhYRzoAU6WrHJs0NBYYqM/PBOhrxVGmLheQXIFvDfISAIWI/rZuZpo0bwiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=;
	b=Yt0ac3DhpNXJcx5p8oPCgtbXFT3GZgb6ZWQl/XaHteA6vUuENnPYk6VpV2YjOjhABOEu
	 i6O8NOpP9/YzzxyxxqOUzXttxsxQ4LB98rpfaIJBcX8CeREkfxgtTSpN7vgLyMuWCIZnL
	 2e8S+K6VwBdBKyB+rXTcI7GI46nzmyR5NVReW4Ciwlo95a2TwLSIqE/9DdH+A6vv37eFJ
	 geK7fEQyZHBkkT6SxQ1M6HvJSr4S3CCUPKI8DMLTXqa/e5P/ZdUKuV9RKS9qt7oepHoAa
	 pZLtruEgUxrJJ0b46SUH4M4pgbdJJ3dcR/ZlNP/9gnoEAKHO5NIP3msY3h0/s30CHcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvegP5xq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2x+vmN6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBEF606A327
	for <linux-integrity@vger.kernel.org>; Sun, 29 Nov 2026 22:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBEF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvegP5xq;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2x+vmN6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATKLPie1547672
	for <linux-integrity@vger.kernel.org>; Sun, 29 Nov 2026 22:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=; b=UvegP5xqKZTwsLfG
	+K8jShwycjJmsxvVIxsMrdR9f2s2uSEvCsndbhRYx5MEzDJB3Ve6voTLXy3QavSY
	EtNlx8qw5EaNs6MU1bVwi4Fi7aU92kzlqa59wppsm2TVEWN4FdT8bNQIMMaLTLVN
	nftaO1Orc6LgmLO6XE5ln8DG6720pfxk4+FzT9QlcF8Od3R08hgQB6s1KLU4KHCI
	lrNkcrgSGs2L3uAXMeL/RX4gWHKbdByYJ5+2mdKsk9n8S7A2QYIQsVz53V5nvH8X
	TgKaek6BPi4K6ZZwex5i7KQ2BxooQlHrQR75yPZ4hCpIyGy1wRldcJYeSyWtTf+4
	YfS6qg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnem40n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-integrity@vger.kernel.org>; Sun, 29 Nov 2026 22:06:40 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so105401375ad.3
        for <linux-integrity@vger.kernel.org>; Sun, 29 Nov 2026 14:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795990000; x=1796594800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=;
        b=B2x+vmN6X8Jfm1/dydtlkML3D8NzTnjevQ2gtLJHhLqttWmiJrd5esP0gdtUnPUWid
         vIrItbgE2DSIHJCWun0ntgDCmlzA3HhRMrIzc9gYsB6W1k7sBpf8JJSMVjoQcnMDn2O5
         Z7JRPwe6cYw+qZQ7dX3r8tpvj2muuXFOztHHQY/HyMDP5nAPD/KA9Cs4+w2+5dJq3eld
         kWFkPOgSrNXYsUQvdBaDpr3UQE/HO6GV6c2uOblmfQdE8RNfCaRsSKtX6XpR6IkDO2VX
         Zt/USpVPvt/ucH2uEU5KEWZuO46MuLnUryBMf3mvh7upPM8Dt7QbReJuaLy+C7jvbCNm
         57ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990000; x=1796594800;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=;
        b=joPyKIHodevNYDJB+3QzdjQuG9dJzJ+hQJl2PaYhHpwLxBBEen3+E3goXC+Th2zswQ
         qULtVRa0VJVXgKW0k1oF9JYFoMce5A4ohhhvUQBFHUUzXZtUCHfasZ9ovt8ox0cAVuta
         i5EfAU18T3KqCPTficPecYItHF14DNT8d0gD4uMSBO/j/heICaWrsw+jjIxsA1D3BS/p
         MWtqMizd4BjAjHZVLJuLojBtETiEMdRg+IPnZzpxN5Gcv2ONjhLeuAQWW0S6naW2Y2l5
         CiLEgzhQhRYZ7LZmp5Y4NRmSTnKFzFGrlkQbrayO7AARjMYJSkZI472A85mKWkwjZWrt
         U8hg==
X-Forwarded-Encrypted: i=1; AL+hErFbQFOu8MlwfH4AtKPmYJQQDVoyXSO9JnNNGHdncM/WpY5FQVQ7lDYe0WBhuedmAar6roAA/zm0oZ3AEadyQH0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/TTODUMqlJCEStBj7y0eMdZj4gORWvWap7MQtmef3lVZl5wEI
	TVdUfzCe842V0ohgajtoZb8pzXTuczVQGxcCUq7havU61ZXGBdlgWrWpgkkZpUdHxoshYBlbqdq
	tdlkbsdyHPyKftDu4QtltGQCcjb4s3LgdZbATUjxh+sHMKEGM75UFk/rvpQQQTQKE9Kd8ZA==
X-Gm-Gg: AZFdTZfQ9YSP7ahu4uYIRfClPLzy9lA+9EVbBO9x06bPvKGj808ZC8YVsqljjt4KlCS
	XiOpOrqeIVwr42D4dNVnAVdS96/6GlybcEwVIeiOhw+wCXwDwoB/srh4Sa2VAbYuu7q/aipTh7Q
	vkF8yQKR0MxzQdFOj4SC5Blg+EpADibR40hcBh5OkQ/feDreu2HPI65jOTRwdYEU5rJJQsCLWOo
	Q5eYnodWytzF2JnI1BFejFjXL6xvtekoLSHvtAIH1jYfAmGtBBGVEU9w6OAvPtzMVMxFOAPnvo5
	6SO+DjKfNkLWxtyycJS34gG9cgZKiJSByZVHWlMc3U1JsLA6q9km7U6xOE4BPbIEVDcwFrEIMgq
	v4IaslA7+9cizilElixwiati6NOKtOYpBHy99/Bo+W32csURjjEAX+4sbHY7lcnmMdnvmlFivWL
	N8JRld
X-Received: by 2002:a17:903:2b0f:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f03f181ee6mr319140065ad.54.1795989999740;
        Sun, 29 Nov 2026 14:06:39 -0800 (PST)
X-Received: by 2002:a17:903:2b0f:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f03f181ee6mr319139835ad.54.1795989999249;
        Sun, 29 Nov 2026 14:06:39 -0800 (PST)
Received: from [192.168.1.86] ([65.181.12.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm96567535ad.0.2026.11.29.14.06.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:06:38 -0800 (PST)
Message-ID: <70d0aca9-70a2-4e24-aded-511b4284568e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:06:33 +1100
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
Subject: Re: [PATCH v5 1/3] tee: qcomtee: Register qcom.tz.tpm service for
 discovery
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <20261120-tpm_qcom_driver-v5-1-3d9321ace107@oss.qualcomm.com>
Content-Language: en-US
From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261120-tpm_qcom_driver-v5-1-3d9321ace107@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: G0yFyLoVuf0MJ-e9aHYchTxxgAtr7Knf
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0ca1f0 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Vx9KrvaR4AhdpYmLtaB/Kw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FIGAOsSgX-vrdh4HXBUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA4OCBTYWx0ZWRfX8Sx6HDlOYnHg
 etBzwuehrdt+4Fj8l2PwOWF55KiV1NjQ2A7jK8EeUkcbneLb5Fn7YaHbYZF/73+r0YVn72mQosj
 P2ZQLq9h0mj3UV7bqSlVS6BL8leZIcV0w/rJEHGQDcIbIqruf+dPfk0DCW45ip6LB2aerwcb9+B
 lHjKXA5cj27vd95GeyGJSZm9pUErPJerR7X4CzY5zOb/U4pjArkGSwgEA99JziRhx+/Fk0PvHBr
 0p1jxmJmTQ63VE7sZQnMWrEH81krMpHMBsedy1Pqxa+G+CaRF6fAvXPiuIzsofY/nUbcssx+VAV
 NJG/cfwNOkLyOqNY6spg6PYCUaci2itjjchbEvy/7M2Q++V37Dg9/H6ZLwwhJjGSrS5U58FpSsy
 8sM5IrK4oxYDOwu6ZNl/vJ3GCsFEfSqsI7uO3psLH+keKZh9ho75nT2GeKTQ7ToPd8HJbwM/4H3
 f5U6J17hNQtfvjd4cHA==
X-Proofpoint-GUID: G0yFyLoVuf0MJ-e9aHYchTxxgAtr7Knf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA4OCBTYWx0ZWRfX95nLvkeeFB9M
 jaoGdQeHPTsTEfEpJKUjki8oDhysw/lIe1gDnNzbX7flSYLovKTUaZm3N5AjUShKev2peR6IBZ0
 MLUQA51wRUeYyWo7vspDrurSnUyW2CI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290088

Hi,

On 11/20/2026 9:53 PM, Kuldeep Singh wrote:
> Add "qcom.tz.tpm" (QCOMTEE_TPM_UID) to qtee_services[] so the TPM TA
> is enumerated as a TEE-bus device, allowing a client driver to bind to
> it via its generated UUID.
> 
> Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---
>  drivers/tee/qcomtee/call.c        | 4 +++-
>  drivers/tee/qcomtee/qcomtee_msg.h | 2 ++
>  2 files changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
> index 96badaf98795..0c9fec95c9aa 100644
> --- a/drivers/tee/qcomtee/call.c
> +++ b/drivers/tee/qcomtee/call.c
> @@ -747,7 +747,9 @@ static const uuid_t qtee_service_uuid_ns = UUID_INIT(0xe1b48857, 0x6154, 0x49f9,
>  
>  static const struct qtee_service qtee_services[] = {
>  	{ "qcom.tz.uefisecapp",
> -	   QCOMTEE_UEFI_SEC_UID }
> +	   QCOMTEE_UEFI_SEC_UID },
> +	{ "qcom.tz.tpm",
> +	   QCOMTEE_TPM_UID }
>  };
>  
>  static void qtee_release_service(struct device *dev)
> diff --git a/drivers/tee/qcomtee/qcomtee_msg.h b/drivers/tee/qcomtee/qcomtee_msg.h
> index 9278a361dc70..9fff9dc5fffb 100644
> --- a/drivers/tee/qcomtee/qcomtee_msg.h
> +++ b/drivers/tee/qcomtee/qcomtee_msg.h
> @@ -106,6 +106,8 @@ union qcomtee_msg_arg {
>  #define QTEE_VERSION_GET_PATCH(x) ((x) >> 0 & 0xfffU)
>  
>  #define QCOMTEE_UEFI_SEC_UID            413
> +#define QCOMTEE_TPM_UID			81
> +
>  /* Response types as returned from qcomtee_object_invoke_ctx_invoke(). */
>  
>  /* The message contains a callback request. */
> 

Reviewed-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>

- Amir
