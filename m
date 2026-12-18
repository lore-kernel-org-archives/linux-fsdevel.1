Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561503;
	b=QpRGzQHz2iSeTpHjUUlEq+GxkwVDdU4DmzGW7YDUHmg+tN48G3NjP0mF3woLGrBUV7KC
	 fi7DW82HszkGLx2Y9kp7yh/Hf+pQ2wGvkSnf85JIYBBH4N0Lj+4fh/Yv7LZxUllx+TJt2
	 2k4JZd8dtvWukWD5B6DN6ZC9q8vKrS4c7EvJJ35zDYGIBawqxgDJFEK/7c08lqPR432Ze
	 wMIhGZBcw831z/quiEngdOB5rOD/8cayfoPInEQwYb48ixsjirXKSNzFJwIb6Io6W7wNS
	 /MTMprIcXxW4hnrRT6l4nTlmPetQGPXx5sPbgGOihlXBFLKJJX9W+xREakck0ozz4pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZEyPn8v4Zu89iJeE74USKJsZLJFIWd4ezLoZW0dMqpM=;
	b=ykdweVqhsbPZxuxAjKtC9bcO2Y+WrjmBSpYW0YJSrxMLuw5/0wkTG+KR6mC0RLi8G/sP
	 3AvptQ39Dn2XgZouO1ucBrMbpZ8HZuSXq2XFJqcIvlVHtmi/slxSWCb1Al8tyc0dIgWHA
	 zMCWHMdFnveP2K/jS2OzxyPLSmSjHgp/TrNpacACynG8QJVWUt6r63/kk5E4JThHCc5Q/
	 YpQpMRRp+7LP/6KrJtOAPvIzjpuKlXJ34An3cP92eEpIW1TwGYYz5Jv0bDf1Rf4+gDWU2
	 3PMxW87H2up46Lr1RhGZE2VNBHmVqccT2ogUYlLUqCJBNDO48Ry9yhB/T9Y2k1AHYSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nreNDdDg;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF52606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF52606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nreNDdDg
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf7625cso2013289eec.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 18:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561502; x=1798166302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEyPn8v4Zu89iJeE74USKJsZLJFIWd4ezLoZW0dMqpM=;
        b=nreNDdDghI/D2kCuVx7zLquRH8RLiYJfa4Yqi4La7LeWIxrFF1b4shujH3V2fxSCTG
         cvMCvbosPZ5W1SaspH8k+oTHQbO6aYbQysrByvliALI6mViZGUZzOvNSFVfW5UbMBxVI
         R00HNqywvjDwYKlQzqSOjnNThLOscuGjPxJipC2QqXMnqxrzuJ7gCULIAM+MAvgTmGbg
         te168cpY9dfmA4MM02zNpi+w7b1d5VDcshY5Vz8WVocBiz5ZfitEtdaXGdFvCvgw4L/x
         P7AOht9dY0JLg1oBytDUB74tJsUvLh16ON82uvwzAQLfdsvVABCNaZijFnZzjt2vu7vG
         VHwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561502; x=1798166302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEyPn8v4Zu89iJeE74USKJsZLJFIWd4ezLoZW0dMqpM=;
        b=wcUSOwo/L3y5Wv/AvLhfHrnb3coS3952z+uYlMNOk9OMEULaLj4qwXj/0AuT0uL7G6
         ZhO/t/W5M1HOb2/y90nzJfBFGm8mNSooy9PQA2OiGd1vWxGusFs+GXx9GjIlUcWjOghm
         y/uUfxLSthn0/+DnFVoeQNav6cxPQKRELWucSuiMK4GuMA80F5WWNhxHn7qRKBh9Brn1
         oycO+ROkB/6pnWZDzvajnXC9TxCaM6c984hrwDHgO0rjYD6cbr4+udEF0ORlF5WQZK8P
         gnl+F6d0rt3mKodemZ2fm+R7r44q399lVEA/c6EkGOsIWUPRqLgM4YZ6B5b8tJirin05
         lI1w==
X-Forwarded-Encrypted: i=1; AL+hErEi3cJ6Qz0xhPl45u7iV4ufBL6bo2dh8S7nJwonZFf+felDtbmOwrYbtRgF010G+VqjMLdbIPGTMwaN59a9@vger.kernel.org
X-Gm-Message-State: AB4q+uEaZDzajpOppQT4A+giryHy7pAWN9an2V5a8tylAlrUva/kWuQO
	qfOWhKgkKw7h4J69MyZiwgCvrs2MpCqGNtqRXi8C22mGouQ0uC5Xr7oB
