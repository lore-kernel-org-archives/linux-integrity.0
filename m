Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097195;
	b=JNs0iAPbLMon5suIMP7XmbugrhaoYQxThTNdGyefxe50QFowIXM0ygAXv6sSPiWP8YlW
	 t5kUDJOcd9I/exhbAzp9gWN8ZzM6zIbHeNcRX1lsnQSYgCsRq3/0RvWI4cX8npKCSOKg4
	 iwug54UvKpVZKppNKC15XuC+tYVGuUwMmlIDgp7FZ6fZ61uDb1KAKizH94LT4K/8Mvd/I
	 uNuxMEHP6RFPZS6pCIdYm1ftEYuPmUnNOO576MIBA50pHyx+jAaGZgPbAs1d3fwgQ3gPB
	 iLKTE0tLiJwjMUdXgr/NGSHFY6EbQ4uMPyucQdc+rmRzq2ocU/082licXdNVawDdABg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097195;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=HQ3ThWQPzdUEVc/ec2o24wceT2t3VpYH4KFrbljSPIc=;
	b=LsauN4SgmvQfnNa9CL+qTm0VKBDxFoQ2NYatN+aSoT9CqeZVXJIvTmooOYrpJMrS7AV3
	 bU5J9QYYGE+9HzoxxdBUdmPJ2FSNMyUQ9qMBfTiBZ2w5UJKRWXk41uv3ETEY837oEF3/9
	 NcECrkgGnhq6xRnNQNz8izzVV6G1D0i3JrvR4SJvzd7ErW19Wro79eRAyJGd1cScoEBve
	 hNNAcSLcGzo1DpobK82E5Zf6MG7jWy/my7bL6ASoHTqfIStYe08YoKseiswCuRDFpiJQ2
	 cCTri2vfRHNf0z5MHhZLdNpH/HAjMwkHnPbDbtALq/iO2QmwWFj8ywyWBaoZU7sVgaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D893606A31F
	for <linux-integrity@vger.kernel.org>; Thu, 24 Dec 2026 07:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D893606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-58b2e1bbb7aso615682b6e.1
        for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 23:26:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097194; x=1798701994;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQ3ThWQPzdUEVc/ec2o24wceT2t3VpYH4KFrbljSPIc=;
        b=bdn0Gafg96qKYnLrfUNuIxlCmZC7C8tB22cwHFpD9ttv3BfHWEIhcB5VevSbH8hxzK
         AUdZ4K8HydoxekGAKkwjGW6guo23SoixbqND86FAs0KDYX6RiTdG6lRZVLE2gO6hlnUe
         ubiiI9tkYvuBpowto9oheGHMC3ivhOkZk7RdfM5eBCO3u4pEzwD8CInJOYGGZkaNhs8m
         NYqxdz+iK4jCxTO4jvyjM2jgjSS91PrAcEZISeP3y2oR20avOm7xX6U0iUEMnkvXBTbG
         xrFckBaj0o/GmwC0Uola4T9ypRUs4kkWrJn/S1v0gW6DCxvl0tOLd+CD8eAoNbLQDu3z
         llyg==
X-Forwarded-Encrypted: i=1; AL+hErE6mKZVpmKJZfv1jyHdxi3UPQYHiz4gXkMp1UVk9PUUui+u1MyVm6FcSxBYKT1DCtHu5Ca4FhsVrSiUCn/AbYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJh6RkKhTE2CEtPvMZgz+zl5YcKXGRC0UQqwhSfHITvIWmbdfn
	mLhu159c5BvG+rXMJ/OeH9PcYKmNftH3iRgMsNnfc7er6JYEVCZpIt/tqXOnGH0O+mrfqjNTXZI
	yWkra5mJzSW4xuDAof7EWiTswJnsRHqMO4YToYmONUz8UUR3g83KWI+ms+BI=
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1905:b0:57f:446f:836d with SMTP id
 5614622812f47-589a2d3c51bmr6914867b6e.27.1798097193997; Wed, 23 Dec 2026
 23:26:33 -0800 (PST)
Date: Wed, 23 Dec 2026 23:26:33 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2cc929.649a30c8.2d8e6e.055b.GAE@google.com>
Subject: [syzbot] [nvme?] [integrity?] [lsm?] possible deadlock in
 process_measurement (7)
From: syzbot <syzbot+b1fbeeb94ad1e9725112@syzkaller.appspotmail.com>
To: chaitanya.kulkarni@wdc.com, hch@lst.de, kch@nvidia.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, 
	sagi@grimberg.me, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    f0457033b41d Merge tag 'wq-for-7.5' of git://git.kernel.or..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=107eaa87580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=dd37a710e817b5b9
