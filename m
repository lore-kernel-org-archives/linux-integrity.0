Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409611;
	b=PqnHt/0D1LqNpXmWef/Qto8pQOLyGw4MXq7miYRW+rit7u2ffX00sKwH4LI/88R/77wk
	 yQuipWGHRcTr/e5Q0nC2vAV7P+IeRXYhntk7qmzpXqDmJVUv4+NliVLnyUB7+nuNjQ86R
	 S/mbCtC+fwIHu0VoYsAozjeC9jey/L5gpq/t7Xe2T8YzKDGmFT2ndAL1RJorsNMtknZjY
	 Q1eDOxiIF6LLAf+bdA/KorFSepw24owQuQgVSs7Mm+wbHfGSUQsJRbeWxABZHISGpIU8h
	 DNroEzg0az7j37aFY13l8gnH/k3bTRMfBvZ4DU4zgkOuuVpedpuCTJfzfVbw8LfOZKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409611;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Subject:From:To:
	 Cc:Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=FdOgtzz+r5HbnyE1W6EgJOUKvxpXDtvMhC0b5zDALM4=;
	b=qis5HSzSVl/8KmYrjewKNlphDaFJinI1LejTEM4USBy39dYm+03PXazH2Akw3yf+Dakh
	 4tUWJ/rzDLfiDIGt/4FYLV0WaVF88FDQN835DnAEb6JQhJo6lO73k7bNu/pTzt7nMgRJj
	 1qYI3DMiFOqP/hnLGgAFrbL+Pdhz6yZ5N5xQ5wQA1LoKuRhe2wZHrcZ5jO9tFbQMTCgn9
	 D73hIzWEiF+AhG0WHq6N+P42GLN8yjq/J2LXhP/sFVWwj8MFXzwMqxXfmAPRcfVp8PdWR
	 Ob13wya2R7umiM5JzMdevO/cJj7A0cLNEibeN/1+aGykJtOMmMoMw2vLcPpcVSQ7RxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.23
