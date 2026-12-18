Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578261;
	b=LdhbSEqorEOovepLl0jN5+bDogUqiEVJfyVv1DFzBqQj6ngqyP1iICqPBgQDVdffFboX
	 kbVBA+yw9NCAtsrO+26DRftIx9ywLoLup2+ZOC1lKgGP/T1XO3SA1vSWupGaYBMlrHw18
	 7opolEN5ygAgV69BULXROe2aWpfLSGB2+AfhBR4fE+8axpGgD7R6LsGBrzu9Iyi0BF0T0
	 HokQGUdu+6TTlI7sivf/KxE9tvBnXwtNqmKQRqxVk3spVhbD4R8Q8ocs5yICv7q10yWf1
	 sZX7aSulJ7NgIiIireGgUUKbyDP4q2c9PKvnwYiW6kkSJD0EvtbQ1XIDr9sKlWCgsVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578261;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MXYgqUtD9i1ac4KyxDgk1faavBk/v+clRfqsEN1cW2c=;
	b=YkP5mE5N00MtbPlyBS5t80lyoVCEg8menXjkY1odywEX/3iVmIrDKQW7wtgn68QC8OC5
	 Gt9S08bUElRPwwIafd5S9JRloedeagEM0u1HXjKXF3dVDV70I/ID6DruLYm7dKfIlwl1T
	 ZJJ+qWs744bfgxco2wNNAWaDBosfM6ySE5i4mM8Ci9+CD9QRMoyNINJ8OLC7uZW/1a8cG
	 q/x6ZhShWeeXrgu9q5bnJVpToYhE4rbAJYLg8AjvxKnWEWE3y9/ZLfTtcI9mxxSjWPx/U
	 cQx+LoFUpPA+n5bgoe+U5YVG7SBfRD8wC4QPB+fFYQvuiblx5qWSrrCZEIg9luGc98A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FB/7M2Xn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446B7606A32F;
	Fri, 18 Dec 2026 07:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FB/7M2Xn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C7111F000D9;
	Fri, 18 Dec 2026 07:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578260;
	bh=MXYgqUtD9i1ac4KyxDgk1faavBk/v+clRfqsEN1cW2c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=FB/7M2XnNzRqOFEUN5H+YdpdVGgboaq01QjdAz4S2ZxFSLqa0zzykg0TD7RpOFRkh
	 5MxcjfVfYJcs72PE4Cv4q9/GeZhqvmGX/scdb0RNihPpViO1RIi86PvqHgVhjLjmIq
	 dc6myUS99l9Tr+5eYA9/i1NJ04hUoWJTFzlvBCjgFRwE367XwYmkjo8Q8OK0xRQmO+
	 VyahnYQ80mcgysSVlQeHYfMor+d7PsM6jlPSf6ZGmcb+BTVwXpFzAAtlY9y4X/d9Ty
	 Z+UqNfUqP2eIFzgPBMN0/B6AF+g1PwHFnAOO1oS7lq47UmKTVgkbtOX7Sf2BW54oiS
	 e3VXiqp8cdSbw==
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
Subject: Re: [PATCH v5 1/3] tee: qcomtee: Register qcom.tz.tpm service for
 discovery
From: Sumit Garg <sumit.garg@kernel.org>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, 
 Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>, 
 Jason Gunthorpe <jgg@ziepe.ca>, linux-arm-msm@vger.kernel.org, 
 op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, 
 linux-integrity@vger.kernel.org
In-Reply-To: <20261120-tpm_qcom_driver-v5-1-3d9321ace107@oss.qualcomm.com>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <20261120-tpm_qcom_driver-v5-1-3d9321ace107@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:47:33 +0530
Message-Id: <179757825318.126338.12637515695913955343.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=407; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=e8NAGOHAkngZppEbU9+aeKE0f1jNBqJ49uDa2bg+0jM=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJV7glMqz/aqHkh1cpg70mrJbG5Gx7MWD9Z79iEg3Pmn
 z64/YhacEcpC4MYF4OsmCJL6tdv07YJ/asNtTrBAzOHlQlkCAMXpwBMxDaB4X9UVcbhTO5G1t6w
 CUl+jw/tZmpRrLC76riK6X3YGS5P/2OMDH/4Xq5I835Z8mMf5/XYl/PKkyeeuXHVgf9bl2qyUgV
 bAAcA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> Add "qcom.tz.tpm" (QCOMTEE_TPM_UID) to qtee_services[] so the TPM TA
> is enumerated as a TEE-bus device, allowing a client driver to bind to
> it via its generated UUID.
> 
> Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