dashboard link: https://syzkaller.appspot.com/bug?extid=b1fbeeb94ad1e9725112
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-f0457033.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/db15058cc78f/vmlinux-f0457033.xz
kernel image: https://storage.googleapis.com/syzbot-assets/ebc50b753a0d/bzImage-f0457033.xz

The issue was bisected by AI to:

commit d5eff33ee6f80864d889d64fd3f6ea7b78dd1b24
Author: Chaitanya Kulkarni <chaitanya.kulkarni@wdc.com>
Date:   Wed May 23 04:34:39 2018 +0000

    nvmet: add simple file backed ns support

reasoning:      https://syzkaller.appspot.com/ai_job?id=96e9dc7a-00f8-4679-a4bc-af90e19979d7

AI-generated root cause summary:
A circular locking dependency exists among &ima_iint_mutex_key[depth]
(iint->mutex), &p->frag_sem (configfs_fragment->frag_sem), and &subsys->lock
(nvmet_subsys->lock) when a custom IMA policy measures configfs files.
nvmet_ns_enable() holds subsys->lock (and is invoked from
nvmet_ns_enable_store() holding down_read(&frag->frag_sem) and
down_write(&nvmet_config_sem)) across nvmet_file_ns_enable() ->
filp_open(ns->device_path, ...), which triggers ima_file_check() ->
process_measurement() and locks iint->mutex before file_check_backing()
validates the file type. Meanwhile, when a non-readable configfs file is opened,
process_measurement() holds iint->mutex while ima_calc_file_hash() calls
dentry_open(..., O_RDONLY) -> __configfs_open_file() ->
down_read(&frag->frag_sem), and nvmet_ns_device_path_store() acquires
subsys->lock under down_read(&frag->frag_sem). With a waiting
down_write(&frag->frag_sem) from configfs_rmdir() or
configfs_unregister_group(), the same frag_sem and iint->mutex instances can
form a real 3-way deadlock.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=b1fbeeb94ad1e9725112

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+b1fbeeb94ad1e9725112@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: d5eff33ee6f8 ("nvmet: add simple file backed ns support")

bridge0: port 2(bridge_slave_1) entered disabled state
bridge0: port 1(bridge_slave_0) entered disabled state
nvmet: adding nsid 1 to subsystem testsubsys
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L     
------------------------------------------------------
syz.5.324/7437 is trying to acquire lock:
ffff888026af6270 (&ima_iint_mutex_key[depth]){+.+.}-{4:4}, at: process_measurement+0x5ab/0x23c0 security/integrity/ima/ima_main.c:319

but task is already holding lock:
ffff88804cc49868 (&subsys->lock){+.+.}-{4:4}, at: nvmet_ns_enable+0x4f/0x660 drivers/nvme/target/core.c:592

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #2 (&subsys->lock){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       nvmet_ns_device_path_store+0x53/0x1b0 drivers/nvme/target/configfs.c:547
       flush_write_buffer fs/configfs/file.c:207 [inline]
       configfs_write_iter+0x302/0x4e0 fs/configfs/file.c:229
       new_sync_write fs/read_write.c:580 [inline]
       vfs_write+0x6af/0x1040 fs/read_write.c:672
       ksys_write+0x12a/0x250 fs/read_write.c:724
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (&p->frag_sem){.+.+}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       down_read+0x94/0x4c0 kernel/locking/rwsem.c:1584
       __configfs_open_file+0xe8/0x9c0 fs/configfs/file.c:304
       do_dentry_open+0x674/0x1470 fs/open.c:1010
       vfs_open+0x8a/0x400 fs/open.c:1117
       dentry_open+0x71/0xd0 fs/open.c:1159
       ima_calc_file_hash+0xe1/0x380 security/integrity/ima/ima_crypto.c:269
       ima_collect_measurement+0xa8b/0xcd0 security/integrity/ima/ima_api.c:309
       process_measurement+0xea8/0x23c0 security/integrity/ima/ima_main.c:427
       ima_file_check+0xbf/0x110 security/integrity/ima/ima_main.c:688
       security_file_post_open+0xc4/0x210 security/security.c:2785
       do_open fs/namei.c:4975 [inline]
       path_openat+0x16af/0x2640 fs/namei.c:5138
       do_file_open+0x20e/0x430 fs/namei.c:5167
       do_sys_openat2+0x163/0x1d0 fs/open.c:1501
       do_sys_open fs/open.c:1507 [inline]
       __do_sys_openat fs/open.c:1523 [inline]
       __se_sys_openat fs/open.c:1518 [inline]
       __x64_sys_openat+0x12d/0x210 fs/open.c:1518
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (&ima_iint_mutex_key[depth]){+.+.}-{4:4}:
       check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x1528/0x1f40 kernel/locking/lockdep.c:5288
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       process_measurement+0x5ab/0x23c0 security/integrity/ima/ima_main.c:319
       ima_file_check+0xbf/0x110 security/integrity/ima/ima_main.c:688
       security_file_post_open+0xc4/0x210 security/security.c:2785
       do_open fs/namei.c:4975 [inline]
       path_openat+0x16af/0x2640 fs/namei.c:5138
       do_file_open+0x20e/0x430 fs/namei.c:5167
       file_open_name+0x1eb/0x490 fs/open.c:1459
       filp_open+0x2e/0x50 fs/open.c:1476
       nvmet_file_ns_enable+0x97/0x460 drivers/nvme/target/io-cmd-file.c:41
       nvmet_ns_enable+0x44e/0x660 drivers/nvme/target/core.c:610
       nvmet_ns_enable_store+0x11e/0x160 drivers/nvme/target/configfs.c:748
       flush_write_buffer fs/configfs/file.c:207 [inline]
       configfs_write_iter+0x302/0x4e0 fs/configfs/file.c:229
       new_sync_write fs/read_write.c:580 [inline]
       vfs_write+0x6af/0x1040 fs/read_write.c:672
       ksys_write+0x12a/0x250 fs/read_write.c:724
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  &ima_iint_mutex_key[depth] --> &p->frag_sem --> &subsys->lock

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(&subsys->lock);
                               lock(&p->frag_sem);
                               lock(&subsys->lock);
  lock(&ima_iint_mutex_key[depth]);

 *** DEADLOCK ***