Received: from frasgout11.his.huawei.com (frasgout11.his.huawei.com [14.137.139.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487D0606A31F;
	Wed, 16 Dec 2026 08:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 487D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jq6Rr19Szz1HCd0;
	Wed, 16 Dec 2026 16:25:28 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id EFA0340491;
	Wed, 16 Dec 2026 16:26:40 +0800 (CST)
Received: from [10.204.63.22] (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0DWdWU2SyJrvn8XAA--.17457S2;
	Wed, 16 Dec 2026 09:26:40 +0100 (CET)
Message-ID: <e0ab027b12c629607328df142de0ce64e58a4081.camel@huaweicloud.com>
Subject: Re: [PATCH v4] ima: fix races when deleting measurement list records
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
To: Mimi Zohar <zohar@linux.ibm.com>, Weibin Liu <liuwb@xiaopeng.com>, 
	linux-integrity@vger.kernel.org
Cc: linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin
 <dmitry.kasatkin@gmail.com>, Eric Snowberg <eric.snowberg@oracle.com>, Paul
 Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge E.
 Hallyn" <serge@hallyn.com>, Steven Chen <chenste@linux.microsoft.com>,
 stable@vger.kernel.org, Zhu Guanglei <zhugl3@xiaopeng.com>, Lin Qiaojie
 <linqj@xiaopeng.com>
Date: Wed, 16 Dec 2026 09:26:27 +0100
In-Reply-To: <124f6dc00d17882aaeecbd85cf068e159d371286.camel@linux.ibm.com>
References: <20261113145610.1826692-1-liuwb@xiaopeng.com>
	 <7d0ec1b06038d1a6f3279e28447602342835c1e3.camel@huaweicloud.com>
	 <09e4d8ab77804ed42709f0c59778f988e450656a.camel@linux.ibm.com>
	 <c1c13dec-5234-4df9-ab88-3317f5483485@huaweicloud.com>
	 <124f6dc00d17882aaeecbd85cf068e159d371286.camel@linux.ibm.com>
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
X-CM-TRANSID:2hC2B0DWdWU2SyJrvn8XAA--.17457S2
X-Coremail-Antispam: 1UD129KBjvJXoWxtr1kuw48Kw4rJrW8CFy5XFb_yoWxAF4Upa
	yrK3Wjkr4kt3yayr48Kan5ZryF9ws7JayUXr1DGry5Xr90gr1Y9FWfJw1j9F9Fkrn7Jr1j
	qF4jq3sxZ3yqyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvjb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AF
	wI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUF1
	v3UUUUU
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAPDWsiB30orwABs2

On Tue, 2026-12-15 at 11:45 -0500, Mimi Zohar wrote:
> Hi Weibin, Roberto,
>=20
> The patch description is really long and could be cleaned up a bit.  It
> definitely shouldn't start "Without this patch".  I could just remove tha=
t
> phrase, or we could replace it with Claude's cleanup below.  I'm fine eit=
her
> way.  What do you think?  No need to repost the patch.
>=20
> ima_queue_delete_partial() looks up the queue entry at which the
> measurement list is cut without holding ima_extend_list_mutex, relying
> on ima_fs.c's "single-writer exclusion".  That exclusion is only
> enforced at open()/release() time, and the same task may open the file
> several times.  Each open() creates its own struct file, so f_pos_lock
> serializes neither those writers nor their readers.
>=20
> Two racing writers can resolve the same or overlapping trim position;
> the second then dereferences an entry the first has already detached.
> Depending on timing this corrupts the list, reads freed memory in
> __list_cut_position(), or double-frees the entry.  A concurrent reader
> thread can also race with deletion, since seq_read()/seq_lseek() walk
> the list without ima_extend_list_mutex.
>=20
> Reproducer: generate tens of thousands of records, open the
> measurement list for writing several times from one task, and write
> "20000\n" from as many threads.  KASAN reports a stack-out-of-bounds
> access in ima_queue_delete(); adding a reader thread triggers a GPF in
> ima_measurements_show().
>=20
> Add ima_measure_rwsem at the file-operation layer: writers take it with
> down_write_killable() around _ima_measurements_write(), readers with
> down_read_killable() around seq_read() and seq_lseek().  A fatal signal
> while waiting returns -EINTR.  This covers the binary/ASCII and
> current/staged file operations.  The existing open-time exclusion is
> unchanged.

Sure, no problem also from my side.

Thanks

Roberto

> thanks,
>=20
> Mimi
>=20
> On Thu, 2026-12-10 at 08:43 +0100, Roberto Sassu wrote:
> >=20
> > On 12/9/2026 9:02 PM, Mimi Zohar wrote:
> > > On Wed, 2026-11-18 at 10:21 +0100, Roberto Sassu wrote:
> > > > On Fri, 2026-11-13 at 22:56 +0800, Weibin Liu wrote:
> > > > > Without this patch, ima_queue_delete_partial() looks up the queue=
 entry
> > > > > at which the measurement list has to be cut without holding
> > > > > ima_extend_list_mutex, and only takes the mutex afterwards for
> > > > > __list_cut_position().  The comment above the cut justifies this =
with
> > > > > "ima_fs.c enforces single-writer exclusion".
> > > > >=20
> > > > > That exclusion only covers cross-process opens and is only enforc=
ed at
> > > > > open() and release() time.  ima_measure_lock() registers measure_=
writer
> > > > > at open() time and even lets the same task open the file again by
> > > > > incrementing measure_writer_extra_writes, while
> > > > > _ima_measurements_write() never checks the caller's identity.  A
> > > > > privileged task can therefore open several descriptors for the
> > > > > measurement list and use them concurrently from its own threads. =
 Each
> > > > > open() creates a separate struct file, so the f_pos_lock taken by
> > > > > fdget_pos() serializes neither these writers nor their readers.
> > > > >=20
> > > > > Two racing writers can then resolve the same, or an overlapping, =
trim
> > > > > position, and the second one dereferences a queue entry that the =
first
> > > > > one has already detached and handed to ima_queue_delete().  Depen=
ding
> > > > > on the interleaving this corrupts the measurement list, reads fre=
ed
> > > > > memory in __list_cut_position(), or frees the same entry twice.
> > > > >=20
> > > > > Reproducer: generate some tens of thousands of measurement record=
s,
> > > > > open() the measurement list for writing several times from one ta=
sk,
> > > > > then write "20000\n" from that many threads using one descriptor =
each.
> > > > > KASAN reports a stack-out-of-bounds access in ima_queue_delete(),
> > > > > called from ima_queue_delete_partial().
> > > > >=20
> > > > > The extend mutex alone cannot protect readers: the binary and ASC=
II
> > > > > file operations call seq_read()/seq_lseek(), which traverse the l=
ist
> > > > > without taking ima_extend_list_mutex.  Readers from other process=
es
> > > > > are already excluded at open time, but an independent O_RDWR desc=
riptor
> > > > > lets a reader thread of the writer process race with deletion fro=
m
> > > > > another thread.  Adding a concurrent reader to the writer reprodu=
cer
> > > > > triggers a general protection fault in ima_measurements_show(), r=
eached
> > > > > from seq_read().
> > > > >=20
> > > > > Introduce ima_measure_rwsem at the file-operation layer.  Writers=
 use
> > > > > down_write_killable() around _ima_measurements_write(); readers u=
se
> > > > > down_read_killable() around seq_read() and seq_lseek().  If a fat=
al
> > > > > signal interrupts lock acquisition, return -EINTR without enterin=
g the
> > > > > protected operation.  Cover the binary/ASCII and current/staged f=
ile
> > > > > operations, since they all expose the same list traversal and del=
etion
> > > > > commands.  The resulting lock order is rwsem followed by seq_file=
's
> > > > > lock on the read side, or ima_extend_list_mutex on the write side=
.
> > > > > Freeing the private trimmed list remains outside the extend mutex=
 but
> > > > > inside the rwsem write-side critical section.  The existing open-=
time
> > > > > exclusion remains unchanged, so one task cannot delete a staged l=
ist
> > > > > belonging to another.
> > > > >=20
> > > > > Keep the existing list_for_each_entry_rcu() traversal outside
> > > > > ima_extend_list_mutex.  The rwsem serializes staging/delete write=
rs, so
> > > > > only ima_add_template_entry() can race with the traversal by appe=
nding
> > > > > an entry.  The selected entry stays valid until the cut.  Take th=
e
> > > > > extend mutex only for the suspended check, the cut and the accoun=
ting
> > > > > updates.  Preserve the error precedence: a short list returns -EN=
OENT
> > > > > before the suspended check.
> > > > >=20
> > > > > Suggested-by: Roberto Sassu <roberto.sassu@huawei.com>
> > > > > Fixes: e9b491e27bf6 ("ima: Add support for staging measurements w=
ith prompt")
> > > > > Fixes: fcb0318a2969 ("ima: Support staging and deleting N measure=
ments records")
> > > > > Cc: stable@vger.kernel.org # v7.2+
> > > > > Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> > > > > Signed-off-by: Weibin Liu <liuwb@xiaopeng.com>
> > > >=20
> > > > Reviewed-by: Roberto Sassu <roberto.sassu@huawei.com>
> > >=20
> > > Can your Reviewed-by tag be converted to either a Reviewed-and-tested=
-by or
> > > Acked-by tag?
> >=20
> > Sure:
> >=20
> > Acked-by: Roberto Sassu <roberto.sassu@huawei.com>
> >=20
> > Roberto
> >=20

