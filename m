Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398984;
	b=MkydD8Lz8w1/VSL4qm19bTkIS5/KS/qxV11NbMmAJS6XSaHUghWhhzqfcWI/mfiaoWlr
	 ToHslRmyTuOFb8eiON06S9fSD3LQdT7k79A6fBZxnK26w+1SZ0xykDdPxLlmvUHYBEekW
	 XFBEzB9eURA6cl6VKZ+ZQNRBFJecB4wDGUm0DZZXHuoRRyAfGUfbc7jCDDSVw4BhFxNCk
	 C/wUGffjFS9utyRr8bYCOMLVfRZEX6oieQTKY8z/265kqPLXWu3O5K+6qEUior+PtqxR3
	 5mfAUkGFDqqVNLSDGSLPqLke5D447wr9r+3QqDYoun8SOZVie/EDBCJkaxpco4yk5Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQjtcxkuG9ynMIzikR5hS7WsoX0qsyZd2qLNHtkaFso=;
	b=eIkDH9giXKXYuS3aqrWxaZztGR9eQwH5pUv8yARX3hNJPKRVSGKcF/gFCOutFSmpZIju
	 HmEAUZbcKqnOrlFhVlxNGzVacu1VyzAOQzTcCDDtgPUKMSgUGbDYrkDrPUczNnRiMjeN2
	 jeRg90TEHDeL98rqCa+KdjlAswxHOk6NbyB2ZtvlIZ4Sxq9cebS40rOa6XhMFP0eNmGrS
	 QnzyxeorVZCxSrMer/orPRaNbWzQESDvZtUxjraevrcG+ETWD9oUrv1GNynJ7mMMaCVfh
	 d1MpRozUByzxoX/gyPLBP50X7FLhkbS3snhnMFlL2AwWgAeij6lk0/0+rWHTe2xudDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVWWPD+O;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B189D606A68F
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 15:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B189D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVWWPD+O
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so7630075e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 07:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398982; x=1797003782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQjtcxkuG9ynMIzikR5hS7WsoX0qsyZd2qLNHtkaFso=;
        b=GVWWPD+OgrIwWgiLVMiQrumiwEDnYCcfa5NCY13tq5HiCIorgwY8dFk1kNxh1oW/Ha
         H10X3MpmGREeLYlFKIIPhOd7GQpFh30R/qiSnk0qB+WvErereTio2YX7We2CPQFu3icD
         G/NFcGq/IC7Xv+MkfFzcBKvC6o2vR7qgQdINhxyMuBYH0KEXr5lA9hmKwE42nBgnmtF2
         0OmEr5E4P7HK+O8G0FEFM84ryJTaFa3Qltmq4vayknRNReMb7R2PseAAu5RXd5nVKhaf
         CV1m8wXInJxbc5VxsQXTj5E4JLLI46SBlVzVA2r8wmeXVxyzLZDynxcBBN9p6ca+XwOD
         RmXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398982; x=1797003782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQjtcxkuG9ynMIzikR5hS7WsoX0qsyZd2qLNHtkaFso=;
        b=jE8Gl/HRwnd+TqU7GMBE/+NroyuGro68TAY5byQasZIqhat9aEH1Oll6nID/M6Li+5
         teipJ6vEpXR0P6qaF09Vyoj/V2itaCK8zfyo99GSwjPX5LmF1L8rOF6wkg6mHFiYuofV
         XVdGFIRE+Kut6p9MqvhkachDTU6EfWhsMusCh9EVww9hyBndlVcJzdUII0zOd1tQ2RxE
         eBysol0sqXmC1PXJxN8kthP/raLzOP8wHEswr+mi9WsDLXwJ17HclGDoQoD6FJBL8HwI
         R9T6/W94EUVYlf8PELA8ves8AQsYcctZ4ZMybrcS4AjVN9QYcaKe/3wFhUFYeBsS8hO7
         m7zw==
X-Forwarded-Encrypted: i=1; AL+hErG7qyIUoZjEOpkijGrjMVG+KzAg0PwYTNwtG8vHiMMJgTHClpeiyYwXoLbJd2dfFFJbi0mc10fqhqRcMS8t@vger.kernel.org
X-Gm-Message-State: APuU4Z/1o7HMLtIg6WpLa+BAwAxKmHsO0S8Okjs1EkPjXIz3fMq6IrKJ
	PZrsd0zmtMa3lSZBWQe8fRJ0FLectc3yvGFYTDBebGOwk/5f+KHRq9ER
