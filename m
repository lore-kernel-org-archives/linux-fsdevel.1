Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611492;
	b=AHeOS0MIqQIr0QgY31oUU7U/uukGCny7LlUiikFcZrbtT7W8MRDsOXZZ5x2rQ0sgioQ7
	 E7oExmxKkfEQgHfHGNaDdWbvD1XlLqW1ixA7bvETQJ6X4fCobB/BFgMh+4QzEMkvcdAbc
	 Bn0jNhKoFX2YG7xZ4Z1i/ari+L0Ve/YB7W5+eWjMFPQuxIdWOhiP+2P2OCko9MCXKFt3w
	 7J5Eyup1yKWE986WJ2Iqrd+C32SA0T/yxkB/hJkchXTu4XeFfyCPbwOmFMRfhOBM517RR
	 6KvDaLJ5lbHtRm3DewE48b6uI1FAySspwu0wEe7TfqPfw0msCG8aIenS/j7WMPlpw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rJB31BDGotHIbWtfc5MQ7HVyvfaLJxv+A/VJTQg47Xk=;
	b=pfjiMoMVkA7015uCLptzzXtprqmQmD3x3OW71P/0o+q7c1C6RY1u/T5HISo7B+3hoQ9K
	 PX6787A44IhkwwYUbonOMKmHwbHjLcqvw5/MRj5Z0GLRVIentowOE42a8662LpmIr9Ozo
	 8kL8Ulc5dSjEM/dF6Vvi23078qioLrBSCvRVu85w3yZ3JuLDuhUHysfppvMh1OPiyziR9
	 UwmxLM//edBJGB12efZa+Uhb3CQhRXm0Hg6yX4ztPs7ds2Ss6bRJc1/Sgdtt1yJxZuebC
	 EfrgAUKisfH5kPrziaP44swyiZV1gCMM/cImGsrpMUi6yCuT73Z2Wnbpdl8FN1juK/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7qUbiMz;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03B5606A692
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 06:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C03B5606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7qUbiMz
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so2688209a12.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 22:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798611491; x=1799216291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJB31BDGotHIbWtfc5MQ7HVyvfaLJxv+A/VJTQg47Xk=;
        b=H7qUbiMzXMJM9W8z/z2L48l1A9cbQUkNw267M3Vbwobh+hhF2G31igIp52pzvifqcQ
         Z9hqWLJqUQ1JShc0MsbfGC7FnNOtPT5d1HhPeTQcSNG3E1bwKTBzsx/a43RdcvPiM4Id
         +wjOlCtZuYZmHZKKPGWWE3Z8/3K+cEr1xKp5XfLHaL3V+XWOfavvvrDB3D8/L8cE2N3z
         n6kfdiU0K7gbf+V/ICXTSDhJWew0maCJ1tPegDK0rd0AceaHXZtR8rYHmWGeIiZD0zLi
         ts5/O2nGUo5DFMb8O6Ehg+8ckQT7g+4Nc4ksXNH9gpI+Gri2RmYSA9GtFMQ3uqOb41Ck
         /ntA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611491; x=1799216291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJB31BDGotHIbWtfc5MQ7HVyvfaLJxv+A/VJTQg47Xk=;
        b=q5xOscVV/+0ub/sDIlmd2UKhKFh7sUIgB8UE1iTQvINjnOplNgnps7ieRpr7WjxRKI
         UKnUBdJCiWQftz9+0HNUW1mYFHa4Zus8NYfZ3NS6KfapFSYBDZL+/wGQGQRYkASkcYWX
         ipGmERpUyVvB04Ye12NHwL8iDcR/JPYOsTqEmrMwgVmyTMb0XBNz0qef3TmSQxeFttSc
         77uAbBZ5pByKbodaj3XESqIX5sfwVo89k+VBwLiZNWN8viT7vGJd/YdL7SUKIH/u+9nw
         OwDB9ZVVgycqpAze9dkjWDGxqfnzG822c/JzBNcqoasNrfoVizBr+atB8IYwxf1R5jmD
         EPig==
