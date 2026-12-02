Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213100;
	b=MtURdJBORHfNlPQ6iK3iVkeSbNHpdn/bbawPDQAGn+0tOfrtmxsCNJhVr/fXZ16U3L1j
	 +TGNiFSGZSA8NSVeH9y8Pa6wS2pyXYd2HEQj7PUupKBWI7Qr8ku3tR4yZqX2d8U2bw6x2
	 sVu9NR4GvgJKLOTtnCmHQtDm3JfZKlUi491NzgcHy+9P3Frq5u5slgVpGvrSUUSD5REHk
	 32ZvQ7Ki/5dzB6G6dzgg0MSwxRa7fuURM03EgDt6Rjqe0yKwAgkVwGx9ljz6QShu9KSZS
	 d9bwBOoXSN0ptq0W5mxB1gvcpxMY3FJWayV8kyLr5JbZvrTbqQjGxUmwWBTWvwo5o4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213100;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Subject:From:To:
	 Cc:Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=RSQcY9qttmTmRNgAlIAFBk8yhPG+z2e8ViZJj1i/eS0=;
	b=WEeYIR79rO0hapFVLf4g4FPBQDdJahH3V3zXc76YAcncB8owE/jsJPCUfaE/vCwBF0ws
	 b6tr9usxlIu3l1TvAS4UhlJYo23+PZBIm5xDbMp2X6dC+a3y+SugDwehDgLa0YBlhGA07
	 8OYy6jGOz2uccH0rAoziQdQ/lqHsFnZnCPl8aCEVr+5A7BTtt8a+MLjEINOWhKh/ffhTa
	 VeJt6DLh5K7l4Lf1HGsUoRD4DbjSLtipBG4lM4j2IIYPgoHgHmdxvqOkBgsz1kUACBeyB
	 0Sp6b/xIb017m0Wk6Y/XndJYf0sg5OhU9KdnIW4en/scDeWNpHMTKqhSWUp4c9Huz8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.154
Received: from frasgout12.his.huawei.com (frasgout12.his.huawei.com [14.137.139.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BF1606A31A;
	Wed,  2 Dec 2026 12:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56BF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jfbyY56pBztK2H;
	Wed,  2 Dec 2026 20:04:05 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id EBD6040491;
	Wed,  2 Dec 2026 20:04:54 +0800 (CST)
Received: from [10.204.63.22] (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0BWY1FfCRBrKks+AA--.1104S2;
	Wed, 02 Dec 2026 13:04:54 +0100 (CET)
Message-ID: <67cb8cb4f78e41359b15089c59b266847bfbbc2a.camel@huaweicloud.com>
Subject: Re: [PATCH] ima: free the restored template entry on error in
 ima_restore_measurement_list()
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
To: Cong Nguyen <congnt264@gmail.com>, Mimi Zohar <zohar@linux.ibm.com>, 
 Roberto Sassu <roberto.sassu@huawei.com>
Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, Eric Snowberg
	 <eric.snowberg@oracle.com>, linux-integrity@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 02 Dec 2026 13:04:43 +0100
In-Reply-To: <20261127073233.181925-1-congnt264@gmail.com>
References: <20261127073233.181925-1-congnt264@gmail.com>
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
X-CM-TRANSID:2hC2B0BWY1FfCRBrKks+AA--.1104S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Zr1UXw4xWr1DCr1DKF1DAwb_yoW8Ar4kpa
	nrWF17GFW8Jr97Kr1fXa47uF4fu3ykXryUXan8Gw17KFy3Ar90kr43G3Z29rWDtryUZFy0
	qa4qqrZ8uw4qvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUylb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vI
	r41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8V
	AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E
	14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUotCzDUUUU
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgABDWsPjTxicwABsL

On Fri, 2026-11-27 at 14:32 +0700, Cong Nguyen wrote:
> ima_restore_template_data() allocates a template entry that the caller
> owns once it returns success. ima_restore_measurement_list() breaks out
> of its loop without freeing it when ima_calc_field_array_hash() fails
> or when ima_restore_measurement_entry() fails, so the entry, its digests
> and its field data are leaked.
>=20
> Free the entry with ima_free_template_entry() on both paths.
>=20
> Fixes: 1ea973df6e21 ("ima: Calculate and extend PCR with digests in ima_t=
emplate_entry")
> Fixes: 94c3aac567a9 ("ima: on soft reboot, restore the measurement list")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Reviewed-by: Roberto Sassu <roberto.sassu@huawei.com>

Thanks

Roberto

> ---
>  security/integrity/ima/ima_template.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>=20
> diff --git a/security/integrity/ima/ima_template.c b/security/integrity/i=
ma/ima_template.c
> index 16154078fd70..d5256da8f76e 100644
> --- a/security/integrity/ima/ima_template.c
> +++ b/security/integrity/ima/ima_template.c
> @@ -526,6 +526,7 @@ int ima_restore_measurement_list(loff_t size, void *b=
uf)
>  						entry);
>  			if (ret < 0) {
>  				pr_err("cannot calculate template digest\n");
> +				ima_free_template_entry(entry);
>  				ret =3D -EINVAL;
>  				break;
>  			}
> @@ -541,8 +542,10 @@ int ima_restore_measurement_list(loff_t size, void *=
buf)
>  		entry->pcr =3D !ima_canonical_fmt ? *(u32 *)(hdr[HDR_PCR].data) :
>  			     le32_to_cpu(*(__le32 *)(hdr[HDR_PCR].data));
>  		ret =3D ima_restore_measurement_entry(entry);
> -		if (ret < 0)
> +		if (ret < 0) {
> +			ima_free_template_entry(entry);
>  			break;
> +		}
> =20
>  	}
>  	return ret;

