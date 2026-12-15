Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353195;
	b=IpOmAcI3oGO+eBUIAoQCTeMKRpQ4lzRq9Bf8FrbwMs9lG5sxXFHeY2TzvAUD1hnqxsjr
	 yQC1JEpxNhW7n/HE4ckBhMRH7K2OK/3W5/6w0ANMutLvGBihAIB4GmCYUuj012nAWBPwO
	 BWGj5OWlS5+0YnoUs5RwsbEOtu7AU9IOTNsR4ReETqMUK3LXm9vdYt49wKpbzzkpIbu/1
	 4+5E7RmqxwKhAMzFZUpxuY2fozXe6hjf+7bx4g8gk8YGEIA+G0OFD8e4shNrvl1trwgZk
	 2W8Ta7FuxlyPYfSp7bIw3flY/dBCg4vVQtR05/vVPNqlKfSHqsT4N1kiFFzwjSTYrhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XJlgNo/8KEB8F0Wxh0TR5EFBVNfSilA4W3kd5EZwJsg=;
	b=HVPmT1fTYl8yGYd9v0vPaMgoRlSuRgIgGLo0HrP8PoyXbXNGArVBWhQTwEig2v0icuZa
	 vCtaIOGb65NvCBcEdQuU5e57PK84aq/cDIakBGna5j2z0XfqrxFaexdTFpnYHj1YC42aD
	 yYcbXXOPdQgogkeVfb401CghDckz8OlIxgvwZPf7yWRv0Bgeewcd48FBjhijM5B5dpiIt
	 bUsXgYwbi3PZ2p+KSlR0TUtfeXakIJLikcfI6npIdGtVw6V3xa9S5LAQ5JuYufcIYn8ic
	 QJj98vWx8d93ABk08jzwuBsDNbJNepy5fU+Q39IyoUectaBC9XnAiz0+4HNsR0l5M4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hC0VyLr3;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1545606A31D;
	Tue, 15 Dec 2026 16:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1545606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hC0VyLr3
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0DpP747288;
	Tue, 15 Dec 2026 16:46:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=XJlgNo
	/8KEB8F0Wxh0TR5EFBVNfSilA4W3kd5EZwJsg=; b=hC0VyLr3I1TY1ig74PNSHW
	C1Veo1TXwv1S8Qmaj1XgLYD863xoQfgJci4/GYpN+HA3NbBMvZIxPdX+dV7Hai11
	YyhwycC81G0vAUoRrfFPxEJBPWXrSUQ7bZt/Piq92YZDN/YO7mi2JE0g3/mbNfWv
	8sx0kxYVYxM57mFLCt8tNmni6asF2zajjeHIwb3/ygLTENIxPrW+dWJGHuGXANiv
	7DytJ710oWlzMdwpNohXi9iwgcvWkR1XLg0uMdmnQd/w2sywnasij60qxfcLILN3
	2S2LVRYIgYXc4HTIsHLIGgXAjB+BK5JTErEmZqXjnmmQ9NGCP/JCgDv+ZiiosTIg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpn3em-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 16:46:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4PPi1379098;
	Tue, 15 Dec 2026 16:46:02 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgj3ud-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 16:46:02 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFGk1GJ11666114
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 16:46:01 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 335E658045;
	Tue, 15 Dec 2026 16:46:01 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AC75458050;
	Tue, 15 Dec 2026 16:45:59 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.180.181])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 16:45:59 +0000 (GMT)
Message-ID: <124f6dc00d17882aaeecbd85cf068e159d371286.camel@linux.ibm.com>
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
In-Reply-To: <c1c13dec-5234-4df9-ab88-3317f5483485@huaweicloud.com>
References: <20261113145610.1826692-1-liuwb@xiaopeng.com>
	 <7d0ec1b06038d1a6f3279e28447602342835c1e3.camel@huaweicloud.com>
	 <09e4d8ab77804ed42709f0c59778f988e450656a.camel@linux.ibm.com>
	 <c1c13dec-5234-4df9-ab88-3317f5483485@huaweicloud.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 11:45:59 -0500
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 1xFT_MNQjJRFh3FGABojt5ImEdOEsRuy
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b216ecb cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=i0EeH86SAAAA:8
 a=VwQbUJbxAAAA:8 a=EgahoUkMAAAA:8 a=-0j4kb2h9bcxCFmbAkIA:9 a=QEXdDO2ut3YA:10
 a=D2SkTF70-_n5gOfERQdM:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX01lSf7lCwUEF
 hPDl1iEvPsJougLERncFBFaduHsLqcerlWAQEIyWUkUqULuv5AcNrtY5pDzprvmX52dWQ/6wQJK
 423R4Abj2qhic5pYKQUiA/JUXKwDrL0=
