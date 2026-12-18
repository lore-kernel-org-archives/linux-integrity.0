Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589448;
	b=GtRYMQRvr3xSyZzv3V6+buyEq94NtzekqVXkNZYsyEdT7cb7NI1iAKzDO0byBSHrxVB6
	 /aL8x9JY4m4OUPbwxqrWBGrDBBN8uauE9gKK2bZ89OdF1FqhkXwvTYn+/5kIwxdO0L9XN
	 xdGbjkl62TpaeaWig8KoSTRPk7Mh5AN/CWbRedVqqlcWMeBg2HOq/h3DIaC+dtz6iAqeh
	 rENVOLw6h8jvfJQ+NcwPOeJnGS5iG16PncIyjqMoXCaWOhxRyOpVUUf9yz6Dx9wgtK3Ks
	 YlfPw37643hEO9gURzZZUitqcRGXZe0iyaaauPfCeAMqUY2xvSMTsIHIziTkv2d20Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=duCy/4mi5oBm3PjU4vnbozvz++lRRLYGTdgsnd7NeOI=;
	b=qK/Kec7M+xHGSyntxYCTbG0CWmf1W1adlwa/PRsSgK+okMWznx0iJCwVqRuBMlJIbtsc
	 8PMXC+E+5QE9nn8X6fvHJQatpgaF5XBBAI8oFNOFQYYC7SKjBuYGXcR4cm+ZbskO5Kp/1
	 LwMADYXvwq+ZrZ0bN2PTTUiMPTg8sEeP2H1hj5p/zER88wj0VyxgAR84c6qJEqY8KNdAh
	 QE6UYmwSmCGRMLGZmANmCNmURcuNnXj/q+O/D0WlM/wyt8p9K74yEvrR0PMc853/3AU0L
	 Km1BxzOv7zh5Df/06vVi1LbWjQlr24pxRyjPMzN9s+sZqzXjPYSMc5HZhWDzP/eJFHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cvG+3wo+;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320BF606A33D
	for <linux-integrity@vger.kernel.org>; Fri, 18 Dec 2026 10:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320BF606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cvG+3wo+
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec2361c706so1038094f8f.3
        for <linux-integrity@vger.kernel.org>; Fri, 18 Dec 2026 02:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797589446; x=1798194246; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=duCy/4mi5oBm3PjU4vnbozvz++lRRLYGTdgsnd7NeOI=;
        b=cvG+3wo+bhO2b2jWVXGF4jZ0A7Axp4O57yJgfhNBlCf1hzhWclza8jLaK44l3p6yyT
         Ds9DYWOvi3aBJvU99TtQpMxwLwIEfT9Cg9aYhz0P6NVuZR37evj07RfYSOkggQi9mpGo
         NuOVXHwWwrzqJ+/bCBIz5uyQfB6Y8QrvolUwfFhAVwqQDbDDCskaYE+bGBaIZobl5uqF
         VMaqBfXzmJMA1hBvZPBAwxp0vrUZf/sngWcjbAjfO/CcLdNquNPzfHXw+0MWY2kCKLnQ
         Tuzion8PRjMiVE+Rgi5va+x7ylhgCGchIIkJKZ7APnEht3nHFwFfMAdq03o+CjA3ePza
         sOdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589446; x=1798194246;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=duCy/4mi5oBm3PjU4vnbozvz++lRRLYGTdgsnd7NeOI=;
        b=bzSHM7GS+zqLEBmyAlTmyaOCZb8g3FguFzzKxvdvNCYaaizGsFFfzIf6MZsQIpvQZC
         BOZ602Z9YR59qTSTSkq7kXId8rxMaRUfFc438rPwzpMd5qVce1g8tDfK9hRpsLfkiLm/
         KfMG1abRYsQqMWpCzyyLXGcb9Hyn9NT7y5OKZ6PdJ4xHp12I7j6SDWPeZBsTh0MiCzFm
         cdYKD2hOOgGqzyw7AyUFRTsGPC9gV3xGtEpy3RafpNBqXA8bzz+eHAlXdD0pXKbgQeSy
         Fc3TzYQQwzI+NEH8QVQfKqCT0FU3gDS2hetsdQ6kzYfCkYji8ov+dhVvPO+KyxKYrLIq
         oFXg==
X-Forwarded-Encrypted: i=1; AL+hErGWKq4fUN2tiD3tv6Fyln6JAasGUTBN8pQGfBt6YLRyruBo9usuJtJzzO9nuOmTm+tWEouxXu5VFDujhB54XOE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDDllK/MDqvbl9yQVvlEQqHFsot/LeRyN0PDcnDXPrGwEphAgr
	ZvHodeeBjoc0HtcWHixx2RiESRwYF46HmUfrISSW8YO46DkpXLTu3iAXYMKCpKvOeaqS
X-Gm-Gg: AZFdTZfd4GVPWJwWJCgRipfvGZCFtUA/rzXoDbd59lYI1QTDtwEbpvK6swgreAnUkqq
	zv4WCLKujphb5hpvRyXHRDInoSueQf+n8RPkbf8RJiFhzn8oaES9v/Rvi6b6qvdkMdpWoPvjFug
	afdsGp+EIDnFzIBjmplkxSwVFPGim1P7WdwLfQVhTJW4bE5XOWd/xmJ5YzOrodiJaTDbWgJQ8Rb
	W58SELJD03xzquG7IMa7tWsSBmrWQhv0YLPK++uyepCpgrtRFt5/QDIW1KYs8TDoj/wxh2gsHb6
	GV8lBH1S0gVbJnNipwmxsrSXGYGDAQxwwy/zjijXfKihqgiSgKFSKGRp7C9tBcbj2s+JzwZN/cM
	oFKwLQPe0g3t3y/bX511rnCjLjqOdwLTQTzyeUKqNx2C3Ef13JyNIWWxLIfuSZIcO7v2ILpXEeV
	xS8+o5LQfDOAzMwyoVuSkYfKxA0jmOyeHHsTKqMYBRRKDotZtspVY7gWlGFduJOAGoog8udFmho
	ZAx8AktxT65TPQbBImset2KhV/d4PDnuHFF1g+GUNsjzS/KDS8rQTWQZAx77dKksfVL1YVwOG+z
	QLAU8G/BSCKCugrltmf68F/sgijIENjR2/2svVXtaLg/eOJfLeq0Bbdqv8o+s1OSGQjUd3h7LIQ
	SG4gO49OG
