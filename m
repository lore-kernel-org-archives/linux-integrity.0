Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847462;
	b=UTlS9oqKm5S0JYpI7D7RD3+jMqmkUVuOltuC9kieE+XA3McgJeQn1bNyn6MULKzov1xi
	 QsHY7obVD/DIMqGhg5jW5NMO6BY5CKNCTJyqhttP+iW+6n6tJOgmI9ooDAWDKPUbx+zME
	 /4fNQlVHK51yrhATd9Mzg5f1TL1K1b+wwHNAgyZiKCLDGWyykJlUwhw1OJfH+6oTDTzW8
	 YlTnbli/0fevGEYMh5Vx3XtUir2ZF0fQGUBB9TF+z+aoJKyX2LeIOuHqBwo/IxFVhhGV4
	 0G/iTKJ63bNRQ5DwQ3VODBAII0UqLf6+SvwJ14qcwlO4TaCfhSQmSz8WnMBdFqVbkbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=;
	b=qsDyBwX28KXeC2xyRgRmuh95cssTxCdSlJkVesiyTOy0HcgnNu6XsLG5eQpyIO96hWKr
	 ef86ZTh5oWirQnQL22Q5GKqwUvjs/J+AbGX4kehzsOUedb3ZSw68byH462Ztq5qG2gPmv
	 6tBD/TNwd594Bv1uw6NRsEuNSWCD5tAPq9/qxDPqu1LitIO0pZn3O5x+Z80V5h3aBckCZ
	 hbqSH1Uyv41Il66BFzVdpihuG2ufQJ7nu+7pcU/frJ/ASqlII7draDtqZMV4d8tKwwpEx
	 Wkdk56S8PZUxH1Rifv0KWhz0uR5dt5RdCB0+Bl8b/XOfzSwQfYOCyHLL05UMVPEdBOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZojWQfmK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCTqw0fA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3366606A31A
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 10:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3366606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZojWQfmK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCTqw0fA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nhGC2695732
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 10:04:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=; b=ZojWQfmKQ1A4X4jf
	cbztiwJyy5j+b3IIvc07f8gdKvb4GN9DhUfi7StJirh+VcIR+8DWXMTTm5XvkK44
	gWqMQ5a+wGfv45SR1K4UuPhrsTUw2+60ePeSbx39fFQQ1H6zbrIQjIsTSCYYRvEE
	Z8JQewPxxZgvcsSmSI6rp4gy0jpc5ar8ukllO0dtIoW7L6iy46PDMYj7RM3pznhi
	jfQQt0s3jXe611EhJjKInPhZidR8MEJsZUxcSuMkzpUc+O3s4JS/JsrObRgqdGkl
	KPpVuT5QOlAvngimjFLgTj9097J26LrOGwx7Y1SGr1HfLVRZLsKtmg7EWm+pUueo
	NcDn6w==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrqae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 10:04:05 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb86c39250so2818105a12.2
        for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 02:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797847445; x=1798452245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=;
        b=NCTqw0fAfX5RHIzbJnWBITha8RF0vCvpVEZD8iPieiw4+HdsIDQHwalQARh6QFJWiK
         /OgzrJO0fnA1j6LghCEwFgej07XXESz9/bobOte9JInQvjbUT2zpF3Kxmb+y8VphWa1M
         wKdaLJNwTkwSbbj8XZL9ia72lxD5wlYgRl9+RRmi93MrocSCjKyGK0QwZhcbIO0NNtya
         JTZzMD6iYdmmy18gsXaARQiC1GnCNBX9W0kAIKgbPYthBvqEvOrslADCcniPCH0qIGcL
         L0RHnH4puP4P/rkUSYA1zMpcx3tupWdC2HrNvCcZqyxxiG/GqG9Wfe7+E3YnIwNQ+xE7
         3IdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847445; x=1798452245;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=;
        b=a8y+CCN8/8vJd+VUqAcNGbtbgkaeOqVfdh3sPckV8CYrVo97fwy7AMhpk+/hvNG7YB
         0652rymBy9C0Wt2uwmsgDv6WOWEl24GhfyHIkslogUbkKVdGr300P5mmQ8Cte+QGcCZC
         CHEyqC1Ll6R8HMFNUF2zWA0gV/xnaKHH1x6gWXrpQoO4hE2ALBxKlNgPoLA28mq2PPT+
         jcc9dkRXIy6eRfH80RDAOzI/ktf86ulnTC+l+ypne0Yyha8LhBO9VJ/iunP6OumP1GUK
         r/v8qMMVYdQJHXbjdLSdB34tSFTVbFtYLdeDSv1S475FNuKSLsVVFGk7zTVPSZ3FTHMH
         sVZg==