X-Proofpoint-ORIG-GUID: YGJXqYalpoJE0-n8xWujQV2eDrO-lLhM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfXwbXzbjxlIuvL
 afKG7/LdSWxNwqBmk/29bx4BQRFjTAZSiHZ9Z8lI4S3cSdZZP7V3PKHEHouBFGK63st3QZIJ+Zf
 T3JbxZgKQKyT3kxKofY0RUb+ZEOq73/vZAxK23sCyvgfwoDoUEXKrmqldEmBaD3p0zFyBEdZjGb
 pTw/LoiFZ5ht5nSVrvtIcOQscQ19bxbLqC/NG4rSi/B2mLXeyHDCROpV48J7F3UtKxDp1DAqI0i
 tomf2j6Tyuj0444i0uErdTuSh8O+FF17ZjTG67E1Lp8U3yBOVqTyNmXKmgjJP/9kHWOzT3cuCIb
 MSe31OL8ZD5ix9RfpFwctkH9GRDG2bpdBRZOr+SrdeoM0dZnq4jgfh1cjkGM0kJJ48X8dXNjs5+
 JxFNxMSXjS6LG4hLLWBV9zrWn3Pxx+rKXEwf3YPu/t7au+oOd8YIJlUyvnV0T9F0SNQ5Rxy1n6r
 SsMRK4vvMQfq8A8httw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150065

Hi Weibin, Roberto,

The patch description is really long and could be cleaned up a bit.  It
definitely shouldn't start "Without this patch".  I could just remove that
phrase, or we could replace it with Claude's cleanup below.  I'm fine eithe=
r
way.  What do you think?  No need to repost the patch.

ima_queue_delete_partial() looks up the queue entry at which the
measurement list is cut without holding ima_extend_list_mutex, relying
on ima_fs.c's "single-writer exclusion".  That exclusion is only
enforced at open()/release() time, and the same task may open the file
several times.  Each open() creates its own struct file, so f_pos_lock
serializes neither those writers nor their readers.

Two racing writers can resolve the same or overlapping trim position;
the second then dereferences an entry the first has already detached.
Depending on timing this corrupts the list, reads freed memory in
__list_cut_position(), or double-frees the entry.  A concurrent reader
thread can also race with deletion, since seq_read()/seq_lseek() walk
the list without ima_extend_list_mutex.

Reproducer: generate tens of thousands of records, open the
measurement list for writing several times from one task, and write
"20000\n" from as many threads.  KASAN reports a stack-out-of-bounds
access in ima_queue_delete(); adding a reader thread triggers a GPF in
ima_measurements_show().

Add ima_measure_rwsem at the file-operation layer: writers take it with
down_write_killable() around _ima_measurements_write(), readers with
down_read_killable() around seq_read() and seq_lseek().  A fatal signal
while waiting returns -EINTR.  This covers the binary/ASCII and
current/staged file operations.  The existing open-time exclusion is
unchanged.

thanks,

Mimi

On Thu, 2026-12-10 at 08:43 +0100, Roberto Sassu wrote:
>=20
> On 12/9/2026 9:02 PM, Mimi Zohar wrote:
> > On Wed, 2026-11-18 at 10:21 +0100, Roberto Sassu wrote:
> > > On Fri, 2026-11-13 at 22:56 +0800, Weibin Liu wrote:
> > > > Without this patch, ima_queue_delete_partial() looks up the queue e=
ntry
> > > > at which the measurement list has to be cut without holding
> > > > ima_extend_list_mutex, and only takes the mutex afterwards for
> > > > __list_cut_position().  The comment above the cut justifies this wi=
th
> > > > "ima_fs.c enforces single-writer exclusion".
> > > >=20
> > > > That exclusion only covers cross-process opens and is only enforced=
 at
