Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304753;
	b=JEdEqog6nDGFZYs4kyBMovJjbz19q6CSVpOB5mWTN+FUPhS0l4MfatVASLmgGoDrZhTp
	 PT7PpxdzCFsf3IgH4ufS7g0xIL++sSu3JI3wXx8NeFlG1blkrFu7xymWfVG4tGmQbisIA
	 WxPvCWA8I4iJUhYvE7DrOjjMyFTckRsSkJR+kLa9wZ77cN+qywRw1By88bPoO+RdSsRMl
	 D6uPD4PKBrxoIWZnS1XXhsxdYi16QW7UCr3faAhGEq6Q3Xoq9dmlRRoXFYukLj76SMtfN
	 a9WPHLr8BKJyCfkJqaGy5XZJO9K94ZzvcwXIjxmeEy2LEAN4LYpFq1DWM83zOrIdrZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=65uIm7i4hx2oN9SBu9fvc5mw906xE3iHtu0ZkBgiv+4=;
	b=ZWvLIbNi5u3SSggT6e1lBb2fTp4dB2moCx3De3kVmnSiIvXEp2yHqdfEV3//JP5wUFkP
	 Tr7JOPTe3ZxbhsLhCFp/3C7DmIbKLZBKRQIXYktTNfzJbT4F3Kukfv0HPUacknD7mQacQ
	 W/m0ah+H5uot3ie8UKA9WlQGjw3E5dSjSvN++R6nTXpwf0ilz4pWovzBZ4588mwVUclMv
	 UP8akr9ELBU88Bg6HdvRv63Fz5GFoQwYLDxqlhWMZxjvWMN/SFjqyhm7OkrulIXbNNRmq
	 vAMZ3wCK1jr0iz/QIvuO6kHrDcYtVYlZg9Afo5TjEHcsCuSlwuYsrXf8qjuQ4crflXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKvakG8I;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904A0606A322
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 13:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904A0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKvakG8I
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so85397995e9.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 05:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796304752; x=1796909552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=65uIm7i4hx2oN9SBu9fvc5mw906xE3iHtu0ZkBgiv+4=;
        b=HKvakG8IPGL6mOoa4oQxBNEErlrPwgD06sLnOabh7MqO7j5ch3XLSK5+9bQ/9B0iy6
         U67liyiqFhOqUkx6EjD2ary9zh37jcYLl4tcTNu46dyq0YBXVcPUNiqKAnpzmdVBIdhs
         /2siJETE/6whIsYQdeh/ks7qyeFxcWbaIccX2ywmuP5s+4cAt1EbuDyqToGddAklH+VK
         os18npjsW5eL7bbkdgNLgn7ojx3RF+1C0puWM3r8m1TwLxmDN0yeXXRyxQpjACucckxX
         KBEyMET9/9Y8sc9F8ytUtl+HbjNX0JJFBxL7i0q7Ius/JgIPgTOPc+n4nKdfAQFdLZny
         KlIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304752; x=1796909552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=65uIm7i4hx2oN9SBu9fvc5mw906xE3iHtu0ZkBgiv+4=;
        b=S6wr//s/0GL+ceH/Tq7l+VrEkp8cayUj87ZFtG+7blnJA9e9UgBNMibgXr6hkzxdbS
         YUdcQp2e8tpwBhbgijtee6fzSPfBCYJ621wihI1yvWyhZHeg+i088Ww1GLd03ZSfDoie
         RDm+NGihQpguVqPhs8mnqAs7RqbrLC4wlt33ETqvvvOqtMY0JEhVC2Voy70almtnTfej
         iRL8xREG8w5gcJ/oIiVL1S6cr4F2A93Ctxznm7Mv7CaYhufmhjHfpCTmDbzcE4+YpXzC
         4NMkEJCC1XwZTTtzLf9ByEUy7i2OlKet5v8tQ9mAXRehZ29N34YH0hcyc1s6gdCja2TT
         D4Pg==
