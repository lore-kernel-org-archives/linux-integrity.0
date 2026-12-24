Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102538;
	b=GIldMKYg6bB2Q+R1qb3jeQOn2SbG7/iLnw6ct1rnAQNuT+uAv1wlDXpfw0eCVFBFxBr0
	 Gi5ga97lHRiC5szEwkO/cMCQ7rpJm41qJhHXfAefdE5dkMm6TMBZZd8YSptSwW/OIXLcy
	 7s03pkrOBJE8cT+5nuRYNrwqXVhOZ0o2SjcASQ9v+bpytlSGHs/Ahg/sMAdvWQgcH22z/
	 NdNRNGBpfFl7a74YRspkKhoNEJ8LwtZKW9gGbRzMQ2yvqScsx/dO9nCA5Q//lKPvHlj4t
	 lDAI7oqLVjIQJAvXAvauhZuQcBnhink/qmemE1c37iC+hFm6kTuGpoQXgNiA8lRlv1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102538;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=QfKH6lKFt8K0UpsawKEYFBJWgSzQUhpLZJXTbWsUlkg=;
	b=ZwQFuoQOSZUcH1D3rfAorKDjwA1UPVpdZ79kZ+NaC5IdOqNWo9INs9tM881rHG1S36nw
	 R4H3BIVJQvMCbqYrhSLDzfza37mTV/1DqdxRWHpVdfmAeuH2nqfaeP74Ned4I42IiQ/O2
	 PnIu61NHegqi2Ex3d5YgFe/2NNgzuBESHOnp+5eC7nIE0q+20Hl7SLd55iZhJvku9pGng
	 VTrMzK9L+g+SdzxtDBufii1r+rKm+xI0iWssoYa0s6EKcxQWyMvWbW/5om1SunJ31C05U
	 b5+o0DuMWiLXDdonSIKiM8wHyinPC8HqvgVq60j37Q8dVt89A0HEFVws9NnXYfzeT4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD46606A31A
	for <linux-integrity@vger.kernel.org>; Thu, 24 Dec 2026 08:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c7f887ac6bso2376774b6e.3
        for <linux-integrity@vger.kernel.org>; Thu, 24 Dec 2026 00:55:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102537; x=1798707337;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QfKH6lKFt8K0UpsawKEYFBJWgSzQUhpLZJXTbWsUlkg=;
        b=dvRU32avQ+G/KlPP/AvOO/t6lLVdJJV2EthsolQbogqwJjUma3GJi8pAu2ADXWEuZ6
         r1PTB7RbPY1eOXZD+r3/7gfyGz8DM6pR8rxNcDo0UmgUN+ELj3/wkAZMlcVSCcjE78Wq
         HbnV/zBGbGvOk+eCpoDmNY2iy+02S3gYVCkwK//tUe6Aiacq9L5XmANxMI44gyr5enRJ
         4j46oFFn2zNirqCJKYFSdgXqRFmXeYE7qIkJKVu8SPgagTEfiQ6MOJQoDnowd7lUsi7y
         vCpwy36o8PqgGL9QgUY5jVGJxWXqPTunfCofh4AFtIKQGsIBAvoKfvrk/x5/YhjJhOZi
         gf/Q==
X-Forwarded-Encrypted: i=1; AL+hErEpH1eLamZte2D3xPTOyoSqwzQB/MZPh/S+2B17HgTFxcoDpf4k/ELIIhas6K3U/Db6NtPy0H/q/v6Uls5Mx6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ33Y7MjFsBZwKD22+VVfGOp1VZADXupG6LgiWTmsbWJ3KGa6v
	6xSSQT5XGV42waVyvboO05pZQKiGLmEWf0NstwPbbGFIskIydJpZ6iEZKWixfnOPqrvzUWyKMgO
	IPmBD7U0rRXX+qIgiz6P/9xWENDYMbEuZhRaOhgtzahR1LdEzji8fT6BcRsc=
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1907:b0:573:d802:fb0 with SMTP id
 5614622812f47-589a2a2abe3mr6938304b6e.13.1798102536727; Thu, 24 Dec 2026
 00:55:36 -0800 (PST)
Date: Thu, 24 Dec 2026 00:55:36 -0800
In-Reply-To: <6b2cc929.649a30c8.2d8e6e.055b.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2cde08.2b5b5d80.356c7.0a23.GAE@google.com>
Subject: Re: [syzbot] [nvme?] [lsm?] [integrity?] possible deadlock in
 process_measurement (7)
