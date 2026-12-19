Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687665;
	b=DkNvCMUPXziDHPq1g+3FR0Xi+rxfHEEesDaEExKkL/1QXWSI2a//l5n2GkcDABraIYWo
	 VDOnON38HDxCIQHL6I+16qv0CTjHenS+/5psKi4T0KYUHscTXdi7G48ujIdXryRf+HGxA
	 LCHGCICHdyfF0IWp2BRt6CY+KVQmr8WO2r9Df/1/+/3oHyqvfqj1t68CsJlDKhCloRcgE
	 ICUqF/mVS99Eda7muqE6RUPp4Bp6+KyLm01b2uaLXT6EF9efbxrmH3UsxTjBoiKRW/dbG
	 fQXhSEOUVhJAcx5YPlnuhfFtLHZP0/Tt314M1pn53oaUIXYqiqYlcSBKMpsUaciY44A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oNtuHbf7jEASI7PX+s+VA/eMXEwQjTmFJ0hlWDI0l/I=;
	b=gomG9ddVNUeqvFORBSlzUbc4lmYbrJs4ngwFsRAqvd87ckwZSEPIFMSmyNIbG2+ZPwBN
	 E+XelTPCAqj/njVG+vQQjGkq4+Et1yw6j8Rhn11Kd1+LEzyMsNAG6tmogkjZDW8gtouqa
	 neqQ0Oe4hf5fsRzY09LRFQNGSUFrF9NhVXXmRVlHa9EqncRMRiv5gsMldabfXgNfU0aPW
	 WFMeZV9R0CIx0o4zjwE9pt1ioUUgYYyzMBgX0LGXe7CgYblhPOcMcYeCnIXD71Bsai8dj
	 b7e14yQ78rb37PTNYzXyP1kKL4O8xiVsoopu+noildG3GOEWWa49fEwDK/gc+dPc3HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjdKo7ll;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7A5606A334
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 13:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E7A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjdKo7ll
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5a104417eso661865ad.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 05:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687664; x=1798292464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oNtuHbf7jEASI7PX+s+VA/eMXEwQjTmFJ0hlWDI0l/I=;
        b=xjdKo7ll6DJVpijm+b91icRvVQoxNUhhB7qcwKpN7Yx/DhgxD8eY1ZmL27nc9MrrSh
         kKErIL1NqXk+VkR9va50b5b4lGjaQWM177ToB2x9UGNrvmajJuRxIx10IzMwchpZwg80
         K7/sV7z7Dw7/bCJ5SMbF+toyG+9IVKWfA933S5Urirrc9bhj0FDvi0sfL6BEdrrxIW/j
         s7ShvzB1G/mNXwjPfQbciIPURgvnnYpdEjsyPHe+Jaq9e5sKD18APslAu2rIt4mTY7rg
         zuMbmBwnJ1ar8LvRg0OjdtHO5hJplzQzWiDDCAXJE6y8wa7wUS9JYvmhfXuUuabfD+Ko
         Yi0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687664; x=1798292464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oNtuHbf7jEASI7PX+s+VA/eMXEwQjTmFJ0hlWDI0l/I=;
        b=1eAYEj3+F7iHR5RRJnZN/B10f6JaVsgxzfzMV5bojAgAB5oGF2A7k05akbjeJZoIxb
         oREKxSIEaX+h1LNijiyB6k71B7fXjrZNzHRyflSQyywCfSMZqJYweZVva4ogQAinug7L
         ztdC/Bps5dhZZ15MsHPSjgMhAPOjB4xR+5xWHTL86ztyuZx5bQlbj9VjXIlEESyvy68k
         gOXWihOwJYFElCyFTMnKnlCbabq4cwHl6mZVkbhqLu/cL2iZtePYmk3ZBvq6m46Ywn9G
         tsIhDyf0HLvy2CCDsFoDfoJkGB++T98Mrq1zDOt3qD6eymtp2IXWwVaPQgb7JENkjfmv
         3epA==
X-Forwarded-Encrypted: i=1; AL+hErEc54vjUceWrrlKCIpppegsNS2Ug1VqDxvHHVWoXSuY68lT8YN9JRT+gqDsK0/EyJxjyZG/KCYqMVgCnNSb@vger.kernel.org
X-Gm-Message-State: AB4q+uHC3uoYFP4A9JAnOChMjlntryv6V8dRukBTzirSKrEPe6SnrYfk
	7fYh3tyhA6QU+siSg+qtMUITTvyziF887egyGsc2Xk1tjFaW5Gw461Ge
