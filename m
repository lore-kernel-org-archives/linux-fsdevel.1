Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655406;
	b=eSg75kncv1GpTgET2ff3IJic6u+SofBrOmoihs9PFFqdjO0ZAqI2t6XtLkjumxT3E/Aq
	 PgmsoBDs2tV6Ad1DqAUyM+mrVGK6ybDjg/qKlWmhvLCZy+sP61MgYcngx2emUR42tr5ej
	 WVzdUiESlYuRlrQRAk5hdalleWWTF4yS1OaVHiGLQSgeIk9CEguTaH00p4XBlsdF6MMUw
	 0JsqnjG+ea2GN2HI0d0UTZAuAyogY0pHX3bsfCCGdsLWuLFoP4HbrA724jd3VeCueGLK7
	 cZwoG9kusXjSMuBLIQzNj8D41aysxo/9qU0NFkQgswe6mhvIh6hWuspEjgL8eQ2P+7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mTJii3boyaclI0KP2KiGz1V01XBa55r0uQU5gft6fnw=;
	b=bFvZ7zCvcoGcV4qBWNhY/mYz65GrAeMQF6db1o004/xpub+bgjO/fAeRbb+ohGr7YhUS
	 lIx3Wem/s2TGytHvNpKMxoK/99h46bp29FtYABkRQaJWOowWyGEBiF0t6LHD57+TFo8m8
	 0xiBu9vB/baimTClG/EqnzLlE/rSm03GbMzGmJvOA9SqN2qXLe5c9ShglzhmUGvraPk+o
	 6NTZ7yVWNkRLqm5dwb8Rc2HKEWA6pP44/5wuNM9BxTE3JsmPOkh04IWMPjxfdvMHcEupY
	 wcoCgA5uAzBBbQcn1ailMfUvEeSVQl6XxydYjdMUw6KIefaghmziYbr0WCsKbagx+Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzmY+h1z;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E05606A331
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 04:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7E05606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzmY+h1z
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so11360595ad.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 20:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655405; x=1798260205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTJii3boyaclI0KP2KiGz1V01XBa55r0uQU5gft6fnw=;
        b=YzmY+h1zg1r/FODR3dGi/GBmO9FvI++gJqzS5y1VJlCHGJ8K/tPgwZFZH/Lw9LuRhq
         Z+k+gEkTQGDdLv8OzFeuq3gZiGK6lu0IFRi6uso4kyqcqG8OZ9F0Ly5HfrOZ1ENWungv
         5Yil1XeZ07+5+UhzT/DBllnEDzWSdKYCi6x+lDywJNb8/pzfzCPX8hXQohWS5dqEsqxj
         9GG9Ak4oJ6gddinnxv+wl4CEOw1p3MVXpgYbL2YjF6ZUvw0WG/NsgFIISSnkF6iUoXKu
         JyO6nEsYNAhtCxnuAUCLOI/rM/2JEjFVC18at+KJymhh+ouPLgaV2P9xfMKcdgcxOr0f
         S0Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655405; x=1798260205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTJii3boyaclI0KP2KiGz1V01XBa55r0uQU5gft6fnw=;
        b=fl9fybus5DAtlx87u/i8f0xcBVzLgCZ6gZlc2z1FQUUWROXIywawRuaSZJeLVl3o81
         acxqLE4666bvLlTWNsLjzP6CuYu6o5zTbu1Qrqq3HS6kLxeGbB7KYr/Ab7vXUS/yrTGx
         XB3AtUTCgPIW9XUzjPEHwBT+BBJ05xEa1h5d2kK+DUiPHg3K0MNBDyMU1UKKvsVsvRPx
         IRG8OTTps4Pa93+44tF3PwgpHuqXm2psZLtlu3v4az1nXyM9IC6Yc+cUK40BQyP83C1I
         6ZQ0da2CgF5pU7uEeldD1JiOLT6Y46PgfE1its5Xi000FMU/m/YW7Eb9Ro6CdPFMk2Of
         wcgg==
X-Forwarded-Encrypted: i=1; AL+hErHyhijhXS/eQ6iAejc6yJLiac8lT1gEkKBMYoUw5vqTjl5zwrWtK8to1DALkMQx6v51B262/j4Xlg2HWteO@vger.kernel.org
X-Gm-Message-State: AB4q+uFqicA7ktO5O9/oBRueq6DZ8sf9sGs2SdLiR1g/0xgGlfbkfS4E
	R4EpdP4PvLd0LxtwgwQ6xtO1UO3nUtTqGXlM8Kw30BDFKOocP1AhdNlV
X-Gm-Gg: AZFdTZeAvo2XrHQ8NXrsUkjWUBNhUX4pRRQ8Befuq8fDh7u9ry2NFVQQjVPnXyQKsOt
	L1r8lML/YF6dj6sBzHHXYVPYbntI1HOtd0rmE5dZt15PdK56ghMNDEP8Zn4avv/orIWh31BMuMk
	ZgL0J8UB7NlgzDb6wbuhhzG7X2dwpNC9AIGl3JVJ/a31jFYGipMAYvF+hwJoR4R+88rT5anwrGn
	tI6gTfAFq+BfaxbgEQt+M4vS3RIAoQvGBKLjXfgF2qA2bexHP6HaDrf7CIyvfdBUD8ROG0HXGiy
	w0a6smB1d+qXj/I4DPYIpHQQ3NapvPSSMyismnM0SLuLX03kZEqqZaNtORUeXy5EkEHfHlSmF+2
	IndEZRvQBNWCa2cZwj7GKUIpNm4vLquY9VhA71ZfAOA+YM3cqRma0HI0VE9U69aTX2ehw/YlEgY
	NOl/4cRS1r/KGRC0hPYx6PzEfv57EsfV6JENzA5QNoDVqWjPrXgTtqmeUv71fO7BffuNw5W/ZQE
	DNhzvvJLFrWQ4gb5t1F7YXH1bodWA2nQVHLopY3jN5/7sUiZOJrD7rRLwnH3eJ6K45ox7qwDlLO
	CUIDeAa/4TDuCZJLWgQdQkkiS9smFsHqg7JfL0fuXBgr9mb9xVp5hP+/A78=
X-Received: by 2002:a17:90b:3b50:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b9b41e0c5emr599054a91.37.1797655405101;
        Fri, 18 Dec 2026 20:43:25 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm482597a12.29.2026.12.18.20.43.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:43:24 -0800 (PST)
From: l1za0.sec@gmail.com
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org
Cc: jack@suse.cz,
	rostedt@goodmis.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] fs: defer filesystem inode freeing after initialization failure
Date: Sat, 19 Dec 2026 12:43:18 +0800
Message-Id: <20261219044318.3905191-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

A filesystem alloc_inode callback can publish its inode on an RCU
protected list. If inode_init_always() fails, the current error path
invokes the filesystem free_inode callback immediately after destroy_inode
unlinks the object. A concurrent RCU reader can still hold the object.

Defer a filesystem-provided free_inode callback through RCU on the
initialization failure path, as the normal destroy path already does.
Keep the direct cleanup for generic inodes.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing freeing")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 fs/inode.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/inode.c b/fs/inode.c
index de207f2..fff4fca 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -349,7 +349,10 @@ struct inode *alloc_inode(struct super_block *sb)
 				return NULL;
 		}
 		inode->free_inode = ops->free_inode;
-		i_callback(&inode->i_rcu);
+		if (ops->free_inode)
+			call_rcu(&inode->i_rcu, i_callback);
+		else
+			i_callback(&inode->i_rcu);
 		return NULL;
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
