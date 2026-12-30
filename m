Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601454;
	b=lx5KMIgnwqdMGjmbP+vFNcvRbG3pAfkMv8CVrzkeuEhOq5qeZP3jh12iWrG5UjqxEFyR
	 UOtd3TTEkoC6BB7OI2QbGg2wgLXGD4/pfROgjNXOrVPdqBjF4EIfTNmR8zy6JzVBrM/JQ
	 Y+SomQsZA5gGIK5UKBhRlhnJ3tkYH3bDI2wXPxE1H4/RbWxZzg4LOR7lQqh15eKH9x6Gk
	 SE3KR+JmeqyZloWyo5o9RlIqSnh+vIlvpdGqOewtTZ0TnJiNRMvosD933UPirFY+5iSPC
	 rgft4alsVwHwz+2IDnjzz+1aJ8CyqQrWQtkHTS573BHvMVuIdshk5D0QXu+VTVJ107g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601454;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=3PN9NY/knyR2UIdwGX2UW/wlTdDeZmShUOXX2hgi1Q0=;
	b=aRDye7mNUNcof9IMr/9sT49vzDEUJ1EIciTitIpc75izaD/l33Yj0YkHX3ueaMXxw2EU
	 GeYoxAChfaaAw72KFgzMogOqTS/shGE5ZHNkBgFylcFZZ3FHiDIL0ZJ/I3qjCxMiLTsD0
	 5QtW3p3ODd7OtrxhC/C3sOXZnaxLRngxqRKtu6lXyVrZeM1GkrkIIRk+S/XaBiUhWBZsD
	 tGkRFL/5FmUJlRKKoL9exvjq3ZKSPU0Pr/gPrdvvm106d0kXCSTDKF8aUsd/baOOdU06C
	 /1KcIJYX+P4FIcS7n1ugEg/DE1lMG/tQlPoPG5vUi9aElb/x58x4vJVLRD7GLLoBCGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.65
