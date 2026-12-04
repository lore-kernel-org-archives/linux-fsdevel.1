Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398985;
	b=fyZU3/R3Tf/LlPujShqjCBCj5fB7T4JanVlKD5ffw/TVGGmrxYAOjqP6IyQDufp3cT27
	 b6dQ+lyFpTxsig1pR4y/Y8Yh8dcBQY9fGcwEQ3be8+v6GVir8ASR5YWVT7bmi5d4dW9Eq
	 th062LbzjsiZplFebxjDefNmi9QkVFqqthUnGjGQ2zUXoMWLQo9hriAf47qkk0ofQG6AG
	 e9qRQO70miRIFJlDtbN8TixB7Tc9pGLHK8fY7IxaQfpixjVxXM4xhNsctG/ei09UNBSox
	 mWB4Ic4jFXNhskBTxbzdjz/fX2JZ3kt0u3idDNK8kfN2e/bCSQfZHmHR770Nr/iK62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ZCw/LVhdZt4ganSm3xLQUasLPHlqlUubqO6Xj/kjjU=;
	b=Ht2DiBqygbQGFko055ZeZ8RiwTd0LSCLo8szzO2pph17iVvABWk8+CeGe63kWmcEPymz
	 1bYeZYjpQIpHTR8n6q6OAhRA+caGI/Arps/y0aQceTxYysC2uy0LOCCfGNedHtYS9fL0s
	 F24Ta2Jem8bVdbD1OQ9+wDL706OSFSBx3vHGHk/7FXVUfMr6EKGu4NYNFlEXC7JKqEL6t
	 G7xmAFnMDCC172zgINsxCY2y8P0R0pj7i9XNcdx33Lbq7w5+VP3yMHVLytM0hDUUwSHxx
	 pMOevOvr9vCNb+EGhQeu7JAq3fIet4f6o9KoBMP8IYYSOD2euR/UmiD5NDeKG0DlNyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5NNeqJJ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBB8606A6AB
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 15:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBB8606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5NNeqJJ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so9650285e9.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 07:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398984; x=1797003784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZCw/LVhdZt4ganSm3xLQUasLPHlqlUubqO6Xj/kjjU=;
        b=K5NNeqJJcECozUOrXJT1OAzYI9T266wqFXGsNEI0bH1xij1XD5N5fPMTrw8b7HXe5G
         +9lJH3uahWHRy0WSe7lxzOwODUGnHCkymcLzmhNoW/LnjX5Ty1BZKgDWWTUZeeAWa3hX
         4+IGDh6PAw+xrjTxrds9h/Srx9pTEByuLX+JcqGNB31yCkZKobM4g8iL865w2y9KvpGV
         rDT3DmqP1i+bpmQ3Ep/moMZA0OZZrZ3mkt//VwCLn54mOkC6jI1v8DSKnxAEkbW5NoH9
         DY/QJG7uMZ3yu7G9F4CaCS08foJTmgxnWkhOzoJa0ykpqTZMHYHgFqkGCWr1PQXBQdsn
         6+eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398984; x=1797003784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZCw/LVhdZt4ganSm3xLQUasLPHlqlUubqO6Xj/kjjU=;
        b=RVD6+qwCBEnJTEH5n+Cw9t7aVz84hIQjp7PMb/SRwvQEUoRscIOaaC+THk23IBzjer
         HLrN89jJsgrsE0vFnrj0B/906nzPIaZoUpvyllcqXIKZmJ9fMJViQYrIlDhqm/zA4zfT
         y5M2Ljc3H4++/JjQmvD64st6jxZRacCnOurGp848oo+Af9OeXFURCtW8rkKn73TAycjx
         26IFyJ5gyruVgY5iDlOyzINR1rw8sbduehtPlJa3bLxkPm6cskDn5TynW/OOIuIW2EIa
         QXd061cSGNn1LXN3z4rJwO+VP18ePNNw77FeRbO+Ux9wQn1lIpdSPwkrxOL/eopXiFzW
         9HfA==
