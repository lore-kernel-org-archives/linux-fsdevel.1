Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398982;
	b=fDclzYw6sJ07O8wR13Jca44SKMLDoZrMSmRF9XgZljr10OQA7/OgcqoNoha4CjN5oMhw
	 LzINGLTnjnH3NxBZRMCSsqTEAZr57k5x4QbCmRDYTP73VMN5QQ3dlABJpK2rfxIHFE8mA
	 gBNl6Q/pyOSS706fdjnWzpeDEvYNccq6HSh7muXkKVA5/X8hSVQE0LM6kS45M1ABpmJpE
	 xGhcP2WbMxel9Og2WTT6iNQ/XK/KxhB4VuTGd9N6XwtNxpL0d9gk0BZxv+m4ApvTOAmpG
	 BGfsLyvICPuhBSN7ywitIam9t7PjiWQ3obug7XpZKfNJ8vKtcNJUWGszry8NrkTlciw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rlPXek5gVqPHRGw0vtUWHSWUdE1Df/a+AR0fE5fLb+k=;
	b=pV0TVVaGnNIptV2yVuCtxVJkA2BRxjpmEDgTrvgrKhq4vD068lqLYRdhFYW09jfqPa+x
	 nCbwOESToNzTYRrYTpLJ7XwipR34w6Y59aIbr0YsO/qw1JiZ659zNp+dRg3DWp4P0sKm6
	 OS17nrHoUZEiCJhtJpsKy/kqZwAmltpKjlRo9QG1xp/8SYLvakwlRgMfqtUuXxxG/7xgX
	 +ob/QCmIDiXxJgZqumHsc13VTzHWm8kBG+kfFWtNt19X9K6/Ngyuk27zS/g1f8us7JLVh
	 9UzDzbd47Up4305kz8C+Q0FF59tTv+wL7lheen1P5txMj0bPxEt2jQxK5cXZIC+EgKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dp9Vij0t;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DAF606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 15:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95DAF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dp9Vij0t
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so9265005e9.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 07:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398980; x=1797003780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlPXek5gVqPHRGw0vtUWHSWUdE1Df/a+AR0fE5fLb+k=;
        b=dp9Vij0tDoPzZtDNi07PQnyw0qasBn80FqC+auJn1tevGaH+98fSunxvzNo9jlTXZ5
         viA1uzG0tRey8/BoQp34RiB1p6X/920qpL7GEj/drJQ/wum7vArsZt+ErtmAXFcU+g07
         BAx6oJdTJFoby3HJ1hxTj9H/ZLIBhmdBStytnkCjMXsC3pUEH2ZvW8+tl93PTsAW3LFG
         yozMrsvpFPj76RsKGimtXnHU1+h6rNo6TtySRU1arotlsX7q14Q9XCJLM0w9wW15BfGd
         6N7R/20fneGO6uh6tydvxtASgBbMAfox1tTmBvkLxptmKvGLVULPLfbn911YifjZ6F3V
         ESJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398980; x=1797003780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlPXek5gVqPHRGw0vtUWHSWUdE1Df/a+AR0fE5fLb+k=;
        b=q304XyYkQzKRiDSfqzdaUPX3gABnP+CYDL9NPoena8HxrCjoD2jT9Heq7E/4Mz5whB
         Fzg0Se9ovCz6XwxijlECbPLBG+GHpwPh1c/5YSbkM4uBIsO4MCUWlRkYBFYEXw21xg7R
         mpBWOugmTZM1PlFaUeQRV3LNYD5p4vEhp/PtyBGsbmTeftGXu1gFPZ1PXKwaFdgsHI9a
         yFHhk5FLwzUK6Ct1bfaAuPReQpuw7CGrdPTYgdHPQ5KbwuNdo4kMEMhztBgptKMGl35w
         REMZwD9WA3tpJ8QNn+HrVIyZAqq9R8U53kuuYyEUVI5bGG+AJahDILwvMH4ZytNXbkRz
         atnA==
X-Forwarded-Encrypted: i=1; AL+hErETQeSYp4l2pHH6ysaaSipCiF//MHKhCfRK8Y89zfTs+dhvLdsd7GD1mSSQMFeKyDl9gtFIkt/560NNZiJo@vger.kernel.org
X-Gm-Message-State: APuU4Z/4UsWrvK+A7r8orhfkdW5O19GS3NV5IchxKcaZMeHjowWuwcaN
	IGbiNJ98XLD3lwdLNkBKvz6qx5qszUsz6FQ50Suy2X8hakxLRsA8oLgz