> > > > open() and release() time.  ima_measure_lock() registers measure_wr=
iter
> > > > at open() time and even lets the same task open the file again by
> > > > incrementing measure_writer_extra_writes, while
> > > > _ima_measurements_write() never checks the caller's identity.  A
> > > > privileged task can therefore open several descriptors for the
> > > > measurement list and use them concurrently from its own threads.  E=
ach
> > > > open() creates a separate struct file, so the f_pos_lock taken by
> > > > fdget_pos() serializes neither these writers nor their readers.
> > > >=20
> > > > Two racing writers can then resolve the same, or an overlapping, tr=
im
> > > > position, and the second one dereferences a queue entry that the fi=
rst
> > > > one has already detached and handed to ima_queue_delete().  Dependi=
ng
> > > > on the interleaving this corrupts the measurement list, reads freed
> > > > memory in __list_cut_position(), or frees the same entry twice.
> > > >=20
> > > > Reproducer: generate some tens of thousands of measurement records,
> > > > open() the measurement list for writing several times from one task=
,
> > > > then write "20000\n" from that many threads using one descriptor ea=
ch.
> > > > KASAN reports a stack-out-of-bounds access in ima_queue_delete(),
> > > > called from ima_queue_delete_partial().
> > > >=20
> > > > The extend mutex alone cannot protect readers: the binary and ASCII
> > > > file operations call seq_read()/seq_lseek(), which traverse the lis=
t
> > > > without taking ima_extend_list_mutex.  Readers from other processes
> > > > are already excluded at open time, but an independent O_RDWR descri=
ptor
> > > > lets a reader thread of the writer process race with deletion from
> > > > another thread.  Adding a concurrent reader to the writer reproduce=
r
> > > > triggers a general protection fault in ima_measurements_show(), rea=
ched
> > > > from seq_read().
> > > >=20
> > > > Introduce ima_measure_rwsem at the file-operation layer.  Writers u=
se
> > > > down_write_killable() around _ima_measurements_write(); readers use
> > > > down_read_killable() around seq_read() and seq_lseek().  If a fatal
> > > > signal interrupts lock acquisition, return -EINTR without entering =
the
> > > > protected operation.  Cover the binary/ASCII and current/staged fil=
e
> > > > operations, since they all expose the same list traversal and delet=
ion
> > > > commands.  The resulting lock order is rwsem followed by seq_file's
> > > > lock on the read side, or ima_extend_list_mutex on the write side.
> > > > Freeing the private trimmed list remains outside the extend mutex b=
ut
> > > > inside the rwsem write-side critical section.  The existing open-ti=
me
> > > > exclusion remains unchanged, so one task cannot delete a staged lis=
t
> > > > belonging to another.
> > > >=20
> > > > Keep the existing list_for_each_entry_rcu() traversal outside
> > > > ima_extend_list_mutex.  The rwsem serializes staging/delete writers=
, so
> > > > only ima_add_template_entry() can race with the traversal by append=
ing
> > > > an entry.  The selected entry stays valid until the cut.  Take the
> > > > extend mutex only for the suspended check, the cut and the accounti=
ng
> > > > updates.  Preserve the error precedence: a short list returns -ENOE=
NT
> > > > before the suspended check.
> > > >=20
> > > > Suggested-by: Roberto Sassu <roberto.sassu@huawei.com>
> > > > Fixes: e9b491e27bf6 ("ima: Add support for staging measurements wit=
h prompt")
> > > > Fixes: fcb0318a2969 ("ima: Support staging and deleting N measureme=
nts records")
> > > > Cc: stable@vger.kernel.org # v7.2+
> > > > Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> > > > Signed-off-by: Weibin Liu <liuwb@xiaopeng.com>
> > >=20
> > > Reviewed-by: Roberto Sassu <roberto.sassu@huawei.com>
> >=20
> > Can your Reviewed-by tag be converted to either a Reviewed-and-tested-b=
y or
> > Acked-by tag?
>=20
> Sure:
>=20
> Acked-by: Roberto Sassu <roberto.sassu@huawei.com>
>=20
> Roberto
>=20
