Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212280;
	b=jwQUBEG3ajrIr721ZNdTAIbBkg7FWA48Sr9Yq/xrIBoGa/5MdawqVNW0eNQs0t1Caius
	 epHuJa9trQLXO4NTSSKSuDRTb+5czkiRELG+jsus+8B27Qjo8HUSczfRBW943G5o6TGFD
	 WwYCkE2jWY1mPOATZr1NYiLUI4jKPn7wLifgW+z0ajN045eltIq8/CNwIzbzfZzt6MKKx
	 /2K8RFcPKPQe66VEjIxwzgvQqSzM9TVwuYuiRbbF/MObJu6eT/LFkLbiyaqb1b2QJ2yCj
	 QsYKgiJSyH+VASuOs8bUUyeQxZyIimCPcKjYP5samB6SN4SoRuz6QkXGmkdOZVSxFAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212280;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Subject:From:To:
	 Cc:Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EQ/o9ohGcVnBDHiMsRqVs5rBhe3zGA+mHMBmPus61GY=;
	b=MPKPQ4J1DRUNzfzy90xR+JTn6/B83DXJinevI4aBvxw6sL4jTymt1U9BmgnM/O17BMxY
	 NcMMbyrEY8ajYbJB2A77bsu88wbHKdonnEdWpOvA9odgP4iDSttJFt5fEJaDMzr2rLUDi
	 m9Z627XLlxgo/U2ti/l5FH46O+Yg99fZj45yOWPfdurnxClN0kvY6Yp2WiktdfCIOIJVU
	 WYxgzBVaaajh0bUyRQJczM4yZKpIHggF+Qgh5yQWy03G5+2FzZq+NB5DDRs/m3hlqaoQm
	 k4YpjwssrV4VkX601FK1ZiXXCWtdiN9ouV4izYD5wF2rSJT8BRrYBS7Cn2FctTDZiVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.46
Received: from frasgout13.his.huawei.com (frasgout13.his.huawei.com [14.137.139.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAC1606A31A;
	Wed,  2 Dec 2026 11:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AAC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout13.his.huawei.com (SkyGuard) with ESMTPS id 4jfbfd46YgzpV3g;
	Wed,  2 Dec 2026 19:50:17 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id E5C3740491;
	Wed,  2 Dec 2026 19:51:10 +0800 (CST)
Received: from [10.204.63.22] (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0C2v00nBhBruEQ+AA--.31538S2;
	Wed, 02 Dec 2026 12:51:10 +0100 (CET)
Message-ID: <1024afa694b93e2dd91d6cb31daa7ced05e79d57.camel@huaweicloud.com>
Subject: Re: [PATCH] ima: free the rule label list in ima_free_rule()
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
To: Cong Nguyen <congnt264@gmail.com>, Mimi Zohar <zohar@linux.ibm.com>, 
 Roberto Sassu <roberto.sassu@huawei.com>
Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, Eric Snowberg
	 <eric.snowberg@oracle.com>, linux-integrity@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 02 Dec 2026 12:50:59 +0100
In-Reply-To: <20261127072927.172066-1-congnt264@gmail.com>
References: <20261127072927.172066-1-congnt264@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1 
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:2hC2B0C2v00nBhBruEQ+AA--.31538S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Jr48Kw4UAF4DCr18Cr4kWFg_yoWktFXEk3
	Z5Zr1xJw43Xrn3Aay0vFZ3GrZ3Wrs0yr1FgFyFgwn3Za47Zwn8W3WxXFn3XrWUJrZrXF4Y
	93sxW34akrnIqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E6xAIw20E
	Y4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kEwV
	A0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x02
	67AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r1j6r4UM28EF7xvwVC2z280aVCY1x0267
	AKxVW8JVW8Jr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2
	j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7x
	kEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCF04k20xvY0x0EwIxG
	rwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4
	vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IY
	x2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26c
	xKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAF
	wI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UK2NtUUUUU=
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQABDWsPjU5hegAAsx

On Fri, 2026-11-27 at 14:29 +0700, Cong Nguyen wrote:
> ima_parse_rule() allocates entry->label as an option list, like
> entry->keyrings, but ima_free_rule() only frees entry->keyrings. The labe=
l
> list is leaked when a rule is freed, for example when a policy write
> containing "label=3D" is rejected.
>=20
> Free entry->label next to the keyrings list.
>=20
> Fixes: 47d76a484050 ("IMA: limit critical data measurement based on a lab=
el")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Reviewed-by: Roberto Sassu <roberto.sassu@huawei.com>

Thanks

Roberto

> ---
>  security/integrity/ima/ima_policy.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/security/integrity/ima/ima_policy.c b/security/integrity/ima=
/ima_policy.c
> index 2dc1d93aa768..c3c4faa99f5f 100644
> --- a/security/integrity/ima/ima_policy.c
> +++ b/security/integrity/ima/ima_policy.c
> @@ -410,6 +410,7 @@ static void ima_free_rule(struct ima_rule_entry *entr=
y)
>  	kfree(entry->fsname);
>  	kfree(entry->fs_subtype);
>  	ima_free_rule_opt_list(entry->keyrings);
> +	ima_free_rule_opt_list(entry->label);
>  	ima_lsm_free_rule(entry);
>  	kfree(entry);
>  }