X-Forwarded-Encrypted: i=1; AL+hErGE4BpoUB/I7B5y6dyfX8sgiVCO6GLE9nhn7Ssl4EwW2TS/gFT7LhjbQMG5IzqPKP5T206/RjZ9ERml+cImAYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE4AG3kBSXoB9bH2QbaXiVqMHTry0yiwa+dBQdnUe6JZ7TDtwg
	QFL9jAVXaQeBf6f1W0QGRsKj6RU/Gq2U2Qdl5ZF9BfbNyVomn5/ujbe3cHLTE3fz0teBbMW1QLf
	BD2n9I3ZCpraJLHHyz754heZJtjfIyvXHUfLfNfuiIXhmvaT2DstiBd9AuXR2SUxSaeX5RUY=
X-Gm-Gg: AZFdTZfNxoxgZ6VWRDUlS3dh9srg4v11FlWnCNC8Oh2lkjFiZGIU5wS2BmNj7t7FwyO
	Y+smW8/kPKhQ3qCuY5TkjPKWXCZ499ONQC/ejpVD9B1W8rmaCqcfuuRpn99SVwsQT6ibY6Htzxf
	57xHI+/F3xMqPaE2LlvBwG9pV3qom/MRyjxxlcRke5NiWVP4WTlzil7vsUyqidyC9ObeAtB+xz4
	T7WU4lnLoJlcrvaF7wZ5AZVvis7IjTbnJ2n8DeNiJ5YWKnfFZagVIhw2kSiQumllBHF/4cijWqC
	zH7kW1f70FaEW73PO5okLfBBeVy542KyKqnHD9n15rxNXtg6w7/vZFqWNY5+uwHIpLa8w05SUP5
	+/kDnqj6/itaR6ZTtwsXgoU7SlXHVm9TgPAD+kdGOVBTsGWBsX6SREUF4aKrTJZ93OUoFVu3gs/
	O3a8qtp5LlDQqjwM4=
X-Received: by 2002:a05:6a20:258a:b0:42b:ed72:4302 with SMTP id adf61e73a8af0-42cb678a50bmr6298101637.30.1797847444988;
        Mon, 21 Dec 2026 02:04:04 -0800 (PST)
X-Received: by 2002:a05:6a20:258a:b0:42b:ed72:4302 with SMTP id adf61e73a8af0-42cb678a50bmr6298071637.30.1797847444493;
        Mon, 21 Dec 2026 02:04:04 -0800 (PST)