X-Forwarded-Encrypted: i=1; AL+hErGrB9eKE73riMEdkrkINudNs3hzjshzSyPjyCBu9jDyiUaT6v/63oX2nrb/zwpbD0QilyPPW+Fob1R08Xm6@vger.kernel.org
X-Gm-Message-State: AB4q+uE7zuM0PqcziIF91FvQNKUHkLqHacl+V9HrgtZorF2f40gP2nPX
	S/saCIqVyAiWaNmRrFSkJCC9AZKFVsAFBdataamxfPB6IcAhxmkVA7s=
X-Gm-Gg: AZFdTZebQ0POyA6Lq2J9jBjYR34UBAWOGttYz1Kl179s6ynGU8AJV11jTK+INTSRWMC
	QfFIKmgJgREbY9x7BCLAZ6B5DnejMlCFQdcdP9WkrcBfVtIsGVjx4eGq9NZBT4NkSwsgKmRSX34
	kV7ACxexVnfz+xgRm5fR6LQhT8BlaDdo/s+gob/aLgiQsXy6dNrWyus6SYogWNUpwxgCUffYLRF
	v1+Q4m5DBwPXNUJoRIxnolh7WMCu879FWIpnrIYr8sDR3ah8XT/HcU853PICYohOPx+aa83Q2jh
	4f3H2yEV1BYK4ClxvyXPRte98xpOAPrpzgJPFagzGV313bNn6f9HwKKEyRmfBKpBIvDEg15Avr/
	Z5HIK0EPN6mjDck+QwaHfGA3t3vkQlHqyvMC8LpduAcNGriKosCczl2XrP+ES1c4kMqMoDc/xjJ
	4lpJJVtnOk4UHud+dmyWs22NPpnolZgJrhJfvndO1Rq7sjlKaKRRhiJZmS93yQNUy42c5rNC7LS
	kyBISG24zZKm2I+cZklyRMxRVTKaS3Rpj/Nmne9jJ33OxecHCMkW2obtE7xHtX9WfVyLd3zqwdP
	C/TAgoUOMnkfMsbCohSqiN0ya0p7W/hQDGPTjZxEEW9WdcLHSimwE0FwnjgcbQ4hkkEMoGkUAeY
	keoMcEHOCbP41nDwT
X-Received: by 2002:a05:6a21:2c03:b0:42f:cdd0:a002 with SMTP id adf61e73a8af0-430dd31ee2fmr20897818637.18.1798611490883;
        Tue, 29 Dec 2026 22:18:10 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm13719727a12.25.2026.12.29.22.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:18:10 -0800 (PST)
From: Yuyan Dang <dangyuyan0427@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [BUG] fs/ntfs3: NULL pointer dereference in run_len() and missing ni_lock() in ntfs_fallocate()
Date: Wed, 30 Dec 2026 14:17:55 +0800
Message-Id: <20261230061755.438-1-dangyuyan0427@gmail.com>
X-Mailer: git-send-email 2.39.2.windows.1
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Konstantin and ntfs3 maintainers,

While testing and auditing linux-next (next-20261229, 7.4.0-next-20261229)
containing commit 45ebf3c460d9 ("fs/ntfs3: account for delayed reservations
in the cluster allocator"), we found two related bugs in the delalloc path:

1. Deterministic NULL pointer dereference in run_len() from attr_set_size_ex()
==============================================================================

In fs/ntfs3/attrib.c:410-414, attr_set_size_ex() initializes run_da based on
sbi->options->delalloc and ni->disable_delalloc:

  struct runs_tree *run_da = !is_mft && sbi->options->delalloc &&
                             !ni->disable_delalloc &&
                             run == &ni->file.run ?
                             &ni->file.run_da :
                             NULL;

Then at lines 466-468, when use_da == true, it unconditionally passes run_da
to run_len():

  if (use_da) {
          /* Request to allocate all delayed clusters. */
          vcn = run_len(run_da);

However, run_len() in fs/ntfs3/run.c:1483-1493 dereferences run->runs and
run->count directly without checking for NULL.

This can be triggered deterministically in a single thread:

  1) Mount an ntfs3 volume with -o delalloc.
  2) Create/open a normal (non-sparse) file and extend it with
     ftruncate(fd, 65536), which populates ni->file.run_da with delayed
     clusters without dirtying page cache pages.
  3) Remount with -o remount,delalloc=0 while fd is still open.
     ntfs_fs_reconfigure() calls sync_filesystem(sb), which does not flush
     ni->file.run_da when there are no dirty pages, and switches
     sbi->options->delalloc to 0.
  4) close(fd) -> ntfs_file_release() -> ni_allocate_da_blocks() ->
     ni_allocate_da_blocks_locked() sees ni->file.run_da.count != 0 and
     calls attr_set_size_ex(..., use_da = true). Because
     sbi->options->delalloc is now 0, run_da evaluates to NULL and
     run_len(NULL) immediately oopses.

