Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846557;
	b=ADLvc31l4AnjnVSNb30JxyX00g7VCyzKE11BsFyz1vbnP6d+KKypID3x25akzTH4Ixyu
	 SuGB5WScDxpmg3uIwrPfXgmou5muQNj6FuBwhZjJKfSD19ya1/8bpAnSI5legv6kRzF4Z
	 ePOJbyrIcw2614KRQrve8g5zFM5ICbTdMdSnYWE1P/CHLcrtywSgTsNLwhon0WaVv8QGn
	 xjgO3DnFfd36ktNgoW4+JL50TKZzsiQybLIiJbB4YpjxEjF2rBmSliB92RqQPvLREKJW7
	 Ck9MW+R1pFqJHf+BtaQxoZlRFGZYe19LSgfvPbt3MEZdazHmWSx8JFZNU4uLGP7QGag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=a4ldPQdgnyP/hLf/aaH8ocN+AvP1DLdDk3oIqEf08hI=;
	b=2vXH5v7wO72HYKomhJVfLKBfgH3UcWOOlNwZEk4uLO8LRz8vcThKVUFl46IRhKO3hqUb
	 ujZad2ohJ52PeDBNAc8r7cqMB7jZcHTgn6xpI9RBqwrEnzyJ9rx/UCw2gCu3FYsC0oKZg
	 lkcgqFtTcZrsAHqsTRpbecHUabXHfH8LAwOC/KQ8rG8GTFpWamZlYESoMoiN/iueg4h7Y
	 4eUd/LiRcEJEJm2DvFY7+yG5BAjHAq6Cc/qHUO2S7imVtnPuV8jForQ6gBtuedeWNW2Sa
	 x1Y0Dv37mu+vVEg78zklMAdqLehdOWtQrTo6kj4x6imFpxZSpFvMNxCMqnghlybZAyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Db4egFul;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EB0606A31A;
	Wed,  9 Dec 2026 20:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Db4egFul
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUF5K2219604;
	Wed, 9 Dec 2026 20:02:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=a4ldPQ
	dgnyP/hLf/aaH8ocN+AvP1DLdDk3oIqEf08hI=; b=Db4egFulBTNfn8DWI79/U8
	jVxXEfteCbhdBP5JUDA66aI3mMvfDirlFyqAMOTwEGkmKqDfngjjW+5KxHEwy5jP
	5MUGyvcRRYt1VketWTlQ57nSBT07qtnMpWYLGGKKzt84oZ86yTZ1EU58JNuXBl7v
	2kACZtgFswlUx8np1Pji9g/dQu+mEK0SMFmBohWHWHnqjSx4f9KfdSScpDigbiaC
	0teKuvqM6gDXZ8hmfse658X+0WIdhxEDTBapsLBd2TeOm/Iufz/Fkf2J52kpsRCW
	hDWGIsa1FLljeMKpaI9RD5bPMoZqcEYmUOSVqDZUZij4s5BKD/KZkzcGf+XnUJaQ
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7tgen-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 20:02:07 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GV6Bv2893095;
	Wed, 9 Dec 2026 20:02:07 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehg9rr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 20:02:07 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9K1EX16619686
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 20:01:14 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0D06858045;
	Wed,  9 Dec 2026 20:02:07 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CA78158062;
	Wed,  9 Dec 2026 20:02:05 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.77.162.217])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 20:02:05 +0000 (GMT)
Message-ID: <09e4d8ab77804ed42709f0c59778f988e450656a.camel@linux.ibm.com>
Subject: Re: [PATCH v4] ima: fix races when deleting measurement list
 records
From: Mimi Zohar <zohar@linux.ibm.com>
To: Roberto Sassu <roberto.sassu@huaweicloud.com>,
        Weibin Liu
	 <liuwb@xiaopeng.com>, linux-integrity@vger.kernel.org
Cc: linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
        Roberto Sassu <roberto.sassu@huawei.com>,
        Dmitry Kasatkin
 <dmitry.kasatkin@gmail.com>,
        Eric Snowberg	 <eric.snowberg@oracle.com>,
        Paul Moore <paul@paul-moore.com>, James Morris	 <jmorris@namei.org>,
        "Serge
 E. Hallyn" <serge@hallyn.com>,
        Steven Chen	 <chenste@linux.microsoft.com>, stable@vger.kernel.org,
        Zhu Guanglei	 <zhugl3@xiaopeng.com>, Lin Qiaojie
 <linqj@xiaopeng.com>
In-Reply-To: <7d0ec1b06038d1a6f3279e28447602342835c1e3.camel@huaweicloud.com>
References: <20261113145610.1826692-1-liuwb@xiaopeng.com>
	 <7d0ec1b06038d1a6f3279e28447602342835c1e3.camel@huaweicloud.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 09 Dec 2026 15:02:05 -0500
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX7O/99kyCSF7h
 tVk3RGjDJJev39XfuC/fykt6vo2I35drSMEA+trfGDouy6OfldIXg/U3STORxA205PVTisiQhjM
 TPXrLLMAb+4c58NpZnGZwAXEioVh38z3AIqqCjfZi2lrZzYsk+sLvDxEDi6nuIdRK+6wlxBwPEk
 becgO4RwqXkNkET2VMOsnyfF/qHkBD8qle4lvtMwwJn5X5lJkwjAMTBiOtfxwIL7JALeFDMI5oC
 7TzfKqxyIB2yIWfxWT2XYzmNAqVznNpYco4pVbxDEh7Izz0lYWdTuZO/RKQkj6iCvxSAdaq8K5k
 vg3l7YoNW+83rzIfimArkVJCtvZ/YgwwX1oTix3ZihQgUFUTZaukpfSHh3mL0bo0ZS6szizibLT
 5x9ArM24oyX7TXdUg10yIxUzJeMBK0hAKuiMYOs0WBt82FCfvtqZeNJREoZA2nePfZbnBSINYFI
 ecdCyswq5v0B+AoKc5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX4oydMFMUvKvY
 /LNxWGPWoRS/xYU4F3vayFSBnuCEW1qeHfTTXGCUfRPTYO83gJMUP/YKsGhaXQCJ4+HBIeqywcQ
 RFlCLCX4sGDdAWCHtrnZK1hev+FGgb0=