From: syzbot <syzbot+b1fbeeb94ad1e9725112@syzkaller.appspotmail.com>
To: chaitanya.kulkarni@wdc.com, hch@lst.de, kch@nvidia.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, 
	sagi@grimberg.me, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    c4a6ad67fcaf Merge tag 'perf-tools-for-v7.5-2026-12-21' of..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=106241ff980000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b944fa01dfa41a84
dashboard link: https://syzkaller.appspot.com/bug?extid=b1fbeeb94ad1e9725112
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=146241ff980000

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

nvmet: adding nsid 1 to subsystem testsubsys
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz-executor586/6084 is trying to acquire lock:
ffff888035af09a8 (&ima_iint_mutex_key[depth]){+.+.}-{4:4}, at: process_measurement+0x5ab/0x23c0 security/integrity/ima/ima_main.c:319

but task is already holding lock:
ffff88803233a868 (&subsys->lock){+.+.}-{4:4}, at: nvmet_ns_enable+0x4f/0x8c0 drivers/nvme/target/core.c:746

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
       security_file_post_open+0xc4/0x210 security/security.c:2810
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
       security_file_post_open+0xc4/0x210 security/security.c:2810
       do_open fs/namei.c:4975 [inline]
       path_openat+0x16af/0x2640 fs/namei.c:5138
       do_file_open+0x20e/0x430 fs/namei.c:5167
       file_open_name+0x1eb/0x490 fs/open.c:1459
       filp_open+0x2e/0x50 fs/open.c:1476
       nvmet_file_ns_enable+0x97/0x460 drivers/nvme/target/io-cmd-file.c:41
       nvmet_ns_enable+0x5f7/0x8c0 drivers/nvme/target/core.c:764
       nvmet_ns_enable_store+0x11e/0x160 drivers/nvme/target/configfs.c:792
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

locks held by syz-executor586/6084: 5, on CPU#1:
 #0: ffff888023cd4478 (sb_writers#14){.+.+}-{0:0}, at: ksys_write+0x12a/0x250 fs/read_write.c:724
 #1: ffff888038421880 (&buffer->mutex){+.+.}-{4:4}, at: configfs_write_iter+0x76/0x4e0 fs/configfs/file.c:226
 #2: ffff888025656570 (&p->frag_sem){.+.+}-{4:4}, at: flush_write_buffer fs/configfs/file.c:205 [inline]
 #2: ffff888025656570 (&p->frag_sem){.+.+}-{4:4}, at: configfs_write_iter+0x218/0x4e0 fs/configfs/file.c:229
 #3: ffffffff913b4da8 (nvmet_config_sem){+.+.}-{4:4}, at: nvmet_ns_enable_store+0xa5/0x160 drivers/nvme/target/configfs.c:790
 #4: ffff88803233a868 (&subsys->lock){+.+.}-{4:4}, at: nvmet_ns_enable+0x4f/0x8c0 drivers/nvme/target/core.c:746

stack backtrace:
CPU: 1 UID: 0 PID: 6084 Comm: syz-executor586 Not tainted syzkaller #0 PREEMPT(full) 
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
 security_file_post_open+0xc4/0x210 security/security.c:2810
 do_open fs/namei.c:4975 [inline]
 path_openat+0x16af/0x2640 fs/namei.c:5138
 do_file_open+0x20e/0x430 fs/namei.c:5167
 file_open_name+0x1eb/0x490 fs/open.c:1459
 filp_open+0x2e/0x50 fs/open.c:1476
 nvmet_file_ns_enable+0x97/0x460 drivers/nvme/target/io-cmd-file.c:41
 nvmet_ns_enable+0x5f7/0x8c0 drivers/nvme/target/core.c:764
 nvmet_ns_enable_store+0x11e/0x160 drivers/nvme/target/configfs.c:792
 flush_write_buffer fs/configfs/file.c:207 [inline]
 configfs_write_iter+0x302/0x4e0 fs/configfs/file.c:229
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:672
 ksys_write+0x12a/0x250 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fd90378d077
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffe21417e80 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 0000555572670400 RCX: 00007fd90378d077
RDX: 0000000000000002 RSI: 00007fd9037c8181 RDI: 0000000000000003
RBP: 00007fd9037caaf0 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 00007fd9037c8161
R13: 00007fd9037c8181 R14: 00007fd9037c8171 R15: 0000000000000002
 </TASK>