X-Received: by 2002:a05:600c:621b:b0:4bc:2730:fb32 with SMTP id 5b1f17b1804b1-4bd9e0efdf2mr78759215e9.9.1797589446568;
        Fri, 18 Dec 2026 02:24:06 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm31561835e9.2.2026.12.18.02.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:06 -0800 (PST)
Message-ID: <b4469c3758d313a96431c11491eefe763843147e.camel@amutable.com>
Subject: Re: [PATCH v2] ima: don't print the raw value of a kuid_t
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Mimi Zohar <zohar@linux.ibm.com>, Roberto
 Sassu <roberto.sassu@huawei.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, Dmitry Kasatkin
	 <dmitry.kasatkin@gmail.com>, Eric Snowberg <eric.snowberg@oracle.com>, 
	linux-integrity@vger.kernel.org, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 11:24:04 +0100
In-Reply-To: <20261217-b4-ima-show-ids-v2-1-815be5f27d3d@bacik.io>
References: <20261217-b4-ima-show-ids-v2-1-815be5f27d3d@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 10:34 -0500, Josef Bacik wrote:
> ima_policy_show() prints the raw values of kuid_t and kgid_t, which
> only
> happen to be the ids in the initial user namespace.=C2=A0 Use from_kuid()
> and
> from_kgid() instead.=C2=A0 We have these helpers so that we don't have to
> audit
> all the users when we change something about these types.
>=20
> And this prepares such a change.=C2=A0 With isolated user namespaces a
> container
> gets all the uids and gids for itself, and doesn't need a range of
> the
> host's.=C2=A0 kuid_t and kgid_t get 64 bits for that, and the upper half
> says
> which user namespace the id is from.=C2=A0 So the raw values don't fit in
> a %d
> anymore.
>=20
> No functional change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM. Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> v1:
> https://lore.kernel.org/all/20261215-b4-ima-show-ids-v1-1-ab25149a44c5@ba=
cik.io/
>=20
> v1->v2:
> - Said what it's for (Mimi, Serge).
> - No change to the code.=C2=A0 from_kuid() does a bit more work than
> printing the
> =C2=A0 raw value, but this only runs when somebody reads the policy.
>=20
> =C2=A0security/integrity/ima/ima_policy.c | 18 ++++++++++++------
> =C2=A01 file changed, 12 insertions(+), 6 deletions(-)
>=20
> diff --git a/security/integrity/ima/ima_policy.c
> b/security/integrity/ima/ima_policy.c
> index 2dc1d93aa768e..46e08a0bca667 100644
> --- a/security/integrity/ima/ima_policy.c
> +++ b/security/integrity/ima/ima_policy.c
> @@ -2221,7 +2221,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_UID) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry-
> >uid));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kuid(&init_user_ns, entry->uid));
> =C2=A0		if (entry->uid_op =3D=3D &uid_gt)
> =C2=A0			seq_printf(m, pt(Opt_uid_gt), tbuf);
> =C2=A0		else if (entry->uid_op =3D=3D &uid_lt)
> @@ -2232,7 +2233,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_EUID) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry-
> >uid));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kuid(&init_user_ns, entry->uid));
> =C2=A0		if (entry->uid_op =3D=3D &uid_gt)
> =C2=A0			seq_printf(m, pt(Opt_euid_gt), tbuf);
> =C2=A0		else if (entry->uid_op =3D=3D &uid_lt)
> @@ -2243,7 +2245,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_GID) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry-
> >gid));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kgid(&init_user_ns, entry->gid));
> =C2=A0		if (entry->gid_op =3D=3D &gid_gt)
> =C2=A0			seq_printf(m, pt(Opt_gid_gt), tbuf);
> =C2=A0		else if (entry->gid_op =3D=3D &gid_lt)
> @@ -2254,7 +2257,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_EGID) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry-
> >gid));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kgid(&init_user_ns, entry->gid));
> =C2=A0		if (entry->gid_op =3D=3D &gid_gt)
> =C2=A0			seq_printf(m, pt(Opt_egid_gt), tbuf);
> =C2=A0		else if (entry->gid_op =3D=3D &gid_lt)
> @@ -2265,7 +2269,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_FOWNER) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry-
> >fowner));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kuid(&init_user_ns, entry->fowner));
> =C2=A0		if (entry->fowner_op =3D=3D &vfsuid_gt_kuid)
> =C2=A0			seq_printf(m, pt(Opt_fowner_gt), tbuf);
> =C2=A0		else if (entry->fowner_op =3D=3D &vfsuid_lt_kuid)
> @@ -2276,7 +2281,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_FGROUP) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry-
> >fgroup));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kgid(&init_user_ns, entry->fgroup));
> =C2=A0		if (entry->fgroup_op =3D=3D &vfsgid_gt_kgid)
> =C2=A0			seq_printf(m, pt(Opt_fgroup_gt), tbuf);
> =C2=A0		else if (entry->fgroup_op =3D=3D &vfsgid_lt_kgid)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-ima-show-ids-75961dd6fcc0
