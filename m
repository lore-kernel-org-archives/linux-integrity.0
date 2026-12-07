Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681450;
	b=U1G1LlNYAOGwfji1rFMZp7sJTPyv3/K9d8e777OqH2pHMbhjXxWjDEYBkEQy4TfM7AeI
	 sXpm2lZ6kgaOBzK8lfgCUwdpbA9uTOdhA0NLpNSD+tpyONzPTflhhGKEPM8vIXt+7EBAR
	 X6SB3ctUZfwKwNOYEFBLdPJTgHiiGaqrQCx4GIh8YL6+fMZrYNYOy0ga13ycRjtS6xSS6
	 a5SzMiNUCiwJSmoXMNvEsqrY9ANBaa6uCgMhDYU2zcn9nvBJ2knTnCN2ydfyGVeBkLn0P
	 7dyVIKwDT2SN16diwJ/AWAIR4hCxSoSCkR+1xi3XCbLsv2PO4BZIH1GQDZ8OCMbwg6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681450;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Mime-Version:Content-Type:
	 Date:Message-Id:To:Subject:Cc:From:References:In-Reply-To:
	 X-Scanned-By;
	bh=i/9ueB0i9D5pEAy5jkhte/Zxg2hsnUngER+NRkU+b3A=;
	b=qBPjbvFcny27T8yQNOdxcimPUHCVJAENKeIwjrTNsLNg0jdLRR/GzvaBla2AfdhaF8Cz
	 M8D3/xU7puYcKtSM++bfEwBucU2OX/+LY+V4424qzZGSGhXn6PMxbUILT5fuQhv3lbeGk
	 0NS4QB4Frp/Hn/MWB6EnkBL2fVGT8c7nC1TPvUlJg/hhy5Q9gRaaDqc80VL+koooWxMN4
	 lZzB8ratT2rgIG/Ex87PasuY88QT0nd+P3g6f4Cf3cjfw8TJNERxIX1MzAx74ucelUMeq
	 +uVnh08EPWRaFj131dQGl3AbNiT7uFlI3PCPnNui2k1OVBMbeHIjdx75V1LD2jlVBNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q8+EcWvZ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3398B606A33C
	for <linux-integrity@vger.kernel.org>; Mon,  7 Dec 2026 22:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3398B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q8+EcWvZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796681449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=i/9ueB0i9D5pEAy5jkhte/Zxg2hsnUngER+NRkU+b3A=;
	b=Q8+EcWvZTCAm+fztObxnM3hCvlexjZLcsDssJr3RCr+pkMWy98apaTkIxpz+SIVWGnxCDD
	swhiC/vmqxjPYeVnGOLW3fAn73SlUMF4VFzGuXJiT07OsZxCOjNdDLl7IsxITtHRaSg26q
	9u82NQyMP8MyafKtcvJdzTQzknK8B1c=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-508-CSN2eblEP2KEwU5Asro15g-1; Mon,
 7 Dec 2026 22:10:42 +0000
X-MC-Unique: CSN2eblEP2KEwU5Asro15g-1
X-Mimecast-MFC-AGG-ID: CSN2eblEP2KEwU5Asro15g_1796681441
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3639519540DF;
	Mon,  7 Dec 2026 22:10:41 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6D7B42F8;
	Mon,  7 Dec 2026 22:10:40 +0000 (UTC)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=22a4460fab3322e9acd95e6365392fb902271565a611b908320f1ba4f8c9;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 19:10:38 -0300
Message-Id: <DNEUEYII2FMS.19GUBTPVF1NBG@redhat.com>
To: "Mimi Zohar" <zohar@linux.ibm.com>, <linux-integrity@vger.kernel.org>
Subject: Re: [RFC PATCH 6/8] ima: add the 'd-modsig-list' template field
Cc: <linux-kernel@vger.kernel.org>, <keyrings@vger.kernel.org>,
 <roberto.sassu@huawei.com>, <dhowells@redhat.com>, <bauerman@linux.ibm.com>
From: "Bruno Meneguele" <bmeneg@redhat.com>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
 <20261127025912.1383750-7-bmeneg@redhat.com>
 <d8d9686b5462d8a39716c9f60c416738298a50eb.camel@linux.ibm.com>
In-Reply-To: <d8d9686b5462d8a39716c9f60c416738298a50eb.camel@linux.ibm.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

--22a4460fab3322e9acd95e6365392fb902271565a611b908320f1ba4f8c9
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8; format=Flowed