X-Gm-Gg: AZFdTZdRuidJBEl/qd8KJPE72rx13C2Yx3+8qyCeAIR+dXeBZFtAs1eMlXBA9YhjVC+
	5AG4NJJNM3LtgSzDxt2g4TY6quum0O/gXF7Vgr6Kk/ozjiUtYxVu8p8Olq8uhpLv/doq9kX1Aoo
	y7WiGZbmvUrgWJetq/7RIvVUh3ktUSBBea96OzCYL2872nRH/4Y1NvkSAGKWoDkuAufdbUECBsT
	S9y9j4BxFWS2InOWtLEIkUkJ41yByZwM01xhpq23F86ZRgMveseZXTnUha3ubf/UC05J2KJOEHH
	d0ZI2Rez/EoVtgjSR8mWlPvrD+omyMfOKV5BRknH0spKtj+HheM3oeAWYp2VhfSq3XjgkHCarkB
	nDW1XNczXeszNtBLlBnyNKhe05s4h9H6xOlDpIbydvJISyASW/j1q9VdTz4CaB6N+GhG1gBE27B
	AZBQPGOZ5VYULdhqTOxVfZuoGUBLT0w2xyGuKPg3lK087OggZuNn6HdbMmWcufJlr6prarJ7QvH
	9rbY0YDFIF35qSMEAIIbi+4Q3+hV7i4ZuKr2Os2KAay9p/lM48OJWo7a6qgwR5NEDm5iUhU4L8t
	4sZ40rS+8DB1Gp/8fm6jEgrkLmEw3c9OUeMJ0pwEubrEvVKma4QFngla0Tz4nOoFetey
X-Received: by 2002:a05:600c:e54a:10b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bbeb8d4973mr31288105e9.19.1796398982113;
        Fri, 04 Dec 2026 07:43:02 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:01 -0800 (PST)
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
Subject: [PATCH v2 bpf-next 2/6] bpf: Don't allow the IMA helpers on inode_getxattr and inode_getattr
Date: Fri,  4 Dec 2026 15:54:32 +0000
Message-ID: <20261204155438.1413411-3-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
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

The bpf_ima_inode_hash() and bpf_ima_file_hash() helpers take
iint->mutex in __ima_inode_hash(). IMA takes iint->mutex before the
inode lock in process_measurement(). So a program which calls them
with the inode locked can deadlock against a concurrent open of the
file.

The inode_getxattr and inode_getattr hooks are sometimes called with
the inode locked. EVM reads xattrs with vfs_getxattr() to update
security.evm from the post setxattr, removexattr and setattr hooks,
which run with the inode locked. And nfsd_setattr() locks the inode
before fh_fill_pre_attrs() calls vfs_getattr(). IMA also verifies
security.evm with iint->mutex held and EVM reads the xattrs with
vfs_getxattr(). So a program on inode_getxattr can wait for the mutex
which its own task holds.

The hooks can't go to d_inode_locked_hooks as most callers don't hold
the lock. Don't allow the helpers on them.

Fixes: 423f16108c9d ("bpf: Augment the set of sleepable LSM hooks")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 kernel/bpf/bpf_lsm.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index 1e2acb7581e7..608d188ffe0e 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -198,9 +198,17 @@ BPF_CALL_3(bpf_ima_inode_hash, struct inode *, inode, void *, dst, u32, size)
 	return ima_inode_hash(inode, dst, size);
 }
 
+/* Hooks which may be called with the inode locked or with iint->mutex held */
+BTF_SET_START(bpf_ima_inode_hash_denied_hooks)
+BTF_ID(func, bpf_lsm_inode_getattr)
+BTF_ID(func, bpf_lsm_inode_getxattr)
+BTF_SET_END(bpf_ima_inode_hash_denied_hooks)
+
 static bool bpf_ima_inode_hash_allowed(const struct bpf_prog *prog)
 {
-	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id);
+	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id) &&
+	       !btf_id_set_contains(&bpf_ima_inode_hash_denied_hooks,
+				    prog->aux->attach_btf_id);
 }
 
 BTF_ID_LIST_SINGLE(bpf_ima_inode_hash_btf_ids, struct, inode)
-- 
2.43.0

