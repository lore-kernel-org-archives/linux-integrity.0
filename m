Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893973;
	b=mBpKZBnMMdbfHaNXEp7JrRxk7Cp99/vbaKx9w5cwysnFWzuIdm3Qiy2ptURnUiDtnO37
	 2x3HqOs/dyeoIjkmvBOVtYwRnUhHKEKJ39z4gXdESll9RGiTF2Qk74P/JnoremZWDrZmv
	 P50DabCgSdabNjC3FHoC2Y7V/JlZAd/jjYySchlWhwwtGZBV4XQQ5HQ4wDKQhKxxlv9bL
	 aBaM/DedJUymnQwV2nKR5WgYE+9/+wl3sDegRP06QsX+X9LBPte041TcIOvxfyRjpAJhn
	 MWI4g57CWa1EVVNUNBiOZDvKh7ZGfKglW15TSPI9SpCdxwRZfbSSkgVv8GRSCRuLhHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893973;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=oxjD5o25z8ZzyF1t4/V+dCWaSiVDywt/klJ8kCk+r7ULvhnaj8xsqTjj+hVNyvVPys9R
	 z1o3yNPdaVMDEyrmslwuDkBY7pE88cy1EPY+IiD3GY12G3D3hSVRZqkxJTUSwxfdipFId
	 /LnXf7OrccSbGj3Tt9hpm+Ff3mmWVth8AQO78p7ga+rWH+moEq/kgzcpGFANvs5woaLNk
	 heCTB2cFD2pIOhuOdW18We/P6JH17RH9MzUw2NhC5KMZUdJeImnWf9MPKxlRi8XfG2taw
	 1hpYSqtZA4CUkfTTnH5+GgQed+3WnqHfgQB0QUFXshG7d0SN9xcVxrf5qzCHpm3C93A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=E2P939Iw;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=XA5M2h0S;
	arc=none smtp.remote-ip=23.251.234.6
Received: from e234-6.smtp-out.ap-northeast-1.amazonses.com (e234-6.smtp-out.ap-northeast-1.amazonses.com [23.251.234.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC77606A31A
	for <linux-integrity@vger.kernel.org>; Thu, 10 Dec 2026 09:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=E2P939Iw;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=XA5M2h0S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893971;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=E2P939IwxbwfKrzZfpK8t4pHVy7NzVh2yL6UUm8dm4umdxo+rYYzO9XuWYLPYzCH
	EcDxUUCHDbO5QNtPG7HfbfvGFF5UQOww9UQQlPxN4QHoz5z/BtIQ+DSRZkcppGTQWKx
	e9FDBH2C+YD1H1Gd2vjsqSdascfb7yJoF3L62KaaQA+5l86XuiZH+afdpSsPlfU1QBV
	8791eS9b+SJ1HXMdTXorwP1Ou/pggYJ2raJ+gRNX5kvnk7FmLBxQ8p4tp/eS9xB6mPX
	iVKBhGZ/7WqsHcVHkyTjhjrBt74W3asUy8imLqiFfOZpIiOJ8TJhkWpbWUP5PXQLmKA
	GDu2PxvEkA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893971;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=XA5M2h0SjeNAcLYzaCqv6rP0mEy6TV08E0FXPFWRxEGv3012U8oV50IQC6dXDjlY
	rZn9G7jN+SHVhnpjU1En4YOY7gKDlZkJB7AU4EXgHBQlidvXpFIVELn2egTUPBofagB
	TT5PgAYNLj062s7WPSHJJfllWJMauqlZXzFgUh8s=
From: Customer Care <care@chinamailservice.com>
To: linux-integrity@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8B?=
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f3a1565-d8ce2f05-5814-4b9d-b637-a660ab625f26-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:12:51 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.6

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8D=E2=80=8B
