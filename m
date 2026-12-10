Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888642;
	b=tWXYNa9qbB/MFMqPrdZw5ZZY4vSI5zWqzvIPn6VvipJOYFbJ4bcC0aPf8z7uihLkCdzu
	 CIRfml/J3MsOMLOAqoN0JXTwzFyRlJKJ471nzZSDcxc8LdxkoGWhNMIf4Kmet5zV2OOSW
	 HQkDiWeP6/eRcGbfB5b79t9rgVs10Li7myMiCa1EyPlJUpjp/W04DCeGIb+V+uFBGQmPX
	 5UlidwjOxUO3he5GdvC3b/zidICJgM4G4u5+6VM8qjebnWzC+803tZBFvXFcjdLXG+EqJ
	 5nDKOoXXGacHdDIwYXlALvOcv9HSuWAwRZdjMnp90zn4CWQbQNH6xy34qAohavrKj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888642;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uQdlgZ3T2wimBX2qqNsQumNPK0GSWGq9P6P419L79MU=;
	b=vGVZI9djIxnEm6hl+9ofveaWslHU3rxavQ/64byXkJnF01R7yhM5Rbl6hdxRgeKnsj8H
	 FTg8XxuLjosfZP1E33FVBaH1LpMPlmLHaFvzwPyZBsviLHwmTaaA6T1jCdOsOma5cdWcN
	 7vEVWEuRKMSDBlNsSCG4kK/uXKWx+ToJacUNRmbT4yq6Z604p1hcx2W7H6zMwRa3+0U8w
	 67ddkU0uaXz8aXppXshYVvpHGCVXjBm6Q5oZj3zuwKbKQPmyU8TgZMwhpS2KMI+FHxRZx
	 no/9tHWWj6++zmcH5/awZ3hBcz+VhaxD232oQUI+es8/eGM1fDk2wieHL79ckyUcNKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.154