locks held by syz.5.324/7437: 6, on CPU#3:
 #0: ffff88803a1360f0 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x2aa/0x380 fs/file.c:1435
 #1: ffff888025e7a478 (sb_writers#24){.+.+}-{0:0}, at: ksys_write+0x12a/0x250 fs/read_write.c:724
 #2: ffff88803cdb2280 (&buffer->mutex#2){+.+.}-{4:4}, at: configfs_write_iter+0x76/0x4e0 fs/configfs/file.c:226
 #3: ffff88803ee55e70 (&p->frag_sem){.+.+}-{4:4}, at: flush_write_buffer fs/configfs/file.c:205 [inline]
 #3: ffff88803ee55e70 (&p->frag_sem){.+.+}-{4:4}, at: configfs_write_iter+0x218/0x4e0 fs/configfs/file.c:229
 #4: ffffffff91192188 (nvmet_config_sem){+.+.}-{4:4}, at: nvmet_ns_enable_store+0xa5/0x160 drivers/nvme/target/configfs.c:746
 #5: ffff88804cc49868 (&subsys->lock){+.+.}-{4:4}, at: nvmet_ns_enable+0x4f/0x660 drivers/nvme/target/core.c:592

stack backtrace:
CPU: 3 UID: 0 PID: 7437 Comm: syz.5.324 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_circular_bug.cold+0x178/0x1be kernel/locking/lockdep.c:2087
 check_noncircular+0x146/0x160 kernel/locking/lockdep.c:2219
 check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x1528/0x1f40 kernel/locking/lockdep.c:5288
 lock_acquire kernel/locking/lockdep.c:5942 [inline]
 lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
 __mutex_lock_common kernel/locking/mutex.c:646 [inline]
 __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
 process_measurement+0x5ab/0x23c0 security/integrity/ima/ima_main.c:319
 ima_file_check+0xbf/0x110 security/integrity/ima/ima_main.c:688
 security_file_post_open+0xc4/0x210 security/security.c:2785
 do_open fs/namei.c:4975 [inline]
 path_openat+0x16af/0x2640 fs/namei.c:5138
 do_file_open+0x20e/0x430 fs/namei.c:5167
 file_open_name+0x1eb/0x490 fs/open.c:1459
 filp_open+0x2e/0x50 fs/open.c:1476
 nvmet_file_ns_enable+0x97/0x460 drivers/nvme/target/io-cmd-file.c:41
 nvmet_ns_enable+0x44e/0x660 drivers/nvme/target/core.c:610
 nvmet_ns_enable_store+0x11e/0x160 drivers/nvme/target/configfs.c:748
 flush_write_buffer fs/configfs/file.c:207 [inline]
 configfs_write_iter+0x302/0x4e0 fs/configfs/file.c:229
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:672
 ksys_write+0x12a/0x250 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7feb46fa9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007feb47ebe028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007feb47235fa0 RCX: 00007feb46fa9c99
RDX: 0000000000000001 RSI: 00002000000003c0 RDI: 0000000000000007
RBP: 00007feb4703d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007feb47236038 R14: 00007feb47235fa0 R15: 00007fff4ca57538
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