X-Forwarded-Encrypted: i=1; AL+hErFSPd7SD4+q4gnTeX6YhSdSJCSoCW1+zHYXECwUeOdibBbvpDFtDEe7tWtNJP6GXWR/RdBHMpvwG2f2fANE@vger.kernel.org
X-Gm-Message-State: APuU4Z/JrsWqcMglM0F4bJOjU7oTkEQ6tXH/O5dYtDdVswWTeNKI4TR+
	OjU16sjP0kJuUYt9zXmxNJVz7qpD/6WhxUkYKc313g9Q8RIOGKHD8zWz
X-Gm-Gg: AZFdTZedIR0FANXSp5ZSxlS5P/Vpf/SfSqsQG8qktAX1HKd6TMFPuug7wYX0dVMC9W/
	q0Xh2kZlv0XbndCtIbpy60XRBQ3iMXDX4VRYA1ivOWRemd9ITMEH7m6vsZg0dAsFaB+Y6WWY7Ik
	lLeDLK0vLd+cZjUsP8u6bMGWcnmcpTS+56GcLazSdUcmcg53r5Z3Hb0lj7mSSXL123mxM0Va64b
	OoLC48zQ4zbj+NMs/h31jM+jYwb1LxmOyV6BnvB7BLasH6frxKwFU4jrgq0uG190L+yqKJFLQWE
	HLtubPzY9iHgxkVFHuH5WxRY6oT/n+2kO6RDKdcUkRoR3dicJ3sjoevd1TZ1fA8LVQB7R5ZcAMb
	JGff9CJEIGWHv9IkXzHWw5g+xY33QrgNyRmwfn58JrBXjNOQ59EAxVE9oyTpVRWkalY4OhWZuWG
	wUbof4Vatkm1hLdZwRZyGHp7T4sW2bhdUPFZLXpdfTWI0X5Ci5kVFWRNU+xeCzTV1dgfwcszJZ8
	n3+zJO/fzz4lHzqtVPqdk1wP1C2pWQKBmvuyNk94tK0awOoX5rKBVykY47+Eqe0I02RAWBO5Juy
	KoPUhRS01musbOAexqe9da7nIAKlI8U30cFeM+/hNcuaY5A=
X-Received: by 2002:a05:600c:34d2:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bbeb6ef054mr49936735e9.4.1796398983474;
        Fri, 04 Dec 2026 07:43:03 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:03 -0800 (PST)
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
Subject: [PATCH v2 bpf-next 3/6] bpf: Don't allow the IMA hash helpers on hooks with the inode locked
Date: Fri,  4 Dec 2026 15:54:33 +0000
Message-ID: <20261204155438.1413411-4-a.s.protopopov@gmail.com>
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

The bpf_ima_inode_hash() and bpf_ima_file_hash() helpers are allowed
on every sleepable LSM hook. Both take iint->mutex in
__ima_inode_hash(). IMA itself takes iint->mutex before the inode
lock: process_measurement() holds it and locks the inode to appraise
the file. IMA also holds it while it sets security.ima in
ima_fix_xattr() and ima_update_xattr().

So a program which calls the helpers on a hook called with the inode
locked can deadlock. On inode_setxattr, inode_removexattr,
inode_setattr, inode_unlink, path_chmod or path_chown it waits for
iint->mutex, while a concurrent open of the file holds it and waits
for the inode lock. On inode_post_setxattr it may wait for
iint->mutex which the task itself holds when IMA sets security.ima.

These hooks are in d_inode_locked_hooks. Don't allow the helpers
there.

Fixes: 27672f0d280a ("bpf: Add a BPF helper for getting the IMA hash of an inode")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 kernel/bpf/bpf_lsm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index 608d188ffe0e..6c79d4786f67 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -207,6 +207,7 @@ BTF_SET_END(bpf_ima_inode_hash_denied_hooks)
 static bool bpf_ima_inode_hash_allowed(const struct bpf_prog *prog)
 {
 	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id) &&
+	       !bpf_lsm_has_d_inode_locked(prog) &&
 	       !btf_id_set_contains(&bpf_ima_inode_hash_denied_hooks,
 				    prog->aux->attach_btf_id);
 }
-- 
2.43.0