Received: from mail-oa2-f1.google.com (mail-oa2-f1.google.com [74.125.231.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A89606A31F
	for <linux-integrity@vger.kernel.org>; Wed, 30 Dec 2026 03:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f1.google.com with SMTP id 586e51a60fabf-523a019c58fso299630fac.0
        for <linux-integrity@vger.kernel.org>; Tue, 29 Dec 2026 19:30:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601453; x=1799206253;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PN9NY/knyR2UIdwGX2UW/wlTdDeZmShUOXX2hgi1Q0=;
        b=EfDFkij70ubTqDwRjr71IIPpAKsMUUWEYeDyHnJFCgLZrauCS0vLkvV9BCfYzFCVCZ
         pfkJtGaHwe3JGZga3iGFmzG7oBQIdD1xYh7Kp+ebcbhrJTZmwItAzU4Sq/dGGFsquxp4
         6Im/nwDjqoIP8Ni8ePavYj/kynyGpGM5chtj9IZJFIS+QTaQwxp2sTwIyuV/6fBpWlUk
         OV3dnujan40ferD8n1UWbqQFdOWDaHZbhJ8ssjcb/Fdbpx+DOffjQK4AAO3A8DEI+Jg7
         qO85b8Ygs91U6Tzt6e3sBx2zAOX13GV+1AhiRkKF+XsgRZ3nvop8yX3rLcQHuBGUgIYN
         TTzw==
X-Forwarded-Encrypted: i=1; AL+hErF+m+Mnmo2UIjk1VXZ+ALDVUSooVIRyGLzyChQwp+Sy5AHcwzBrf0GZVI5NSxBehuIEpv6/gORXsZxiOj/x+lE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfR3KlQJvzyelyS6Yfavba6C4KA2AW/jRkSLFtwUA8+2iT+dJs
	JH5bqzK1IbCgb0BIhDuWEy0WmVU770GdSUZ5uWbI+FcZ9nfAEGgqu+gv6JKljTKLGvzl48MuEG/
	NaSW5USsOZ+FC4XIk8bOelaBI1zrGXyx5nIiJUmVFv4ADoNBAtk72p+ijUMQ=
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1b09:b0:573:5cd9:3111 with SMTP id
 5614622812f47-5899b58e0f6mr22443951b6e.9.1798601453518; Tue, 29 Dec 2026
 19:30:53 -0800 (PST)
Date: Tue, 29 Dec 2026 19:30:53 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b347aed.00b9346b.be1cf.0772.GAE@google.com>
Subject: [syzbot] [integrity?] [lsm?] possible deadlock in ima_file_truncate (2)
From: syzbot <syzbot+a141bfd742fbbae6f128@syzkaller.appspotmail.com>
To: dhowells@redhat.com, fred@cloudflare.com, linux-integrity@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	netfs@lists.linux.dev, syzkaller-bugs@googlegroups.com, zohar@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel..=
.
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=3D153f4b83580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3De5f22949337dd19=
4
dashboard link: https://syzkaller.appspot.com/bug?extid=3Da141bfd742fbbae6f=
128
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98f=
ce4d0b21b/non_bootable_disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/b99e7f0d5a69/vmlinux-=
a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/5df91d20581f/bzI=
mage-a79543c1.xz

The issue was bisected by AI to:

commit b80bed5c871a80151351342c065579405ce77145
Author: Mimi Zohar <zohar@linux.ibm.com>
Date:   Tue Jul 28 00:39:41 2026 +0000

    ima: Instantiate file_truncate and path_truncate hooks

reasoning:      https://syzkaller.appspot.com/ai_job?id=3Db70d57e4-ae5f-4b2=
e-9722-4314a4836216

AI-generated root cause summary:
Lockdep reports a circular locking dependency between ima_iint_mutex_key[0]=
,
9p's i_mutex_key, and the cachefiles backing filesystem's sb_writers. In
security/integrity/ima/ima_iint.c, ima_iint_lockdep_annotate() assigns
iint->mutex a lockdep class from the static array
ima_iint_mutex_key[IMA_MAX_NESTING] indexed solely by
inode->i_sb->s_stack_depth, so every non-stacked filesystem (depth 0)=E2=80=
=94including
both a 9p mount and the cachefiles backing filesystem=E2=80=94shares the si=
ngle class
ima_iint_mutex_key[0]. Combining (0) sb_writers -> iint->mutex during
do_open(O_TRUNC) / ima_file_truncate() on the backing filesystem type, (1)
iint->mutex -> 9p i_rwsem during process_measurement() / netfs_start_io_rea=
d(),
and (2) 9p i_rwsem -> backing sb_writers during do_truncate() /
v9fs_vfs_setattr_dotl() / __cachefiles_write() / kiocb_start_write() create=
s an
apparent 3-way cycle in lockdep. Because 9p does not implement .tmpfile or
IOP_XATTR, cachefiles_add_cache() forbids using 9p as its own backing
filesystem, so the actual lock instances belong to distinct filesystems and
remain strictly acyclic.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3Da141bfd74=
2fbbae6f128

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+a141bfd742fbbae6f128@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: b80bed5c871a ("ima: Instantiate file_truncate and path_truncate hook=
s")

loop0: detected capacity change from 0 to 32768
XFS (loop0): Mounting V5 Filesystem 9f91832a-3b79-45c3-9d6d-ed0bc7357fe4
XFS (loop0): Ending clean mount
XFS (loop0): Quotacheck needed: Please wait.
XFS (loop0): Quotacheck: Done.

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz.0.0/5354 is trying to acquire lock:
ffff888054299cc0 (&ima_iint_mutex_key[depth]){+.+.}-{4:4}, at: ima_reset_ac=
tion_flags security/integrity/ima/ima_main.c:711 [inline]
ffff888054299cc0 (&ima_iint_mutex_key[depth]){+.+.}-{4:4}, at: ima_file_tru=
ncate+0xb6/0x170 security/integrity/ima/ima_main.c:726

but task is already holding lock:
ffff88801432a478 (sb_writers#12){.+.+}-{0:0}, at: mnt_want_write+0x41/0x90 =
fs/namespace.c:534

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #2 (sb_writers#12){.+.+}-{0:0}:
       percpu_down_read_internal include/linux/percpu-rwsem.h:53 [inline]
       percpu_down_read_freezable include/linux/percpu-rwsem.h:83 [inline]
       __sb_start_write include/linux/fs/super.h:20 [inline]
       sb_start_write+0x48/0x1c0 include/linux/fs/super.h:126
       kiocb_start_write include/linux/fs.h:2839 [inline]
       kiocb_write_iter include/linux/fs.h:2925 [inline]
       vfs_iocb_iter_write+0x1f3/0x940 fs/read_write.c:987
       __cachefiles_write+0x6c9/0xbd0 fs/cachefiles/io.c:355
       netfs_issue_write fs/netfs/write_issue.c:303 [inline]
       netfs_advance_write+0x32e/0x4b0 fs/netfs/write_issue.c:344
       netfs_write_folio fs/netfs/write_issue.c:523 [inline]
       netfs_writepages+0x15ea/0x28b0 fs/netfs/write_issue.c:620
       do_writepages+0x39a/0x640 mm/page-writeback.c:2569
       filemap_writeback mm/filemap.c:391 [inline]
       filemap_fdatawrite_range mm/filemap.c:416 [inline]
       filemap_fdatawrite+0x1e9/0x2f0 mm/filemap.c:422
       v9fs_vfs_setattr_dotl+0x4dc/0xab0 fs/9p/vfs_inode_dotl.c:585
       notify_change+0xd76/0x10a0 fs/attr.c:560
       do_truncate+0x1c2/0x250 fs/open.c:68
       handle_truncate fs/namei.c:4410 [inline]
       do_open fs/namei.c:4977 [inline]
       path_openat+0x18f3/0x20e0 fs/namei.c:5138
       do_file_open+0x23e/0x4a0 fs/namei.c:5167
       do_sys_openat2+0x115/0x200 fs/open.c:1501
       do_sys_open fs/open.c:1507 [inline]
       __do_sys_openat fs/open.c:1523 [inline]
       __se_sys_openat fs/open.c:1518 [inline]
       __x64_sys_openat+0x138/0x170 fs/open.c:1518
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (&sb->s_type->i_mutex_key#24){++++}-{4:4}:
       down_read_interruptible+0x4b/0x3b0 kernel/locking/rwsem.c:1594
       netfs_start_io_read+0x25/0x180 fs/netfs/locking.c:67
       netfs_buffered_read_iter+0xd6/0x160 fs/netfs/buffered_read.c:947
       __kernel_read+0x4ca/0x960 fs/read_write.c:517
       integrity_kernel_read+0x89/0xd0 security/integrity/iint.c:28
       ima_calc_file_hash_tfm security/integrity/ima/ima_crypto.c:222 [inli=
ne]
       ima_calc_file_hash+0x451/0x890 security/integrity/ima/ima_crypto.c:2=
80
       ima_collect_measurement+0x6cb/0xb80 security/integrity/ima/ima_api.c=
:313
       process_measurement+0x1394/0x1cb0 security/integrity/ima/ima_main.c:=
427
       ima_file_check+0xdc/0x130 security/integrity/ima/ima_main.c:688
       security_file_post_open+0xb3/0x260 security/security.c:2810
       do_open fs/namei.c:4975 [inline]
       path_openat+0x179e/0x20e0 fs/namei.c:5138
       do_file_open+0x23e/0x4a0 fs/namei.c:5167
       do_sys_openat2+0x115/0x200 fs/open.c:1501
       do_sys_open fs/open.c:1507 [inline]
       __do_sys_openat fs/open.c:1523 [inline]
       __se_sys_openat fs/open.c:1518 [inline]
       __x64_sys_openat+0x138/0x170 fs/open.c:1518
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (&ima_iint_mutex_key[depth]){+.+.}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5284
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       ima_reset_action_flags security/integrity/ima/ima_main.c:711 [inline=
]
       ima_file_truncate+0xb6/0x170 security/integrity/ima/ima_main.c:726
       security_file_truncate+0x118/0x240 security/security.c:2826
       handle_truncate fs/namei.c:4408 [inline]
       do_open fs/namei.c:4977 [inline]
       path_openat+0x18a1/0x20e0 fs/namei.c:5138
       do_file_open+0x23e/0x4a0 fs/namei.c:5167
       do_sys_openat2+0x115/0x200 fs/open.c:1501
       do_sys_open fs/open.c:1507 [inline]
       __do_sys_creat fs/open.c:1585 [inline]
       __se_sys_creat fs/open.c:1579 [inline]
       __x64_sys_creat+0x8f/0xc0 fs/open.c:1579
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  &ima_iint_mutex_key[depth] --> &sb->s_type->i_mutex_key#24 --> sb_writers=
#12

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(sb_writers#12);
                               lock(&sb->s_type->i_mutex_key#24);
                               lock(sb_writers#12);
  lock(&ima_iint_mutex_key[depth]);

 *** DEADLOCK ***

locks held by syz.0.0/5354: 1, on CPU#0:
 #0: ffff88801432a478 (sb_writers#12){.+.+}-{0:0}, at: mnt_want_write+0x41/=
0x90 fs/namespace.c:534

stack backtrace:
CPU: 0 UID: 0 PID: 5354 Comm: syz.0.0 Not tainted syzkaller #0 PREEMPT(full=
)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16=
.3-2 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_circular_bug+0x2e2/0x300 kernel/locking/lockdep.c:2087
 check_noncircular+0x12f/0x150 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5284
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
 __mutex_lock_common kernel/locking/mutex.c:646 [inline]
 __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
 ima_reset_action_flags security/integrity/ima/ima_main.c:711 [inline]
 ima_file_truncate+0xb6/0x170 security/integrity/ima/ima_main.c:726
 security_file_truncate+0x118/0x240 security/security.c:2826
 handle_truncate fs/namei.c:4408 [inline]
 do_open fs/namei.c:4977 [inline]
 path_openat+0x18a1/0x20e0 fs/namei.c:5138
 do_file_open+0x23e/0x4a0 fs/namei.c:5167
 do_sys_openat2+0x115/0x200 fs/open.c:1501
 do_sys_open fs/open.c:1507 [inline]
 __do_sys_creat fs/open.c:1585 [inline]
 __se_sys_creat fs/open.c:1579 [inline]
 __x64_sys_creat+0x8f/0xc0 fs/open.c:1579
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f9fba9a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 =
48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff f=
f 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f9fbb802fe8 EFLAGS: 00000246 ORIG_RAX: 0000000000000055
RAX: ffffffffffffffda RBX: 00007f9fbac35fa0 RCX: 00007f9fba9a9c99
RDX: 0000000000000000 RSI: 0000000000000182 RDI: 000020000000b240
RBP: 00007f9fbaa3e253 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f9fbac36038 R14: 00007f9fbac35fa0 R15: 00007fffafc45f58
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisec=
tion

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