X-Gm-Gg: AZFdTZeuCPVjrO08ap/CVQ9s2cK20HeQpu70r2E7GpqH9b37OG40izzmX4QaJTGrp3K
	YPC6Ick3J9pN2CT7f45anfIodMxteFuqykHMpBe/SgSqo0E7qrDj39hcdFmq0XdPXGm6ppRIrpt
	Vosnk9htxpey5L9f5vHZvsjd87es9E/252aT7OrtORcoPCq0f2LNgX/+PdpLK1tUnBbJKYNr+tV
	9O3530lJsvIL1/wvmtoGiCUIVFCDpzSW715DjjfFmoewo3PZcninU7dAOxOqbbR3tENMRGziXov
	TY4fcFlQfnGwnpS3a3pu31zljfCa4/ogDjR7/Z/NFQ58pianHpoZttQP5pGO7hN8705MsOz2Eo1
	Ng0SIKko1nECScFfsSFjR76tcs99Qsru+WbZ7x4PRxuhltrzRP2PLTuXFHt0qT4WXfzY5+vvO9I
	EQTwsqmxz8/rPObOE4jp8RtbyDQ9V9Po5oPydfwYzlNFSnTpvU+K8i0UleH1amgfKR2oDEBH24r
	unb2zP7uLHjv/XQFs/WzmDnpwE5ZFYOK/MzrFtLDcZ40gg5kTjGi1VO9r+EyZPYJOsbKRmM69rI
	KMHFiVJvfOL9HSPv9UpXy47I32/83hX5isLL+BZzxvu3hf4ODXoaz/OeHgAI4Wd0ujZjcOjN/xE
	=
X-Received: by 2002:a17:903:32c2:b0:2f0:7e65:befa with SMTP id d9443c01a7336-2f58cb3d0a5mr10261495ad.1.1797687663852;
        Sat, 19 Dec 2026 05:41:03 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19de81sm11969845ad.5.2026.12.19.05.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:41:03 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 4/5] orangefs: initialize xattr_cache in orangefs_alloc_inode()
Date: Sat, 19 Dec 2026 21:40:50 +0800
Message-ID: <20261219134051.3863686-5-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261219134051.3863686-1-zong.carry@gmail.com>
References: <20261219134051.3863686-1-zong.carry@gmail.com>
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

Because orangefs_inode_cache is created with a constructor
(orangefs_inode_cache_ctor()), freshly allocated slab objects are not
zeroed.  Since commit fc2e2e9c43e3 ("orangefs: implement xattr cache"),
orangefs_inode->xattr_cache has only been initialized in
orangefs_set_inode(), not in orangefs_inode_cache_ctor() or
orangefs_alloc_inode().

In orangefs_new_inode(), commit 4053d2500beb ("orangefs: rework posix
acl handling when creating new filesystem objects") placed
posix_acl_create() between new_inode(sb) and orangefs_set_inode().  If
posix_acl_create() fails (for example on an "-o acl" mount when
retrieving the directory's default ACL xattr returns an error),
orangefs_new_inode() jumps to out_iput and drops the inode via iput().
When RCU later invokes orangefs_free_inode(), hash_for_each_safe()
walks uninitialized slab memory in orangefs_inode->xattr_cache and
crashes in softirq context.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, KASAN,
slub_debug=P,orangefs_inode_cache) with an "-o acl" mount whose
GETXATTR returns -EINVAL during create(2):

  Oops: general protection fault, probably for non-canonical address 0xeb4b474b4b4b4b4b: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:orangefs_free_inode+0x9c/0x1c0
  Call Trace:
   i_callback+0x46/0x70
   rcu_core+0x6b9/0x1e80
   handle_softirqs+0x22d/0x980
  ...
  Kernel panic - not syncing: Fatal exception in interrupt

Initialize orangefs_inode->xattr_cache in orangefs_alloc_inode() when
clearing the per-allocation fields, and remove the redundant
hash_init() from orangefs_set_inode().

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1).

An AI assistant was used to help draft this patch and changelog.

Fixes: 4053d2500beb ("orangefs: rework posix acl handling when creating new filesystem objects")
Cc: Christian Brauner <brauner@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/orangefs/inode.c | 1 -
 fs/orangefs/super.c | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/orangefs/inode.c b/fs/orangefs/inode.c
index 33a68354dd97..9733829b6bb2 100644
--- a/fs/orangefs/inode.c
+++ b/fs/orangefs/inode.c
@@ -1179,7 +1179,6 @@ static int orangefs_set_inode(struct inode *inode, void *data)
 	ORANGEFS_I(inode)->refn.fs_id = ref->fs_id;
 	ORANGEFS_I(inode)->refn.khandle = ref->khandle;
 	ORANGEFS_I(inode)->attr_valid = 0;
-	hash_init(ORANGEFS_I(inode)->xattr_cache);
 	ORANGEFS_I(inode)->mapping_time = jiffies - 1;
 	ORANGEFS_I(inode)->bitlock = 0;
 	return 0;
diff --git a/fs/orangefs/super.c b/fs/orangefs/super.c
index e6eedb2faef7..b28766c26512 100644
--- a/fs/orangefs/super.c
+++ b/fs/orangefs/super.c
@@ -98,6 +98,7 @@ static struct inode *orangefs_alloc_inode(struct super_block *sb)
 	orangefs_inode->refn.fs_id = ORANGEFS_FS_ID_NULL;
 	orangefs_inode->last_failed_block_index_read = 0;
 	memset(orangefs_inode->link_target, 0, sizeof(orangefs_inode->link_target));
+	hash_init(orangefs_inode->xattr_cache);
 
 	gossip_debug(GOSSIP_SUPER_DEBUG,
 		     "orangefs_alloc_inode: allocated %p\n",
-- 
2.49.0

