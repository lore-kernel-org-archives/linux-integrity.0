Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215836;
	b=lcPhnRggOklqbbmPG2ClTmqEkwr42wtL05H2SvoJ8SyK+ENvKwiZ5TLoQ5wPasC9KtD1
	 IsUX6L8PrbmEpceJIAHSwzFtAM9DNAoJTiXwUnciCD/jbc/OisBheNZ7oCiwRWfzBo0qb
	 5Udr9KwirwWSfBybSGE+5vQO4dZJSBuenNDzuYOfibypnB/r+8UNkp8qtjqniZsUug3jt
	 Ncj+GjXtlgtQXaho5hJn72k26Pf4yehALDp8exVsxRpUtPcCSo7CKATpsY1ddBMK7+JxZ
	 HRdJ+vOdKAxfqLInzT3btwEnsTMmYFszM0jHnBi4xOONgh/vblQisvrL54JW3oeyH2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215836;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Subject:From:To:
	 Cc:Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=GRPEqo8oUPiEenOcNBZS7S9znBXWSiVC/xYvS/B1mjY=;
	b=JCQcukY8YFj0gdXbKZFaealX0tEt2NkqP6EPmmCGudaaq1jrOrKsvrdyk9gg4JIW2AC+
	 k/T1bxkLy3Mt0aXByntpQryq9lYBapPqF4x/hbtoplNcsayspqgUdwG0tw/0eZhmlU602
	 RK9GEcSIg6YsiHgMWenxCCum84w1zjMc0/dhiP2FMjF/no7kLv01fSWmktL1lPACdWOGa
	 pnUSyY0egaUL1nB1r+eqdTFtL3Xh12sjnkTJ+3Y/4vN2zYVlJQ3oU26Qjg38dbNfocRYl
	 370mapHrDhQG6ipII7gpEVNh3663M7ysvQxNRMyGvPTGIe9zvQwJgZdIRDRMPgGndoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.46
