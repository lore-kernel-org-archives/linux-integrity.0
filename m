Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874648;
	b=kdmolhV/YBYZy1qVrUF5pd54Qq0EkUeHayRB6/Qnv2NYtNaX9R9ZF+VoBu78z22nQs3d
	 b+ikftzKSEliB+liKsAzbcDp9ab+wULwTCgHi5gzXjO7hiXWcfD4/fPb3GQcKEd4YZrq/
	 QO0fD+6wSptR8zANVXcflYrZs8md1iMZ3ZhtIARcEFueVSUsACn20mjOSpaIY3+xe49U6
	 b3a3DLxeFgSE+4co+OUJrUSjEVKBy521SLskxApMoI+Hrut6Hq14ijg9V7AuztY/4/+yu
	 trXiIaV9yndDXR/30pBQcqhciFXomh+0QPOr0cBo8qOutMzn8TrBzVaB49aCyDam6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874648;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=;
	b=deRSZm6ywq2+W1uFL29ZtHctD/GHOiqoTt8fqOaqfER+Cv25WhhXl9WDTrx888d8+dSY
	 9pmNrkdCQJRYzXEGUax6RXAz3mmYrXGRszMzGJGa6FWhMHGDsFUuvSDj3Cbn/K93/skJ0
	 rAJtqaZhZC/5IL+eRV6nk2oGKOgB73Zsvh8tvXqCqrcTYIhhrQSrUu/raFr7BWQAB0myE
	 jga+GSERUFmsJCHCh2ZMGsx1TXSK1BqmPL1N5X55sXpVPqT7M3hqCc/QCooKznqJ+gcjX
	 H0zXatl2sOlNV0G0bK7l+aLy2O56OB61/gPWGAPY4P6jX+vt3eOqs5iCWPYFSG7YIjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dtfI+lmW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DsLng+u3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B126960B2EA8
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 17:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B126960B2EA8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dtfI+lmW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DsLng+u3
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQO6e3824566
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 17:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=; b=dtfI+lmWY8ZL0cry
	Ghi0Q9htPsB3jnr0BhdLPoFjCjvae2OqwU/2ymFtzeQc/h7/GAPgUYfnDyX+htA1
	hEBFUAPSKHMcWg/QMrUvChN4UCCbaA2JKR2AMsbfDHKUBudlKM/zlUncAhb2fBva
	fxLkvFFpBwAFnKEXlCZ8bM/hYXvLu4fo9Nk1A5U4FiNfgwSbz2K37kWeMho7kFPP
	AfS/62xs5zaF9akLi1C7CJ6NHNb74xMVpTQnqhkb+wHzr5uMSEwDnLgjiPTswgeq
	mZftoEBT1MUNk2EsjabCx17JXx46ij6qCAg+FMwlck7zOe2W1vI7/yTuSApTNEjX
	ZgH34A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq62prpnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 17:37:26 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1a5506329so2733895ad.0
        for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 09:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797874646; x=1798479446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=;
        b=DsLng+u3dtXPeXeAsQsWqyUX7bQkEcidQGY2XmWKLtHVEsZjw2qNUT64j9CYyoYZhP
         HzlyG/SFiwnuDvapElycF5uKKYahCgnl1IINsnJPw0BgonbhmY9iMUa8R0f3scOanJ5a
         ivvZgFod676tx5lpRLrJ8aQKEwQK/Mf/nD4N2NnBYT7JzdhKod7HsO8bm1ntH9/YPtPk
         vkSJ3Gyd6roUGw/A2jScP916jUsFZrkjI4oFTt3bWD0BILGBctVeO/FVL2IarnUA4wH6
         D7n8qnqtGmyUDCSg/M8CNIoHjzNFoZWrE0MDfWfGtXye00MSJO7lA/CJLp78DSyncANn
         H5Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874646; x=1798479446;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=;
        b=0YzqcjUEAM6ktwX746zKrSbMDBlsRcT4q17V0lshi/SbLkBEJaezOXvXwTNJLgc7De
         fFGSpUm+Xyluv8OCfEt2k/3qZsKbf908053F8mriuiq/+a13bNZ6ZxQy3fqy9WwGAz7z
         eqdGPR78ld6jmVIEYeDFSzV5DHUTXgr26wdY+t0xP43oNZp8WqgikJ/W4Ia8EvoPIdP3
         EtYzSMg/2zjyVrhblHZT0S+tZhXAU20ntlTYKmOCvKfndaYVjtZPa1X2uoDpyJ/darGC
         UP8xBIir858DO87S7dcEFNbwsvhaipStcmVHTH/N55cr9cwSvxUOsPFAMNvVNPYUbjI/
         yNsw==
X-Forwarded-Encrypted: i=1; AL+hErFWNDuhPp6bAgchpNbZwBlwhEBnRUWCJfoUxwLIvpbXU2QfDLonk/Diemi5Lqj6MmpZe2DQmXZO2ZvJkGlKBmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0/rV/dEZn2QsF92OD0VX9xuVgf6/SMOsXlYTjwXlqsdKBB399
	F7nLrzQ+yzq74bDyJZ+iKBa9VAyDv9kzB+9P1lZpIL1Cb6eMxKZNM8U9iEveCGLSQn+xFY35cq9
	pYsSAFCL7sgN0k1ncptw/VZFWW1d0yaSzfiR4bffTkYDmtcAxYtFEBVZV4griYSGBMMpfDCM=