X-Gm-Gg: AZFdTZdEgBgbpEApWLg0WaQ9HAZ2gC1UYmAYax4FKz+SZPWdrLauMt8owD+KY8o1Qjt
	qJdT1QZTxv2jWU8NiAEpu9Wce5Dj/ME+qGOJT/HJsBvRqCo11yIRBSem3tsTCqV2iuuyhuEDcnL
	MhRHXc5gnc1NAVzcRwySpRVflqH3p5c0oitLTnTX0OaTu/IXxlFTU1+2jE7wB4wb9abH9vRptXV
	G0NZkcgPuuxdeaWg+EgbaReI44F9INBw2TLXaM3rVBagCHggQ3kRU5giqeW8eOrYCJCKBPUB4D1
	NA7w+ux3MNd96J9LVGYa/peC0XO/+32gNgQutxUnN8BjEqKOL+IkP/UFyLKsfdvcPhKNveqfN+n
	MHuTLK+RDn9me3k5AnEQOmnOAd1jVknTyg2W2nMLFb31Wu+SjeQQFMoQsGsL3bGrDDHSIrJbH5R
	UcpBBVQvpbt7TPMz5pur8D4rfgqgaB7qHN2x5RWFUAqFCjBbIcFOEn0RVJ6+w8Tafahq51TyAW4
	cGg3gDDyNVT9TRyClmugfQreLCJkuAmGfh1d0FyfLjW19pnD8LrquoOrGB0j7zCbS9EQeEVLi6u
	J3EW3D+yUMY2QCOXxTFupvPqux3Hwqk2UjjEcS/B35Jhobw=
X-Received: by 2002:a05:600c:470a:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbeb603179mr52476955e9.0.1796398979998;
        Fri, 04 Dec 2026 07:42:59 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:42:59 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	bpf@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 bpf-next 0/6] bpf: Use the xattr kfuncs on six more inode hooks
Date: Fri,  4 Dec 2026 15:54:30 +0000
Message-ID: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A BPF LSM can keep labels in security.bpf. xattrs and check them in
its hooks. For example it can refuse a new entry in a labeled
directory or an ACL change on a labeled file. The xattr kfuncs may
sleep, so only sleepable programs can call them. But inode_mkdir,
inode_link, inode_set_acl, inode_remove_acl, inode_file_setattr and
inode_copy_up are not in sleepable_lsm_hooks. Also the hooks which
create an entry get the parent directory as an inode, and there is no
kfunc to read an xattr of an inode.

Patches 1-3 fix deadlocks of the bpf_ima_inode_hash() and
bpf_ima_file_hash() helpers. Both take iint->mutex, which IMA takes
before the inode lock. So the helpers can deadlock on hooks called
with the inode locked. Patch 1 adds path_chmod and path_chown, which
are called with the inode locked, to d_inode_locked_hooks. Patch 2
doesn't allow the helpers on inode_getxattr and inode_getattr, which
are sometimes called with the inode locked. Patch 3 doesn't allow
them on the hooks in d_inode_locked_hooks.

Patch 4 lets sleepable programs attach to the six hooks. The ACL and
file_setattr hooks are called with the inode locked, so they go to
d_inode_locked_hooks and the verifier replaces the setters with the
_locked variants there. On inode_copy_up the setters are refused: the
caller holds the copy-up lock and a setter would wait on it. The IMA
helpers are refused there too, since IMA may copy up a file while it
holds iint->mutex. Patch 5 adds the bpf_get_inode_xattr() kfunc.
Patch 6 tests both.

The other way to read a label of the parent directory would be to
make dentry->d_parent a trusted pointer. But it would be trusted on
every hook, and many hooks don't hold the lock of the parent. There a
concurrent rename can move the dentry and the old parent can be freed
while a sleepable program still reads it. The dir inode is passed to
the hook by its caller, which holds it for the duration of the hook.

Some deadlocks stay open, robots will report on them, but they're not
introduced, and are out of scope of this patch series:

  * A program on inode_getxattr may call the setters while EVM holds
    the inode lock to update security.evm. Refusing the setters there
    would break existing programs: the selftest of the setters uses
    this hook.

  * IMA reopens a file which isn't open for reading to hash it, and
    it holds iint->mutex while it does. So a file_open program which
    calls the IMA helpers can deadlock.

  * A program can get the executable of the task with
    bpf_get_task_exe_file() and pass it to the IMA helpers. A stacked
    filesystem may call hooks like file_open or inode_rename while
    the inode of that executable is locked.

(These need a fix in IMA or in the IMA helpers rather than in the
lists of hooks.)

v1 -> v2:
  * Add patches 1-3 which fix deadlocks of the IMA hash helpers
  * Don't allow the IMA hash helpers on inode_copy_up (patch 4)
  * Read the xattr through a hashed dentry if the inode has one
    (patch 5)

v1: https://lore.kernel.org/bpf/20261203134411.1092433-1-a.s.protopopov@gmail.com

Anton Protopopov (6):
  bpf: Add path_chmod and path_chown to d_inode_locked_hooks
  bpf: Don't allow the IMA helpers on inode_getxattr and inode_getattr
  bpf: Don't allow the IMA hash helpers on hooks with the inode locked
  bpf: Let sleepable LSM programs attach to six more inode hooks
  bpf: Add a bpf_get_inode_xattr kfunc
  selftests/bpf: Test xattr kfuncs on the new sleepable inode hooks

 fs/bpf_fs_kfuncs.c                            |  55 ++++++++-
 kernel/bpf/bpf_lsm.c                          |  18 ++-
 tools/testing/selftests/bpf/bpf_kfuncs.h      |  11 ++
 .../selftests/bpf/prog_tests/fs_kfuncs.c      | 107 ++++++++++++++++++
 .../selftests/bpf/progs/test_inode_xattr.c    |  89 +++++++++++++++
 .../selftests/bpf/progs/verifier_vfs_accept.c |  13 +++
 .../selftests/bpf/progs/verifier_vfs_reject.c |  22 ++++
 7 files changed, 313 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/test_inode_xattr.c

-- 
2.43.0