Received: from frasgout13.his.huawei.com (frasgout13.his.huawei.com [14.137.139.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99ED5606A323
	for <linux-integrity@vger.kernel.org>; Wed,  2 Dec 2026 12:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99ED5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout13.his.huawei.com (SkyGuard) with ESMTPS id 4jfcz55wvdzpTt1
	for <linux-integrity@vger.kernel.org>; Wed,  2 Dec 2026 20:49:37 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 3CCEB404A4
	for <linux-integrity@vger.kernel.org>; Wed,  2 Dec 2026 20:50:31 +0800 (CST)
Received: from [10.204.63.22] (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0DGqF4OFBBr0f06AA--.28544S2;
	Wed, 02 Dec 2026 13:50:30 +0100 (CET)
Message-ID: <073e15e2db3880b706caf45b9ad069a5aab2cc28.camel@huaweicloud.com>
Subject: Re: [PATCH] ima: Honor pcr=0 policy rules for buffer measurements
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
To: Gong Ruiqi <ruiqi.gong@huawei.com>, Mimi Zohar <zohar@linux.ibm.com>, 
 Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin
 <dmitry.kasatkin@gmail.com>, Eric Snowberg <eric.snowberg@oracle.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nayna Jain <nayna@linux.ibm.com>,
  linux-integrity@vger.kernel.org, Weng Jiaxuan <weng_jiaxuan@163.com>, Lu
 Jialin <lujialin4@huawei.com>
Date: Wed, 02 Dec 2026 13:50:19 +0100
In-Reply-To: <20261201015448.2340726-1-ruiqi.gong@huawei.com>
References: <20261201015448.2340726-1-ruiqi.gong@huawei.com>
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
X-CM-TRANSID:nRC2B0DGqF4OFBBr0f06AA--.28544S2
X-Coremail-Antispam: 1UD129KBjvJXoW3JryftryxKw1kury7Jw4DCFg_yoW7uw15pa
	90gayUCr1ktryIkr95A3W29rZYg395tF47uws8JasYyan8ZF1v9r13Cr1q9rn8Wr1Yyr1x
	trs09rs8Cw1qyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvjb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AF
	wI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUF1
	v3UUUUU
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQABDWsPjU5m8AAAs8

On Tue, 2026-12-01 at 09:54 +0800, Gong Ruiqi wrote:

Hi Ruiqi

in general, I think it is a good practice to CC the linux-security-
module and linux-kernel mailing lists too.

> process_buffer_measurement() takes the target PCR as an int argument
> and treats 0 as "no PCR given", replacing it with
> CONFIG_IMA_MEASURE_PCR_IDX. PCR 0 is a legitimate index: it passes
> INVALID_PCR() and ima_parse_rule() accepts a rule with pcr=3D0, setting
> IMA_PCR on it. ima_match_policy() then writes that 0 back into the
> caller's variable, and the fallback immediately overwrites it with the
> default.
>=20
> As a result every buffer measurement governed by a pcr=3D0 rule lands in
> the default PCR instead: critical data, keys, kexec cmdline, raw policy
> writes, and the auxiliary blacklisted-hash record when the file's rule
> says pcr=3D0. File measurements take the other route:
> process_measurement() pre-seeds pcr with the default and lets a
> matching rule override it, so pcr=3D0 works there. The two paths disagree=
.
>=20
> Use a dedicated sentinel, IMA_PCR_UNSET (-1), for "no PCR given". A
> negative value is outside the range INVALID_PCR() accepts, so it cannot
> be mistaken for a real index, and it is resolved before
> ima_store_template(), which keeps it away from the u32 pcr_idx of
> tpm_pcr_extend() and from the shifts by pcr in
> ima_store_measurement(). Callers that used to pass 0 now pass the
> sentinel. ima_check_blacklist() passes the PCR of the file's rule on
> purpose and is left alone.

Wouldn't be better to pass the default PCR where the callers pass 0,
and remove the fallback?

Thanks

Roberto

> Fixes: e14555e3d0e9e ("ima: Make process_buffer_measurement() generic")
> Signed-off-by: Weng Jiaxuan <weng_jiaxuan@163.com>
> Signed-off-by: Gong Ruiqi <ruiqi.gong@huawei.com>
> ---
>  security/integrity/ima/ima.h                 |  3 +++
>  security/integrity/ima/ima_asymmetric_keys.c |  2 +-
>  security/integrity/ima/ima_main.c            | 10 +++++-----
>  security/integrity/ima/ima_queue_keys.c      |  2 +-
>  4 files changed, 10 insertions(+), 7 deletions(-)
>=20
> diff --git a/security/integrity/ima/ima.h b/security/integrity/ima/ima.h
> index b502854f28ee..5040b8ebf501 100644
> --- a/security/integrity/ima/ima.h
> +++ b/security/integrity/ima/ima.h
> @@ -28,6 +28,9 @@ enum ima_show_type { IMA_SHOW_BINARY, IMA_SHOW_BINARY_N=
O_FIELD_LEN,
>  		     IMA_SHOW_BINARY_OLD_STRING_FMT, IMA_SHOW_ASCII };
>  enum tpm_pcrs { TPM_PCR0 =3D 0, TPM_PCR8 =3D 8, TPM_PCR10 =3D 10 };
> =20
> +/* "no PCR given": never a valid index, see INVALID_PCR() in ima_policy.=
c */
> +#define IMA_PCR_UNSET	(-1)
> +
>  /*
>   * BINARY: current binary measurements list
>   * BINARY_STAGED: staged binary measurements list
> diff --git a/security/integrity/ima/ima_asymmetric_keys.c b/security/inte=
grity/ima/ima_asymmetric_keys.c
> index caacfe6860b1..223de01703a7 100644
> --- a/security/integrity/ima/ima_asymmetric_keys.c
> +++ b/security/integrity/ima/ima_asymmetric_keys.c
> @@ -61,6 +61,6 @@ void ima_post_key_create_or_update(struct key *keyring,=
 struct key *key,
>  	 * to the given keyring.
>  	 */
>  	process_buffer_measurement(&nop_mnt_idmap, NULL, payload, payload_len,
> -				   keyring->description, KEY_CHECK, 0,
> +				   keyring->description, KEY_CHECK, IMA_PCR_UNSET,
>  				   keyring->description, false, NULL, 0);
>  }
> diff --git a/security/integrity/ima/ima_main.c b/security/integrity/ima/i=
ma_main.c
> index fed80da3ee09..707f4073d1b5 100644
> --- a/security/integrity/ima/ima_main.c
> +++ b/security/integrity/ima/ima_main.c
> @@ -1084,7 +1084,7 @@ static int ima_post_load_data(char *buf, loff_t siz=
e,
>   * @size: size of buffer(in bytes).
>   * @eventname: event name to be used for the buffer entry.
>   * @func: IMA hook
> - * @pcr: pcr to extend the measurement
> + * @pcr: pcr to extend the measurement, or IMA_PCR_UNSET for the default=
 PCR
>   * @func_data: func specific data, may be NULL
>   * @buf_hash: measure buffer data hash
>   * @digest: buffer digest will be written to
> @@ -1149,7 +1149,7 @@ int process_buffer_measurement(const struct mnt_idm=
ap *idmap,
>  			return -ENOENT;
>  	}
> =20
> -	if (!pcr)
> +	if (pcr =3D=3D IMA_PCR_UNSET)
>  		pcr =3D CONFIG_IMA_MEASURE_PCR_IDX;
> =20
>  	iint.ima_hash =3D hash_hdr;
> @@ -1221,7 +1221,7 @@ void ima_kexec_cmdline(int kernel_fd, const void *b=
uf, int size)
>  		return;
> =20
>  	process_buffer_measurement(file_mnt_idmap(fd_file(f)), file_inode(fd_fi=
le(f)),
> -				   buf, size, "kexec-cmdline", KEXEC_CMDLINE, 0,
> +				   buf, size, "kexec-cmdline", KEXEC_CMDLINE, IMA_PCR_UNSET,
>  				   NULL, false, NULL, 0);
>  }
> =20
> @@ -1253,7 +1253,7 @@ int ima_measure_critical_data(const char *event_lab=
el,
>  		return -ENOPARAM;
> =20
>  	return process_buffer_measurement(&nop_mnt_idmap, NULL, buf, buf_len,
> -					  event_name, CRITICAL_DATA, 0,
> +					  event_name, CRITICAL_DATA, IMA_PCR_UNSET,
>  					  event_label, hash, digest,
>  					  digest_len);
>  }
> @@ -1278,7 +1278,7 @@ int ima_measure_raw_policy(const char *buf, size_t =
buf_len)
> =20
>  	return process_buffer_measurement(&nop_mnt_idmap, NULL, buf, buf_len,
>  					  "ima_policy_written", POLICY_CHECK,
> -					  0, NULL, false, NULL, 0);
> +					  IMA_PCR_UNSET, NULL, false, NULL, 0);
>  }
> =20
>  #ifdef CONFIG_INTEGRITY_ASYMMETRIC_KEYS
> diff --git a/security/integrity/ima/ima_queue_keys.c b/security/integrity=
/ima/ima_queue_keys.c
> index 8adc8863ad5a..c3077bd0e247 100644
> --- a/security/integrity/ima/ima_queue_keys.c
> +++ b/security/integrity/ima/ima_queue_keys.c
> @@ -163,7 +163,7 @@ void ima_process_queued_keys(void)
>  						   entry->payload,
>  						   entry->payload_len,
>  						   entry->keyring_name,
> -						   KEY_CHECK, 0,
> +						   KEY_CHECK, IMA_PCR_UNSET,
>  						   entry->keyring_name,
>  						   false, NULL, 0);
>  		list_del(&entry->list);