X-Gm-Gg: AZFdTZc82ZXg77yW6C6IDOfEM3OJVOTRqCILA4WceiQhSqszPvOw3CtPuEogAshvg4d
	W38aXUnfWh6KBj9bIbTDoFTxtBA161CjjiFqKYaLWao4mlekYcTXSwoTfgb5fWqGWjWJingkEAR
	6Zn+WNnhuFDlX8Y/qg5lsf13FvEbPbBvD4BS41eI9o0p9C95p2Zuek4VkQNZwPxxuFnepS1GlaP
	3clC+DyxFxZQKhgsg3J59twAXxrLVyb5ljVJZZVVjlxWENcvu/76pNDwSthazdu9klFEU3kdU7+
	p3PMtVtgvn5WJhjnrU60CaAbQ0BD+r4FbSCqb/kDaj3HoDyGUr0dZCbRfouEEeC87CRfFRdAmoO
	T37Z7rKR20ddL2b7+JNG0VvXClE5DL7g3zYIppkmwml3XoWJflBrbYVlDfISIlcg+7wkGOEztNa
	Vyj+DUJj7fvT3V
X-Received: by 2002:a17:902:cec7:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f7655f4961mr3692005ad.22.1797874645521;
        Mon, 21 Dec 2026 09:37:25 -0800 (PST)
X-Received: by 2002:a17:902:cec7:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f7655f4961mr3691825ad.22.1797874645000;
        Mon, 21 Dec 2026 09:37:25 -0800 (PST)
Received: from [192.168.0.3] ([183.83.139.46])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a072dd7sm51208925ad.0.2026.12.21.09.37.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:37:24 -0800 (PST)
Message-ID: <d49db4c4-3de8-4ab4-9f8e-cdca61fba1e3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:07:18 +0530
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
Subject: Re: [PATCH v6 0/3] Add TPM support via Qualcomm TEE TPM TA
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>, linux-arm-msm@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
        linux-integrity@vger.kernel.org,
        Sumit Garg <sumit.garg@oss.qualcomm.com>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
 <hf4dtpauttlxyeilhn462nwe3k5mkefuztzgqkkwd4z3auyzae@7e7xbvsjk5ah>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <hf4dtpauttlxyeilhn462nwe3k5mkefuztzgqkkwd4z3auyzae@7e7xbvsjk5ah>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: NufbCyPOhvncwk94BfqSpMSdAtdoY-RG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXxUYnHC0aaVGu
 oeaGZJRh13xON33jGxlBc7njBtrFlIPgdW1AIQr3RYz6KgHP0bmJfQiglQ92a79JeZ3vXp7cddc
 Cyr1zXXK0pi6kbBeU5MMkZWBE2XA7D0=
X-Proofpoint-ORIG-GUID: NufbCyPOhvncwk94BfqSpMSdAtdoY-RG
X-Authority-Analysis: v=2.4 cv=efqo7LEH c=1 sm=1 tr=0 ts=6b2963d6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=aiMV9DSWfJWmi0JvkpZIlw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VeEq6VHES1BVyvH2O-YA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX2DEmjlknfAOk
 7p2XGlCIwegI8zVVwDevnpmFzairMLOZuFslbVJ0VPTczPpEAWHWu6UD/f4I3YAWbFzBPoIoc70
 k4o6889T+CAkBD9Jn6o8V9dl8yc1pZIOFYTEOubgWNm9Nt08mPO3Sqt9rkQabTKQ1Vm80Ioo2xZ
 eQ1RdJyzlIqDB0F0qvzwHm4MLD/rxcqLhzZTeyZFuqf4AUtA0gFclOSqBumYBLGavtsAlylm6Bo
 AKJRqGbuypYfzufhUmbu4wmnU1CVPcP6SVHU2x327BT60SbrJix9HxnAz2h99gTMQSad3rfx9Mk
 fzM1hKVoCK4ta7y8rCQ/HEYCKjSTo1NSN/tX9nchwS55D6GDJuHHMHk0AB4snjVYQaWevYYVQ5G
 7AYudm5CtYm/cs0ZAKhR4hNA+VUgkk9b7MUNosC1/8oQwwdhDpTGE51Yx9nAFhH96z6cNHpPe42
 5GWHdGyeKxA/bLuShqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0
 priorityscore=1501 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

On 21-12-2026 21:11, Dmitry Baryshkov wrote:
> On Mon, Dec 21, 2026 at 08:50:34PM +0530, Kuldeep Singh wrote:
>> Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
>> a non-secure SPI channel from the kernel. Arm's Base Boot Security
>> Requirements (BBSR) v1.4 require that access to go through TrustZone
>> instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
>> fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
>> Execution Environment (QTEE), which talks to the dTPM (or implements an
>> fTPM) on the kernel's behalf.
>>
>> This series adds a kernel driver for that TA, built on the QCOMTEE
>> object-IPC transport (drivers/tee/qcomtee/) already used to reach other
>> QTEE services.
>>
>> This patch series functionally depends on below(first 5 changes specially)
>> for qtee service discovery.
>> - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
>>
>> Tested on Glymur-crd target with tpm2-tools utility.
> 
> Please mention, does it work with the standard WP firmware? Would it
> work on the COTS Glymur laptops?
This series is based on qcomtee mink-ipc based communication and not for
COTS glymur laptops(which is qseecom based). This is something I am
going to work and will post series by end of next month probably.
I think we had offline discussion also on this and to support TPM on
COTS glymur is in my radar :)

-- 
Regards
Kuldeep

