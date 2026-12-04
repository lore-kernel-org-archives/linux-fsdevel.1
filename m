Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398983;
	b=q4HECO5QrSjougQszT3CywSaXY0aijSmvZPp35MqJ3aHCrmyG6KdF87k380orESUafQa
	 7aoc5WHv425uoCuVf2cfxFODC4BWvXp+J7kuWJPqDmivdBRSdCLtmp3ziXw1Mv5mPnxW9
	 HkaZ4zDfFZ1Y6xepigSjcMqkXb0DIYh8GJ/t7nKCdCIWO25NdG3spWObd0q4WXAS/HDIN
	 1NSWgKP5PtajHIqhJQkAnJMJ28f3hiBhJJqZzZIAq7TS4FW5dRjxoLbzgKxP+LAVlzY6U
	 uXTfaPscVrRpQOTsf8PM3wTr9317XtbgYn9vJ2mT6wpEmjpN7yKrxKQtQ4cnOjVudYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=llHefOdRrgP0zFdsTwfodlNOpX6X3ss27BjnepWbxcQ=;
	b=0q39JLlJjLHB5/VlfJTdMI+T8YsW9tSGw/q68kagfOwDYrCGLN1R4Z5nAro0loIPcROS
	 klDyoY5VLo4GAyXvOfC6/Lm1BeVKdhRrnH9TkUbcGoVOG4bZ4H5JK3Sq6X21l7it8n0rO
	 H0Wpcl0bAwHsXeRdd9BYdLvkVjhCT0Fe7+T0TSCLkHip1Z4JmHeNaYGfMQAOb/yNni00D
	 ni+4fsp9M87bcNbViTQCubjs6i8tFnVOzkwyuYS0ERlI9WW4fTReBqGq/NI81wF+GpHOe
	 kWTVqefgSC5mKHIAfBS1XlhrRoOwiXrcegaVfx6XYHmiV7In3khaNAheB4cONpHAzmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jf27eJh4;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9332606A33E
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 15:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9332606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jf27eJh4
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491971ac844so1014751f8f.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 07:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398981; x=1797003781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=llHefOdRrgP0zFdsTwfodlNOpX6X3ss27BjnepWbxcQ=;
        b=jf27eJh411hxuE4kSVL/DuMW4NRjLzwj+24fYyiQZqEWbYyWoENrm62p24seBRZbsS
         ETxz5XupRd9fYRuaAZN8Lh1Hp2iU+JXDH6jS1c6jPpVPS80x2ZEjFINdYgxBMNRSwGNV
         VOeThCxtROQxgx5/sMetjgDGbnHOu4At8WeM/OclyFeqf3jNkkFDR4FaJ81w4Grxs57h
         jOwnOXzdXXd2Yr4Dp/BEa9Y+MqFJjnLOhUd0AFS78X4okSkPIQplzMfJPlfcrTUA73BW
         sVwT2vM9QT5K9VcetUpIZzMxGfHLT4N0c8SthqJ0UW+zNgPjhYjADZ0OYW9MXY/d5pPf
         el5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398981; x=1797003781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=llHefOdRrgP0zFdsTwfodlNOpX6X3ss27BjnepWbxcQ=;
        b=0Ag8K93VWrJ2cptAv8azOmX5XK0n+N0lVYsLiAxzzuW7NjkzCE1fW7Z3Xa0tTe5GgZ
         6EqwnyRiQezcgGdR0YIBi9yf27xOsFJzJ0ecFxt2o9Jm1AIBWdqZZqocChf1pONVk8uX
         b2DHxXGfnKwO3RH+C3yZMlgls25YFZfGLRZdmTRAF+HylOnkzyYfhD7YVjmSGKMKFLm2
         1uSUe3xXDYrGk87CWCuYiw0lEwuDL+214aeEJ9/3d+L7ch2EmoMCthJXaNNVf8Em6lmB
         mOx2W/t0Nzh5l+C77/gIun+0ZLYdwaQXzJxRJL0QQNQHRoAPUAsoT3WiaQJboYNn891j
         HewQ==