X-Forwarded-Encrypted: i=1; AL+hErHA0/lZRTcrlSad7V3sgo7WMEE4KA2dCv/4ZkfkW4A8RVCOUw3feVpNvb1bQPXULpXpC9746zVM52Wjk4YJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/GsHnqV9TectAppGX+oJXrTVNrUjoUNq/cYsI4abT+udhOvbBI
	GvOC9/mIVWiuogjV3mw+TrXOoxQSg5xvR7U6GVOW6CaKv2w5s+HrgbQq
X-Gm-Gg: AZFdTZe2RpPq6B+95ithGyuOzaqjv9vP4+Q8qhoFXBb5qusUANT/PMeOT23+LQd4hTo
	rZgGodXc8/LYw3zhBVl/ppCmSmLc0HpzNdJZC4CIHq9KV4eJDdN4A8USAyDwq7OmVI1L0ptVOSu
	WZcKmrnyIjDigo9eL5mw3JozJH1rnWDtHBr92fXsDs3xyTse9xIoSkYg/PEBIx2BfB4y5UmIbkC
	6MZUDYCrlmhXygK0N/zwws3opgXXwN7iGccRU+Mnf0S27ndFgZ4GXQWN1ov8Sc40LadaQIGmaTG
	ru4RSDoECmlDoCBiXAg/XpuLkYe6aXpnwp9fxC1hU8os43LvJCplyBrE3Q2/TQSNCgjQsA2aJ5n
	6fMzWpGwaihf4gxijPkI4pfSYzoHqWWnpjAMrJ8TtGWt8k1SXjNELq9C+kGj+EylmwM+RQAmQEZ
	RVLo7vGbEakv29b4lBavro3qmP/3PPq29CLeLAy0AaW7AqYnslGN8OnUQ/RXwr3eWZa1Cc83aKb
	1ekOPOJp7ksWM7wU9kAM2Phppgm7T9BNyad++TXAZtNEVyH/mb/iC8i/n317nd3Z0bXNFJxZmhL
	OhgcIVGgpEt/ipCxILlvIFOwe0wwH30P6xzfRnUtLAILdyU=
X-Received: by 2002:a05:600c:468c:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bb88944bf5mr846983035e9.35.1796304751650;
        Thu, 03 Dec 2026 05:32:31 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm74326105e9.4.2026.12.03.05.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:32:31 -0800 (PST)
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
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v1 bpf-next 0/3] bpf: Use the xattr kfuncs on six more inode hooks
Date: Thu,  3 Dec 2026 13:44:04 +0000
Message-ID: <20261203134411.1092433-1-a.s.protopopov@gmail.com>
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

Patch 1 lets sleepable programs attach to the six hooks. The ACL and
file_setattr hooks are called with the inode locked, so they go to
d_inode_locked_hooks and the verifier replaces the setters with the
_locked variants there. On inode_copy_up the setters are refused: the
caller holds the copy-up lock and a setter would wait on it. Patch 2
adds the bpf_get_inode_xattr() kfunc. Patch 3 tests both.

The other way to read a label of the parent directory would be to
make dentry->d_parent a trusted pointer. But it would be trusted on
every hook, and many hooks don't hold the lock of the parent. There a
concurrent rename can move the dentry and the old parent can be freed
while a sleepable program still reads it. The dir inode is passed to
the hook by its caller, which holds it for the duration of the hook.

Anton Protopopov (3):
  bpf: Let sleepable LSM programs attach to six more inode hooks
  bpf: Add a bpf_get_inode_xattr kfunc
  selftests/bpf: Test xattr kfuncs on the new sleepable inode hooks

 fs/bpf_fs_kfuncs.c                            |  48 +++++++-
 kernel/bpf/bpf_lsm.c                          |   6 +
 tools/testing/selftests/bpf/bpf_kfuncs.h      |  11 ++
 .../selftests/bpf/prog_tests/fs_kfuncs.c      | 107 ++++++++++++++++++
 .../selftests/bpf/progs/test_inode_xattr.c    |  89 +++++++++++++++
 .../selftests/bpf/progs/verifier_vfs_accept.c |  13 +++
 .../selftests/bpf/progs/verifier_vfs_reject.c |  22 ++++
 7 files changed, 295 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/progs/test_inode_xattr.c

-- 
2.43.0