X-Gm-Gg: AZFdTZd0V8LlrRyAjM3NIqjQpwZcwHX6d+YzYOB9eWUBBrO/bJDDB32zX0FNOM/LyhD
	s5HYR/Z6D6fut0DxODfthScEWtsXzQUHGOGMuxREs52uDtScLj+ekYsv7MCR1qljyJsvSgvuRU6
	tlDzJM/20yJ+foOHWfv75G1WpD4o4xeceM461gapd+zcmabS85GAQPwtMGwhwrneV1twgLmIoDP
	yYVuhl5ZudvS86a0dceRHwYPKdGlkTt7rOOm/QDEQhhFxh0S4BQ0hy6WL1fhryKLdYygFzrUZOg
	N8AyY9/NqECCm9ZD5mWNxGvM4SPgqkAapEJLqalZUNShOhnzElM/qV0k+MIm9og0WNs/g9jQLSu
	6lKk+rV+SvMFHRDuXBavwGuAh7vP3hL/9O2kckUAAnRYUW8342OqTqlCq/4a/A5IVpS03GYpvYt
	NgOEzpYk3yygzZej4YeonhL9BX+RmI+XhTH0I6AkXe0VeUeQb51T6NQLbpZn9JUjYrUdhkEU5qx
	nW+3h9DmsmE0ypH8OIhH4YilOMvYb4UNQJTkUeppS7RecYkXiYvs+9lybSJYa71OHVhedIL6RBC
	ekc+NDVviDuZUZecQ+bkkhLynl1c1Wc/rJPWYWkAm3jKSRiV2MdTlg+gZ/e+I2M12MYRN+riuzL
	ACjaf9KVjRFEocFE5MEMm3CUQTX0=
X-Received: by 2002:a05:693c:2d94:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38a725857d9mr4161457eec.7.1797561501897;
        Thu, 17 Dec 2026 18:38:21 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm26085568eec.1.2026.12.17.18.38.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:38:21 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Shuah Khan <shuah@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Josef Bacik <josef@toxicpanda.com>,
	Ian Kent <raven@themaw.net>,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] fs/namespace: use the requested root for statmount() propagation
Date: Fri, 18 Dec 2026 10:38:06 +0800
Message-Id: <20261218023807.81673-2-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261218023807.81673-1-fanjingbo1@gmail.com>
References: <20261218023807.81673-1-fanjingbo1@gmail.com>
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

get_dominating_id() looks for a representative of a dominating peer
group in the queried mount's namespace. Checking its reachability
against current->fs->root can incorrectly return zero when querying a
mount in a different namespace, even when a dominating peer is reachable
in the target namespace.

The direct access to current->fs->root also races with set_fs_root()
when another task sharing the fs_struct changes its root (e.g. via
chroot()), without current->fs->seq synchronization. KCSAN reported
concurrent accesses in is_path_reachable() and set_fs_root():

  BUG: KCSAN: data-race in is_path_reachable / set_fs_root
  write to 0xffff888005566c20 of 16 bytes by task 54 on cpu 1:
   set_fs_root+0xb3/0x120
   __x64_sys_chroot+0x187/0x270
  read to 0xffff888005566c20 of 8 bytes by task 1 on cpu 0:
   is_path_reachable+0x25/0xa0
   get_dominating_id+0x8d/0x130
   __x64_sys_statmount+0xe02/0x1b70

Use the referenced root already selected by grab_requested_root() for
this statmount() request, matching statmount_mnt_point().

Fixes: 46eae99ef733 ("add statmount(2) syscall")
Fixes: 71aacb4c8c3d ("fs: Allow statmount() in foreign mount namespace")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/namespace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 229b9be6d..9af816c67 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5568,7 +5568,7 @@ static void statmount_propagate_from(struct kstatmount *s)
 
 	s->sm.mask |= STATMOUNT_PROPAGATE_FROM;
 	if (IS_MNT_SLAVE(m))
-		s->sm.propagate_from = get_dominating_id(m, &current->fs->root);
+		s->sm.propagate_from = get_dominating_id(m, &s->root);
 }
 
 static int statmount_mnt_root(struct kstatmount *s, struct seq_file *seq)
-- 
2.53.0