Received: from frasgout12.his.huawei.com (frasgout12.his.huawei.com [14.137.139.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCB3606A323;
	Thu, 10 Dec 2026 07:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCB3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jlPnS2wpzztTKC;
	Thu, 10 Dec 2026 15:42:52 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 1DA9A40491;
	Thu, 10 Dec 2026 15:43:51 +0800 (CST)
Received: from [10.224.107.86] (unknown [10.224.107.86])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0CGf94sWBprLoAKAA--.10601S2;
	Thu, 10 Dec 2026 08:43:50 +0100 (CET)
Message-ID: <c1c13dec-5234-4df9-ab88-3317f5483485@huaweicloud.com>
Date: Thu, 10 Dec 2026 08:43:37 +0100
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] ima: fix races when deleting measurement list records
To: Mimi Zohar <zohar@linux.ibm.com>, Weibin Liu <liuwb@xiaopeng.com>,
 linux-integrity@vger.kernel.org
Cc: linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
 Roberto Sassu <roberto.sassu@huawei.com>,
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
 Eric Snowberg <eric.snowberg@oracle.com>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 Steven Chen <chenste@linux.microsoft.com>, stable@vger.kernel.org,
 Zhu Guanglei <zhugl3@xiaopeng.com>, Lin Qiaojie <linqj@xiaopeng.com>
References: <20261113145610.1826692-1-liuwb@xiaopeng.com>
 <7d0ec1b06038d1a6f3279e28447602342835c1e3.camel@huaweicloud.com>
 <09e4d8ab77804ed42709f0c59778f988e450656a.camel@linux.ibm.com>
Content-Language: en-US
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
In-Reply-To: <09e4d8ab77804ed42709f0c59778f988e450656a.camel@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:nRC2B0CGf94sWBprLoAKAA--.10601S2
X-Coremail-Antispam: 1UD129KBjvJXoWxArW8tF4UJw1rZw18Jw1DJrb_yoWrZrW5pa
	95K3Wjkr4kJ34Yyr1xKan3Zryruws3JayUXr1DGryrZr98Wr1Y9FWftr1j9Fyqkrs3tF1j
	9F4Yq39xu3yDAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAJDWsaHmsdsQADst



On 12/9/2026 9:02 PM, Mimi Zohar wrote:
> On Wed, 2026-11-18 at 10:21 +0100, Roberto Sassu wrote:
>> On Fri, 2026-11-13 at 22:56 +0800, Weibin Liu wrote:
>>> Without this patch, ima_queue_delete_partial() looks up the queue entry
>>> at which the measurement list has to be cut without holding
>>> ima_extend_list_mutex, and only takes the mutex afterwards for
>>> __list_cut_position().  The comment above the cut justifies this with
>>> "ima_fs.c enforces single-writer exclusion".
>>>
>>> That exclusion only covers cross-process opens and is only enforced at
>>> open() and release() time.  ima_measure_lock() registers measure_writer
>>> at open() time and even lets the same task open the file again by
>>> incrementing measure_writer_extra_writes, while
>>> _ima_measurements_write() never checks the caller's identity.  A
>>> privileged task can therefore open several descriptors for the
>>> measurement list and use them concurrently from its own threads.  Each
>>> open() creates a separate struct file, so the f_pos_lock taken by
>>> fdget_pos() serializes neither these writers nor their readers.
>>>
>>> Two racing writers can then resolve the same, or an overlapping, trim
>>> position, and the second one dereferences a queue entry that the first
>>> one has already detached and handed to ima_queue_delete().  Depending
>>> on the interleaving this corrupts the measurement list, reads freed
>>> memory in __list_cut_position(), or frees the same entry twice.
>>>
>>> Reproducer: generate some tens of thousands of measurement records,
>>> open() the measurement list for writing several times from one task,
>>> then write "20000\n" from that many threads using one descriptor each.
>>> KASAN reports a stack-out-of-bounds access in ima_queue_delete(),
>>> called from ima_queue_delete_partial().
>>>
>>> The extend mutex alone cannot protect readers: the binary and ASCII
>>> file operations call seq_read()/seq_lseek(), which traverse the list
>>> without taking ima_extend_list_mutex.  Readers from other processes
>>> are already excluded at open time, but an independent O_RDWR descriptor
>>> lets a reader thread of the writer process race with deletion from
>>> another thread.  Adding a concurrent reader to the writer reproducer
>>> triggers a general protection fault in ima_measurements_show(), reached
>>> from seq_read().
>>>
>>> Introduce ima_measure_rwsem at the file-operation layer.  Writers use
>>> down_write_killable() around _ima_measurements_write(); readers use
>>> down_read_killable() around seq_read() and seq_lseek().  If a fatal
>>> signal interrupts lock acquisition, return -EINTR without entering the
>>> protected operation.  Cover the binary/ASCII and current/staged file
>>> operations, since they all expose the same list traversal and deletion
>>> commands.  The resulting lock order is rwsem followed by seq_file's
>>> lock on the read side, or ima_extend_list_mutex on the write side.
>>> Freeing the private trimmed list remains outside the extend mutex but
>>> inside the rwsem write-side critical section.  The existing open-time
>>> exclusion remains unchanged, so one task cannot delete a staged list
>>> belonging to another.
>>>
>>> Keep the existing list_for_each_entry_rcu() traversal outside
>>> ima_extend_list_mutex.  The rwsem serializes staging/delete writers, so
>>> only ima_add_template_entry() can race with the traversal by appending
>>> an entry.  The selected entry stays valid until the cut.  Take the
>>> extend mutex only for the suspended check, the cut and the accounting
>>> updates.  Preserve the error precedence: a short list returns -ENOENT
>>> before the suspended check.
>>>
>>> Suggested-by: Roberto Sassu <roberto.sassu@huawei.com>
>>> Fixes: e9b491e27bf6 ("ima: Add support for staging measurements with prompt")
>>> Fixes: fcb0318a2969 ("ima: Support staging and deleting N measurements records")
>>> Cc: stable@vger.kernel.org # v7.2+
>>> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
>>> Signed-off-by: Weibin Liu <liuwb@xiaopeng.com>
>>
>> Reviewed-by: Roberto Sassu <roberto.sassu@huawei.com>
> 
> Can your Reviewed-by tag be converted to either a Reviewed-and-tested-by or
> Acked-by tag?

Sure:

Acked-by: Roberto Sassu <roberto.sassu@huawei.com>

Roberto