Received: from [10.218.42.123] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d129e96sm5472445a12.6.2026.12.21.02.04.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:04:04 -0800 (PST)
Message-ID: <bceb70fe-5ac8-4838-b493-5ac74e50b60e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:33:59 +0530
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
Subject: Re: [PATCH v5 2/3] tpm: Introduce Qualcomm TPM driver
To: Sumit Garg <sumit.garg@kernel.org>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Peter Huewe <peterhuewe@gmx.de>,
        Jarkko Sakkinen <jarkko@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
        linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <20261120-tpm_qcom_driver-v5-2-3d9321ace107@oss.qualcomm.com>
 <179757825319.126338.2950667791858631824.b4-review@b4>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <179757825319.126338.2950667791858631824.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 4GyVtdZTZuOINxZpH53y9hv9rKNYAjOm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX3s3Lxhwnt8pA
 RtfYiRMlxIeHCRDcvWXk+s6t0kD4qM+HiLnt1wttALoLCmdTRgrcNE0CabTAWwXEfYvIfMaTCC7
 FnsM5gaMGF+T+IirxIB4NtDlO75h6rU=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28f995 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=siBYS7QW6h_FrHcN3m8A:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: 4GyVtdZTZuOINxZpH53y9hv9rKNYAjOm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXyJuAg27vXZfH
 tnMMevSctScCkbbrnLtpNVPY9yJBxhcIejiWJCr8eYERCDIM63kuXSh4c9Z13BJ4Ueqci2djzmK
 DhGFZLxoCrXubjpjhJn2wOvCFC7eYy1p5irtSP7YHPn0NcrLZZShdW650923hFkOk+6JVGNiGRI
 EeYqkmq3eO2sgA0GLI7coXKnLKrgq2zb6WzpUjB9iSQLl0KAarJPazj0wC5y5PbvW5YCPJV08nx
 HFIV+4zDMJDhI1buefl8169JWG1vZ6iqVqqIDwl8Rl7X0Ay4kJWzuquRl8LoOe/kzibx1zDvjRD
 zhva3MaOwI/5oSxQwDxVa9btbhsi74OPXJBXRPZwBMFwQYEG0W5sP8PbjaX6yoIJx+tPuB1dF8L
 Jj97Z0LRVhVgO6XW/gTrv6JU57SzQ+C+eYnNOACl0gXZ/LGsTTYjWdsYo4yo5LHUiHKfDYsHOGZ
 57TMrxijNCk9NzVvm+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

>> +static int tpm_qcom_cmd_ready(struct tpm_chip *chip)
>> +{
>> +	struct tpm_qcom_private *pvt_data = dev_get_drvdata(chip->dev.parent);
>> +
>> +	if (!pvt_data->is_dtpm)
>> +		return 0;
>> +
>> +	return tpm_qcom_transfer(pvt_data, QCOMTEE_TPM_TRANSFER_START);
> 
> As per your reply to Amir on v2, TRANSFER_START is only an optimization hint
> for the dTPM SPI transfer. Do we really want to fail every TPM command if
> it fails? tpm_try_transmit() aborts the command on a cmd_ready() error,
> while the go_idle() return value is ignored anyway.

Yes, it's an optimization command and I wanted to understand why the
optimization fails so kept return value in recent revision.
To make overall feature work without optimzation, will drop return val.
For go_idle, even after returning value still TPM layer won't honor so
it's no-op.

>> +}
>> +
>> +static int tpm_qcom_go_idle(struct tpm_chip *chip)
>> +{
>> +	struct tpm_qcom_private *pvt_data = dev_get_drvdata(chip->dev.parent);
>> +
>> +	if (!pvt_data->is_dtpm)
>> +		return 0;
>> +
>> +	return tpm_qcom_transfer(pvt_data, QCOMTEE_TPM_TRANSFER_END);
>> +}
>> +
>> +/*
>> + * The raw TPM2 command in @buf is sent directly as send_command's UBUF-in
>> + * param and the raw TPM2 response is read back from its UBUF-out param.
>> + */
>> +static int tpm_qcom_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
>> +			 size_t cmd_len)
>> +{
>> +	struct tpm_qcom_private *pvt_data = dev_get_drvdata(chip->dev.parent);
>> +	struct tpm_header *header = (struct tpm_header *)buf;
>> +	size_t resp_len = min_t(size_t, bufsiz, TPM_QCOM_REQ_RSP_SIZE);
>> +	int ret;
>> +
>> +	if (cmd_len > TPM_QCOM_REQ_RSP_SIZE)
>> +		return -EIO;
>> +
>> +	u8 *response __free(kfree) = kzalloc(resp_len, GFP_KERNEL);
> 
> This bounce buffer isn't needed. qcomtee copies the input UBUF into its message
> before the invocation and copies the output UBUF back only after it
> completes, so you can rather pass @buf directly for both:
> 
> 	ret = tpm_qcom_send_command(pvt_data, buf, cmd_len, buf, &resp_len);
> 
> and drop the kzalloc() and memcpy() below.
Sure.

-- 
Regards
Kuldeep

