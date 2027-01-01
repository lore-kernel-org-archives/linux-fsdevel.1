Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795791;
	b=i21/4+NeK382HZgFMPDkvijwNP95o0MomFlUYs73reneINV2U4hNdmnCp6zlA8pKlFKS
	 fSEUCGX2tTfsUB9Ht19hhOIyNglUmGFOJ7DbBFmY1CuNanVHbsc89CVKPvfdl9wvWyzx7
	 kV3KXtgSZL21NwMv25cpiBjvtq19URWP5e8Pd/9JDbr5zGTwhOyvhMo9yMaFcJv7II9Xo
	 4SEt9ffWDH2/4Tm2K5ytsGvfSzF+kQoEOXWTGc4GJU4/CNgdA+Gv6LjFknmsBgDzbZoM2
	 lBfmwXOlp8UxTUv/PQK6kHOhFxlqRwn6dDBHzWKBvihxPK8Ni9aBDbO6AwxSSp6e0kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QrvBXJiPkGjj3CuqhXvwUYv227iVrCsewsR8O9WJ+XI=;
	b=lFRSX854RVl0lzVAJJ9pzTcLQoy4AfukR20hEPt3Nd3zkbiWuQ5N02h4Vxv7FJw15exY
	 RkEJcjtk2SplvzhOBIKCEV9Q4VUCmiiCmsBr528UBuFTz6dhQTrdwPlMrTLZf9uDJFIYD
	 G/L15bCs3Vc6EnsXNJc5SKIISXTUqvU+zoQvV8rVyBL28ZbFKfNN42e+gNGTJqjEsYgwv
	 KYAYEmocMuQRr2FBrEvf++0qAm5JoJKEAv36G/3GiXkqds5S8aI5SBnXnMeqcumVKQChu
	 70hAiaKS34zi3piBGez1/f73XxxqDM+LR6k3y6cAnb9gplcipb8OQ16v9DbOf+e76hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0wXBm+y;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA80606A683
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 09:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA80606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0wXBm+y
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f7607efdb3so76464285ad.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 01:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798795790; x=1799400590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrvBXJiPkGjj3CuqhXvwUYv227iVrCsewsR8O9WJ+XI=;
        b=O0wXBm+ycvD7VRM/U60vPQxxZH1pVEpEp4uoVDuuPAOGG8w/Hm4CtPaJjs3xFSjoM5
         z2QpI8gkiozIXXSVlhLMsle18IZNqjOUNtf2gctBNZTN9Bb778KuWgUwEB7ydEK1Q/+C
         VZu/UmNS392FOePNL8Lur2EHpajAwVLBOV7SvX/Slp/36Amf2mxg5FA3GdykLrSScCDm
         oMr0nYAY4Q/SpftqTmZoi0dC0qUKW99FcRcLOVXYtDNXWYKpjLkmtKxv6+rG98yKY82K
         UKdscYiCE3leyTvDqqdIZepnMw5HxsbQH/DU/ZFV0yLL9m81J5Hv7DmlgpJDMryr3KzR
         rt6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798795790; x=1799400590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QrvBXJiPkGjj3CuqhXvwUYv227iVrCsewsR8O9WJ+XI=;
        b=SnGLSFH+JtCZdDImUaSXWhDu23I0u3QCw82G/e22a9AqvV8BtJ0pCHXKrnuSfoeoQ5
         jijF171uYaT1vj2ItzimqFtbR71mxIbwPl3pnlN7WVEcQtfeK+6FfidsTnllBK/ZLdLe
         b2of11fGikli7SydSq4VayIZQzPOa3q+wrQyxFf2rAhOTVJEa2ViUogFBajN9Waa7HiY
         7B4atzaD8Fa8ytYfTJvOfynnk2sduO4y2He8zQXKCaRSQpZpR6izQ6luq/Yw9NBNp1jq
         xObBVTV35AzCRYTYvEJjcCbRLqhRhhSmmFyCKlJgKWY4WDnZxhbuX8o98/T7nxsmQkpE
         Faiw==
X-Gm-Message-State: AB4q+uEJ7x9uznvCwg99Umtjwx7Ejb97OV090tno7ZXJCIAcxGU477jF
	+0xmFMWYFpZUCL36bDiJ0qskiw2G8X9p3mZ0AvaBDGfeErHNx8cuvlf7o5k4joZl