X-Forwarded-Encrypted: i=1; AL+hErGIjOrCCj+NsvLGwtZS+lkXx+q3M0GiOOxqvLMk2v1TWl22ZAOfE3Qawr7hrG6mHo2VRRUPTFhsmoMg0LKa@vger.kernel.org
X-Gm-Message-State: APuU4Z9EQ/Q6ozJanrAJfrFZFhif/zkXrw9iaRSCU8Dr39x0bJ1fIjSZ
	BaWy6kNMlfu9bzhoG0YM1UKXyls9pqh2ebFnYwBgWFB1/u3qiWYp23ly
X-Gm-Gg: AZFdTZdVhwNWUkSRy+i/0TtJz5xsoXYdggRT6f9injU5k8DTwtKExM7Cw3qPopGus3Y
	CkkYQpSJutG07PeDeYJQQ7rMCyNObbp7EOKqUuW1Gi4rwukrwypJDUKlhlpP2NiQvgGE2CbB/0S
	32oajb5ds+hM3E7YKhPZ2vNgMNk1QHSBe34Hc4d8Ve3zOxD+YX5sYhIarNGESPv7iQP6vNXOCjI
	9BTydeWEPn0hniltjco0fMClW9QTDQSTXcmUgr4tSRwYwqKSqUt6ajYl34Na6phbFufI0eIylRx
	tIY7sTDcMY0YyAl2j2e3trYMtgJjBqMnOX+Fkv6+6jpTgpe0GrMpLtzPMPKojMruSndRgDHzALZ
	ZWaCXvFUuzkv2aMONGjtJIs+18JtpS9Twzd87e1HlM3hH6xwRdCEmI7qQiz8Pgd6snCVxjHIcAn
	lorvsp3hkHUak6P/ykiOniExXWMVkSrJHAn5tqHo+JJEpJFB9thcmLjKsAOwJf4KY9nB42fHa0o
	2U6oBRO2e01QVcLPU8bEloSl9HwSObSa3w23aJRHm/J3V0f9/mRXdcolChOpZ3ybgnArc+vq7lK
	z4eMyKnw6CIYrHLzIHMzUbB2dgDyECU9BhtyK19GHabs0/A=
X-Received: by 2002:a05:600c:8b10:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bbeb8bf30amr44886045e9.26.1796398981033;
        Fri, 04 Dec 2026 07:43:01 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:00 -0800 (PST)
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
Subject: [PATCH v2 bpf-next 1/6] bpf: Add path_chmod and path_chown to d_inode_locked_hooks
Date: Fri,  4 Dec 2026 15:54:31 +0000
Message-ID: <20261204155438.1413411-2-a.s.protopopov@gmail.com>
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

The chmod_common() and chown_common() functions call the path_chmod
and path_chown hooks with the inode locked. Both hooks are sleepable
but not in d_inode_locked_hooks. A program can't call the xattr
setters there now because path->dentry is not a trusted pointer. But
the list names the hooks called with the inode locked, and the
verifier would pick the wrong setters if path->dentry became trusted.
Add the two hooks.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/bpf_fs_kfuncs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index 35ccd98a4de6..a512d449b54d 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -571,6 +571,10 @@ BTF_ID(func, bpf_lsm_inode_rmdir)
 BTF_ID(func, bpf_lsm_inode_setattr)
 BTF_ID(func, bpf_lsm_inode_setxattr)
 BTF_ID(func, bpf_lsm_inode_unlink)
+#ifdef CONFIG_SECURITY_PATH
+BTF_ID(func, bpf_lsm_path_chmod)
+BTF_ID(func, bpf_lsm_path_chown)
+#endif
 BTF_SET_END(d_inode_locked_hooks)
 
 bool bpf_lsm_has_d_inode_locked(const struct bpf_prog *prog)
-- 
2.43.0