X-Proofpoint-GUID: R047ch-XAsP458blGBBYH831I_Kc3KJ_
X-Proofpoint-ORIG-GUID: Qjfu4alAWWQIjw9-p-PNKIlwi4FfrrAK
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b19b3c0 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=i0EeH86SAAAA:8
 a=VwQbUJbxAAAA:8 a=EgahoUkMAAAA:8 a=O9yZLXA1bcON3nTokY4A:9 a=QEXdDO2ut3YA:10
 a=D2SkTF70-_n5gOfERQdM:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090075

On Wed, 2026-11-18 at 10:21 +0100, Roberto Sassu wrote:
> On Fri, 2026-11-13 at 22:56 +0800, Weibin Liu wrote:
> > Without this patch, ima_queue_delete_partial() looks up the queue entry
> > at which the measurement list has to be cut without holding
> > ima_extend_list_mutex, and only takes the mutex afterwards for
> > __list_cut_position().  The comment above the cut justifies this with
> > "ima_fs.c enforces single-writer exclusion".
> >=20
> > That exclusion only covers cross-process opens and is only enforced at
> > open() and release() time.  ima_measure_lock() registers measure_writer
> > at open() time and even lets the same task open the file again by
> > incrementing measure_writer_extra_writes, while
> > _ima_measurements_write() never checks the caller's identity.  A
> > privileged task can therefore open several descriptors for the
> > measurement list and use them concurrently from its own threads.  Each
> > open() creates a separate struct file, so the f_pos_lock taken by
> > fdget_pos() serializes neither these writers nor their readers.
> >=20
> > Two racing writers can then resolve the same, or an overlapping, trim
> > position, and the second one dereferences a queue entry that the first
> > one has already detached and handed to ima_queue_delete().  Depending
> > on the interleaving this corrupts the measurement list, reads freed
> > memory in __list_cut_position(), or frees the same entry twice.
> >=20
> > Reproducer: generate some tens of thousands of measurement records,
> > open() the measurement list for writing several times from one task,
> > then write "20000\n" from that many threads using one descriptor each.
> > KASAN reports a stack-out-of-bounds access in ima_queue_delete(),
> > called from ima_queue_delete_partial().
> >=20
> > The extend mutex alone cannot protect readers: the binary and ASCII
> > file operations call seq_read()/seq_lseek(), which traverse the list
> > without taking ima_extend_list_mutex.  Readers from other processes
> > are already excluded at open time, but an independent O_RDWR descriptor
> > lets a reader thread of the writer process race with deletion from
> > another thread.  Adding a concurrent reader to the writer reproducer
> > triggers a general protection fault in ima_measurements_show(), reached
> > from seq_read().
> >=20
> > Introduce ima_measure_rwsem at the file-operation layer.  Writers use
> > down_write_killable() around _ima_measurements_write(); readers use
> > down_read_killable() around seq_read() and seq_lseek().  If a fatal
> > signal interrupts lock acquisition, return -EINTR without entering the
> > protected operation.  Cover the binary/ASCII and current/staged file
> > operations, since they all expose the same list traversal and deletion
> > commands.  The resulting lock order is rwsem followed by seq_file's
> > lock on the read side, or ima_extend_list_mutex on the write side.
> > Freeing the private trimmed list remains outside the extend mutex but
> > inside the rwsem write-side critical section.  The existing open-time
> > exclusion remains unchanged, so one task cannot delete a staged list
> > belonging to another.
> >=20
> > Keep the existing list_for_each_entry_rcu() traversal outside
> > ima_extend_list_mutex.  The rwsem serializes staging/delete writers, so
> > only ima_add_template_entry() can race with the traversal by appending
> > an entry.  The selected entry stays valid until the cut.  Take the
> > extend mutex only for the suspended check, the cut and the accounting
> > updates.  Preserve the error precedence: a short list returns -ENOENT
> > before the suspended check.
> >=20
> > Suggested-by: Roberto Sassu <roberto.sassu@huawei.com>
> > Fixes: e9b491e27bf6 ("ima: Add support for staging measurements with pr=
ompt")
> > Fixes: fcb0318a2969 ("ima: Support staging and deleting N measurements =
records")
> > Cc: stable@vger.kernel.org # v7.2+
> > Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> > Signed-off-by: Weibin Liu <liuwb@xiaopeng.com>
>=20
> Reviewed-by: Roberto Sassu <roberto.sassu@huawei.com>

Can your Reviewed-by tag be converted to either a Reviewed-and-tested-by or
Acked-by tag?

thanks,

Mimi
