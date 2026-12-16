Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418338;
	b=W8EwOIHLJWceiJz7nQOrnHcj4oHIAJQiMvDOvPJYJDmHQbGG1r8TpfzdLxDhEWVAVCp0
	 kvxN2vV9Dc1jEnoRVRjyOjeiBS8DpXYzQIrrKI+M0jitDdHr9N7LO77JA+ZEIFE2tzSrc
	 5b6t9wsc2IKianDwGy11bAo2yMtRQEDa5FyJk1Pho8cYUQQ/cvWGnrBoy0e2xwKE0LGgf
	 z5v9RrcQM+mWjj7wfC2xCdQzp0rSn5jtXk+KuOvqSxuT2/f1DGOc8M6Vcc94NI3MBQYXq
	 jifes0xQYf2my6tB19vUxnqalJ0goJjYfHnQkVrsxgkbyrXotP1tqXN75ZEZTG9uAJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
	b=h7uZzovASWHjGw5CTwjmqQaX7Tabq9lqsg7R2uV1vBCPjARFQQc1oc/hUBfSrkFRCFQ9
	 XoQsSd6J8vMf+bf9eR2Xy3siyE7jD5spy9NsA2KhEVmFtVM8VdzPe9iN93tdGv6a9J5F/
	 z8fkQGZ+PVbuUTEtGC1ePe3Tt1AeIV8WITuhIUVQNaONlEm9iqCjNxXXDJa3dr4EfiXJt
	 KUvbHf3m6JQG1yYN66TiXkSORTiAbC/4O1Q4X6IlYCU6YYwHj57Fhwzu6dzxtj5XpjYgV
	 o3ly5C+N65j5HZOIPIqbZ9vNNCoB8fSr6J6p+6Ia6tUDewoG85mdjAvzvtGg76Je/uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="iBNy6Ti/";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A23C606A681
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 10:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A23C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iBNy6Ti/
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso874018a91.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 02:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418338; x=1798023138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
        b=iBNy6Ti/prp+We26ZrOm+MG2WuFpRk9eaRtlECqokXq7WQHoNcWu3hfezW7zHkXaCD
         2cyFu99uRo6Xx34gG+9in3raPFm0pakHxrxBszkt9K0kLm6/BqnAVjR7BugSyBJ/bje9
         bVFwPqWr8aTa+2fR9wm29VvfgvJjWw2/HkF1ayJ4/t7lrY42b34o8/BKft/+lcf5213i
         ShDeXp9P+6mMuFi88le3AfcELE7yXueSdYFZgqtEj/mlg6OYq0fKJxxYyHONv0NkZ7kt
         Yka+7Qf/VplTvpkmfTZpHsN0sHjMtTNyo+CA3dkVKbxjxNISipkJBZ1ejqO9kMsXsRsf
         r0lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418338; x=1798023138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
        b=Ab2n0o7FxigABahEuwi/LOI8pFN/1S6ZjLYDB1ddOs5tzc3Ol+62jjKszN9m+vR70/
         ACYNCfJfJswsauC6gpvjDcsqlsKFi161E4Ybm1cg23Rc4wjyn7PiaattW25fi58kLCIt
         kn2Sl+rb1tqnPz5ahZvgnT5PhVJojg3ZxchxSCpMQIeBlICQzCtmcQYqeO1uZhG20MLg
         D2ZJH/yi4YCVK/K/Odr/io9wIPczIdoc43Dmxd+vUbY22fvfad+/uh0D9FI1PvgIirqE
         wIiW1T2qSghuPIbcNt8gEmVuTJHcPgrhsEzM8OJidUlNOkbRQq8bFZCybtuVglEIKHWy
         muWg==
X-Forwarded-Encrypted: i=1; AL+hErFgiuRjbpd5w0ylqNQRktvwHmtO/AXWJpW7+GtrmtbjTTsSrxnGu6bEyLQqXDdIl++cLhMOxfj6xV/e9HjB@vger.kernel.org
X-Gm-Message-State: AB4q+uGB825tav3o92rGfDo8ez08xej0lxZiISB9aNSMA1i4Z+XTn1VO
	s7RmlEceACMN8pgzT/ykXfvMgEJOUPOqSaD2gVy5CDLaCxZ0jSLY1WSHzoRfOR49qU0=
X-Gm-Gg: AZFdTZd8T28dfcZHZxjrZHZKoJUHI4FZ8UkJpUfoK+pVTW6z6OxrIuQdoi/J85S0UTg
	kgSz+Ffgnmm/dPHssdIcMFJEu08BX1cPYRPzdZvM7YMb+lmnFMxu5UnPpL2TZbuVVcsrhK6GsfQ
	DDmhtHmqDXV9vLmskyPbJbtViNarfY1noIn9RvisRpLPQkSWDzgAP1YDWpg0wsbJHzlSEiYHAth
	dfJQBcS4eZJ1iIdTPjxpBhYw1zkvPsCWKqHB8er48x6csE9IT72NFl0kbOlVkRoOqd/c9+2trjw
	RTiDBhZ3dr61mjqTjAN8d4iBA2MS2jX/r/E4gr95imWvnx4J5uL/yVUY1ULu/u6CBGIQ13BavnP
	6mEf/YHcxmQephV/BsixMW/Pa+6ai0D/p1Am+2zOGp+oclRh9O48PDxNkzyND+LRc47fnvtDKgZ
	8733LvnpsLlZXPbgHAD6t/qk3FrTuMYWzwbpeiu3uyELVTOHvMDXgOhbEehjLrDMqc9Lt5/AL0Q
	a1e/OXLD+LsBolS6NUKh5panBHszFqTkBmD+ZmeYDB6+Y5w7abrPvy7a8wNgE5a5ZvVNyp3Eix2
	Db5kJ/TKamaSdTGa7sBTM5CYZBfaa8JxL56nylSP2bhwfE9vWNya+VEbiN90g/pdxlAeTIOQJu+
	eJiSa1jicMbhWd7lpsGSvHe21d3FPMljuVIwO
X-Received: by 2002:a17:90b:2749:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b946181500mr1936903a91.34.1797418337814;
        Wed, 16 Dec 2026 02:52:17 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:17 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/5] ext4: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:34 -0700
Message-ID: <20261216105146.1375614-3-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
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

Return the inode project ID for STATX_PROJID when the filesystem has
the project feature, and report the PROJINHERIT inode flag as
STATX_ATTR_PROJINHERIT.

Without the project feature every inode has the default project ID 0,
which cannot be changed, so STATX_PROJID is not returned in that case.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/inode.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 10cd85d4c7..2461a901d7 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7218,6 +7218,12 @@ int ext4_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->btime.tv_nsec = ei->i_crtime.tv_nsec;
 	}
 
+	if ((request_mask & STATX_PROJID) &&
+	    ext4_has_feature_project(inode->i_sb)) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = ei->i_projid;
+	}
+
 	/* Return the DIO alignment restrictions if requested. */
 	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
 		u32 dio_align = ext4_dio_alignment(inode);
@@ -7258,12 +7264,15 @@ int ext4_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->attributes |= STATX_ATTR_IMMUTABLE;
 	if (flags & EXT4_NODUMP_FL)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (flags & EXT4_PROJINHERIT_FL)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_APPEND |
 				  STATX_ATTR_COMPRESSED |
 				  STATX_ATTR_ENCRYPTED |
 				  STATX_ATTR_IMMUTABLE |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
 	return 0;
-- 
2.43.0