It can also be reached concurrently when ntfs_fallocate() sets
ni->disable_delalloc = true while another thread enters ntfs_file_release()
(which does not hold inode_lock) and calls ni_allocate_da_blocks().

Kernel log (7.4.0-next-20261229, KASAN):
----------------------------------------

[  181.375600][ T9438] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
[  181.378332][ T9438] KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
[  181.379984][ T9438] CPU: 1 UID: 0 PID: 9438 Comm: test_bug2_remou Not tainted 7.4.0-next-20261229 #1 PREEMPT(full)
[  181.381922][ T9438] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[  181.383619][ T9438] RIP: 0010:run_len+0x23/0xd0
[  181.395140][ T9438] Call Trace:
[  181.395140][ T9438]  <TASK>
[  181.395140][ T9438]  attr_set_size_ex+0x14ff/0x3250
[  181.395140][ T9438]  ni_allocate_da_blocks_locked.part.0+0x25f/0x2d0
[  181.395140][ T9438]  ni_allocate_da_blocks+0xa5/0x110
[  181.395140][ T9438]  ntfs_file_release+0xfd/0x130
[  181.395140][ T9438]  __fput+0x3fe/0xb50
[  181.395140][ T9438]  fput_close_sync+0x10f/0x210
[  181.425210][ T9438]  filp_close_sync+0x76/0xa0
[  181.425210][ T9438]  __x64_sys_close+0x84/0x110
[  181.425210][ T9438]  do_syscall_64+0x112/0x740
[  181.425210][ T9438]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[  181.449119][ T9438]  </TASK>
[  181.462719][ T9438] Kernel panic - not syncing: Fatal exception

2. Missing ni_lock(ni) and unsynchronized ni->disable_delalloc in ntfs_fallocate()
==================================================================================

In fs/ntfs3/file.c:693-711, on the -ENOSPC fallback path under delalloc:

  if (err == -ENOSPC && sbi->options->delalloc) {
          down_write(&ni->file.run_lock);
          err = ni_allocate_da_blocks_locked(ni);
          up_write(&ni->file.run_lock);
          if (!err) {
                  ni->disable_delalloc = true;
                  err = attr_data_get_block(ni, vcn, cend - vcn,
                                            &lcn, &clen, &new, true,
                                            NULL, false);
                  ni->disable_delalloc = false;
          }
  }

ni_allocate_da_blocks() (fs/ntfs3/frecord.c:3299-3310) requires holding both
ni_lock(ni) and down_write(&ni->file.run_lock) before calling
ni_allocate_da_blocks_locked(), since the latter invokes
attr_data_get_block_locked() / attr_set_size_ex() to modify MFT records and
attribute lists. In ntfs_fallocate(), ni_lock(ni) is not held here, which
can race with paths that rely on ni_lock(ni) without inode_lock (such as
ntfs3_write_inode() or ntfs_file_release()). In addition, mutating the shared
ni->disable_delalloc field without locking can race with concurrent callers
and trigger issue #1 above.

Suggested fix direction
=======================

- In attr_set_size_ex(), ensure run_da points to &ni->file.run_da whenever
  use_da is true (regardless of sbi->options->delalloc / ni->disable_delalloc),
  and guard against NULL in run_len() or before calling it.
- In ntfs_fallocate(), call ni_allocate_da_blocks(ni) instead of taking only
  run_lock around ni_allocate_da_blocks_locked(ni), and consider passing
  disable_delalloc as a parameter rather than mutating a shared field on ni.

Best regards,
Yuyan Dang