On Mon Dec 7, 2026 at 12:04 PM -03, Mimi Zohar wrote:
> Hi Bruno,
>
> On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
> [...]
>
>> @@ -524,6 +558,75 @@ int ima_eventdigest_modsig_init(struct ima_event_da=
ta *event_data,
>>  					     field_data);
>>  }
>>
>> +/*
>> + *  ima_eventdigest_modsig_list_init - add the content digest of each m=
odsig
>> + *  signer to the template data.
>> + *
>> + *  Unlike 'd-modsig', this field describes an appended signature with =
any
>> + *  number of signers, which may use different algorithms. It is a tabl=
e as
>> + *  follows:
>> + *
>> + *      <u32 count> x (<u32 entry_len><entry>)
>> + *
>> + *  with one entry per signer, in the order of the 'modsig' field, so e=
ntry i
>> + *  describes signer i, and with the pair <entry_len><entry> repeating =
<count>
>> + *  times.
>> + *
>> + *  An entry has the 'd-modsig' format, see ima_modsig_digest_entry().
>> + */
>> +int ima_eventdigest_modsig_list_init(struct ima_event_data *event_data,
>> +				     struct ima_field_data *field_data)
>> +{
>> +	unsigned int count, i, err_count =3D 0;
>> +	int len, rc;
>> +	size_t buf_len;
>> +	u8 *buf, *p;
>> +	u32 val;
>> +
>> +	if (!event_data->modsig)
>> +		return 0;
>> +
>> +	count =3D ima_get_modsig_signer_count(event_data->modsig);
>> +	if (!count)
>> +		return 0;
>> +
>> +	buf_len =3D size_add(sizeof(u32),
>> +			   size_mul(count, sizeof(u32) +
>> +				    IMA_MAX_DIGEST_ENTRY_SIZE - DIGEST_TYPE_NAME_LEN_MAX));
>> +	buf =3D kmalloc(buf_len, GFP_KERNEL);
>
> The number of appended signatures, and their types, are provided by whoev=
er
> signed the file.  Is there a limit on the number of signers?
>

No. There is no official limit from the specification, neither from PKCS#7
parser. It's limited by the signature length and, consequently, file size o=
nly.

>> +	if (!buf)
>> +		return -ENOMEM;
>> +
>> +	p =3D buf;
>> +	val =3D ima_canonical_fmt ? (__force u32)cpu_to_le32(count) : count;
>> +	memcpy(p, &val, sizeof(val));
>> +	p +=3D sizeof(u32);
>> +
>> +	for (i =3D 0; i < count; i++) {
>> +		len =3D ima_modsig_digest_entry(event_data->modsig, i,
>> +					      p + sizeof(u32));
>> +		if (len < 0) {
>> +			/* Keep walking signers' list, even on failure, to
>> +			 * maintain allignament with modsig.
>> +			 */
>> +			rc =3D len;
>> +			len =3D 0;
>> +			err_count++;
>> +		}
>> +
>> +		val =3D ima_canonical_fmt ? (__force u32)cpu_to_le32(len) : len;
>> +		memcpy(p, &val, sizeof(val));
>> +		p +=3D sizeof(u32) + len;
>> +	}
>> +
>> +	/* Like 'd-modsig', don't measure if the list has only bad digests */
>> +	if (err_count < count)
>> +		rc =3D ima_write_template_field_data(buf, p - buf, DATA_FMT_HEX,
>> +						   field_data);
>
> The empty entries keep the list aligned with the signers in modsig.  The
> measurement is dropped only when an entry couldn't be created for any
> signer.  Why not still measure in that case?  Dropping it means the file
> is loaded without a measurement, and the modsig field would still let a
> verifier see the signers.  Failing makes sense for -ENOMEM, but not for a
> bad digest.
>

That's precisely my cover letter question #1 and I agree with your point.

> thanks,
>
> Mimi
>
>> +	kfree(buf);
>> +	return rc;
>> +}
>> +
>>  static int ima_eventname_init_common(struct ima_event_data *event_data,
>>  				     struct ima_field_data *field_data,
>>  				     bool size_limit)





--
Bruno Meneguele
PGP Key: http://bmeneg.com/pubkey.txt


--22a4460fab3322e9acd95e6365392fb902271565a611b908320f1ba4f8c9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQFGBAABCgAwFiEEdWo6nTbnZdbDmXutYdRkFR+RokMFAmsXLt8SHGJtZW5lZ0By
ZWRoYXQuY29tAAoJEGHUZBUfkaJD6yAH/iiUjfxuGygkrA+5BWQvvUwi4CUTIZB0
a2AVIMx6tx0mbrVRXf02QOJRTFAmU5OZBitFWPFaSbkwS8ie4ZNY/FI/WRNl5lrn
O1G5uvNwCl3mcXfUSjW+8rvLnlfPBxD/RjLH0yWr2cy57fjsUMkFJkmjd1tkky+T
8ZhTLx5YnYqzNNtpxkpXDCkTmYQJPRjwZVgubFpF66cfXaakbwoXdRgVzKiF2gT2
xc01pTYFs6Vvb/WdZjZbEF3op+E/tC/m4iCPZya3yAoEEiv/4Urq8kICxnSXesAe
Fby3Hq8akGKWbhNaf0Hm6IxIubNl44vsLDUv1FTQcZ5iv//ZWiW8ibg=
=+LfM
-----END PGP SIGNATURE-----

--22a4460fab3322e9acd95e6365392fb902271565a611b908320f1ba4f8c9--