X-Gm-Gg: AZFdTZfNYBIv9LqUiFqGdmBBKpSKkv/LJ8m3UHbZCekTQf0dYhkx8fdm1D2Fr+CrTKY
	TW3joEj+ScWKbVAo7RGy/ZlUypYdbjzPqFw1LiyJLo/Wkn1VAfQT1M0olf0G7xzV4NIftwUtQ26
	HudXy6orljlJQseXudk8cc71SuijphksD8z9QIC1TkobVGHp22ay7vNB/TOqveEYKZTZSysImzy
	9O97pF8fo8rBKuAK7qNfUY1iBDZpuirC/qKTb6S56o6pEFLJ4f1iBz25VZ7MscFlh7nUrwzYg/B
	NyUM4ReMVdqrxEPTLyJ1yULw4KCObbB7O+MC7jOz00qvc3WkNDxKrXTkTrD9p5rIC5VSmldc2JP
	a5E1SVivfJGrU48gEqBeWKdD9hOV5JPQeFnEG4s7cIOvYAxJVVpI7KVJ+9n5h+BQyEibVAESnkZ
	sxbNTm8pasnBOVHdoYxPXLkEH2ssQvEfAxvjQ4Q0lZ1ZjLVjYliEESIlOysUHBxhHUwbGZcDWQK
	ABYs62/cvYNPl/DvryzJvu2u0O1aEEPGXBG4AY7su4IX6Ze5Wx2dqRNUtAadm9qAe0X77LT+eNX
	g+OW2t5wV60nC0ZxOuceMtI6LMAZb1WWbucLDuyVFR4L4BgntTivltQUbtacdj2oOe+qENS4/SI
	sN0rga0LDlmNJJoCk94yw
X-Received: by 2002:a17:902:fc84:b0:2f5:7e77:c149 with SMTP id d9443c01a7336-2f7722fced6mr260217655ad.17.1798795790165;
        Fri, 01 Jan 2027 01:29:50 -0800 (PST)
Received: from localhost (60-248-16-127.hinet-ip.hinet.net. [60.248.16.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm232793025ad.34.2027.01.01.01.29.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 01:29:48 -0800 (PST)
From: Chiachih Wu <wuchiachih@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] hfsplus: drop the page cache in hfsplus_delete_inode()
Date: Fri,  1 Jan 2027 17:29:39 +0800
Message-Id: <20270101092940.89283-2-wuchiachih@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20270101092940.89283-1-wuchiachih@gmail.com>
References: <20270101092940.89283-1-wuchiachih@gmail.com>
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

hfsplus_delete_inode() sets i_size to 0 and frees the blocks of the
inode, but it does not touch the page cache. This is fine as long as the
inode is evicted right after that. But if hfsplus_rename() has removed
an existing target and then fails, the dentry of the target stays, so
the inode is still reachable by its name. Its page cache still has
buffers which are mapped to the freed blocks. A later write to the file
goes to these blocks, which may be in use for something else by then.

It can also cause an endless loop in truncate() or when the file is
closed: the write through the old buffer does not call
hfsplus_get_block(), so phys_size stays 0, and cont_expand_zero() never
gets past the first page. If this happens in exit(), the task can not be
killed and the volume can not be unmounted.

Use truncate_setsize() to drop the page cache before the blocks are
freed.

The bug was found by fuzzing with Papora. Claude Opus 5.6, an AI
assistant, was used to analyze it and to write this fix and changelog.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Chiachih Wu <wuchiachih@gmail.com>
---
 fs/hfsplus/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
index a0d0167fb..95720be72 100644
--- a/fs/hfsplus/inode.c
+++ b/fs/hfsplus/inode.c
@@ -547,11 +547,11 @@ void hfsplus_delete_inode(struct inode *inode)
 	HFSPLUS_SB(sb)->file_count--;
 	if (S_ISREG(inode->i_mode)) {
 		if (!inode->i_nlink) {
-			inode->i_size = 0;
+			truncate_setsize(inode, 0);
 			hfsplus_file_truncate(inode);
 		}
 	} else if (S_ISLNK(inode->i_mode)) {
-		inode->i_size = 0;
+		truncate_setsize(inode, 0);
 		hfsplus_file_truncate(inode);
 	}
 	hfsplus_mark_mdb_dirty(sb);

base-commit: 2c73838e66db9c6fd50f85cda6d1b1fc26b7ae83
-- 
2.43.0

