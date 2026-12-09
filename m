Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810557;
	b=KZqwqRNP6hB5HInQxnUmOURNEFLmc7DMnckhkVLJRAAtq1iZve48KUKu1uVWpzGu0kaJ
	 2u9o9OgqSbgEEWbh/0giXgAwS8uimagrTJwZwkHVGs1tJIicH6mJUoBnr+fdlF2WxTttJ
	 qwRX45CsZPCQGF6u5fnX37fLDIHmnyml7H+KT6Uj/g0s0zFFFea6XOsZfcS0XDt5DaF27
	 aGfM2jcv2nVUFNEcOo/v1clrBiKB29D3JbwOggb3J05Yo4eEdCyC6vddvg8D/QUKQD+km
	 ZtULSOwcB6cO0f1qrOds5V8huTARZ3RQNnrveE6kkJ1wpino+gRM3SDofZ9MNhZJCyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810557;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=xxmdnTTCGJO1XwGvcTnc2xgYLIwefjYHdBDiy5m3kuM=;
	b=OVRdpkH3w3H3+DuB2OBW+vAQJ5+/vLjz4vvYcw1HtJ7GeP7Qq7wsdVqKVssWepLmDvPb
	 BmgCtq37rHKHuYUQFSexBXfMgYv/gETPjnbRpXcmLy0i6cWI1KnWEIWYuWn0aWcML5iA3
	 +RDAxWu1iPeofmNri4B+ukMJcf/RhH+RWvm9Df2gVe/RrIbv1CZztbrqS3ghZ9Qucd85b
	 nvXNbZAvSlPG9IfzOC5eTGjf0h/jHVGFtSQHDrDNsdOSftddP0fG4aXJT/siklVkh45U7
	 ZbQu3leggJ1AOxYb3MOFWlrV3tVzWSvlpGvDUrQp7PeRdSYusmJEFDAByZtN5GmOp+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Lte+2jyI;
	arc=none smtp.remote-ip=54.240.8.61
Received: from a8-61.smtp-out.amazonses.com (a8-61.smtp-out.amazonses.com [54.240.8.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6650F606A32F
	for <linux-integrity@vger.kernel.org>; Wed,  9 Dec 2026 10:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6650F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Lte+2jyI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810556;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=xxmdnTTCGJO1XwGvcTnc2xgYLIwefjYHdBDiy5m3kuM=;
	b=Lte+2jyIPSqUjkMXhRU+HDsJEUDR9Xce1MhWBMhTd3ZtTl4VwLZBtAGKh79t12kR
	Bs6GKsTKA56kE1uCZXaWw0dCLqd8QrMkx/k34fOe6rumm8WqTnPzlmyvLUHFEG+UI4a
	35R8FL11OskZlAXyUaAwJsDBTZ3F1dixe8dHc8l0=
From: Customer Billing <support@mslogicmx.net>
To: linux-integrity@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8C?=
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
Message-ID: <010001a25a4144ce-face4990-fc68-416d-a082-8a83732de8c8-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:02:36 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.61

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8D
