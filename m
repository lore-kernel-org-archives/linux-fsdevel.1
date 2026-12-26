Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798268011;
	b=j/HMEsUR3urqM8zzD2KaMIuzhDgWNHG2MzGeBNhYpjW5PA6oinKaHoNNmTss/ZaztsVJ
	 0jMksGCXrk4TFjq22TG4jB0dnCKSdidcgz8Sfr/guETevHMkluQmJ/YiNfiUk4iZhSemU
	 iyMMXDnWoFy5ZOFUJJyqYjPgPHJWXDxqh8+UPe3+EfKldsYoLIhKgsQ/b6Dh75atX4R+M
	 kE/NLe4QMVOCBjGRWf3vO2Eqp3zWkerLQzyKZqtObitIaRSu2qspLYeHx2TzTQl5+Ez83
	 zeSRflQ8/JMfEidLGwqYRciVF9QrE0qTS0X9pG8LuX8ayvydu65AWV/daKxCKbl6/bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798268011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nKFPbSHrBIW7dd99blASAlYsVvOXQBLWjdGcwkUFkQw=;
	b=YMfD+FrvuBHIhGkqOXeySwV7f59V3qZHT7Lsq9aP0DH6wP1xBzzKfDE7TYkKmM+Gr92b
	 6wUrTUavYRA0f0uvmv68bcspOpzsWk0eb7YNWXcoL/4HuWmez68CqUArKkBoA2gqthZtF
	 Fp6CmTSbqd3f40LlEGcPWfNRwjCOc8gYSfkDVnpGhcL5IdtyemfZpJ6l2+alj2KEmv267
	 tIqMhCaiuzB5PffDFU9h5c7zYYesYKH1Ii4UnYFMFBRRbzB5Rx2hlPxGlTNXyxZU7kDXG
	 BBx9jkXtmG1nZvBr6PJNLI0vLUCz/G+tU9J3+KKudyBGo3kKnmMqi8h/dgdchkMUhbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P+RGf/vb";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7A1606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 06:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B7A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+RGf/vb
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so5044008eec.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 22:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798268009; x=1798872809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nKFPbSHrBIW7dd99blASAlYsVvOXQBLWjdGcwkUFkQw=;
        b=P+RGf/vbyFU3REeZdf4LOZ5UFbtqtb8ba8O/J0d2YTNXQWxj/v6t5p3PyR5TpundSu
         48258ONfOBr0yKNbmJhBeqadCXgZI9/tstJEBiNhHHDeburxS8MYTx3VAGctECLpXxgs
         F78Uw9qJlp3rmRDJfSObc8xAEmwRlaWxmKPxXU53qXzbLsZzB9KIqyk+aXHa8HXUBtfF
         J9fnggIVSu173jcR3kuBgYTB8vQe8qM/Nq9jjmNcCHg/c4Va6FpKpzRWj1kEavuv+cf+
         Otf9J4h46X53+ipECyOW/b1QXLPf/P4eNXt22pq6Ad821Jrl1pMn0T1T53M4GwIwdC3W
         ZkRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798268009; x=1798872809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKFPbSHrBIW7dd99blASAlYsVvOXQBLWjdGcwkUFkQw=;
        b=O+Sk+rae+PTtyaIXCyP5EMJWuXi1TyZrsUaGic5GjUPx4bofVImc8errNSqW38bPSP
         n81zeOfsOZnO+3+78cioHBtpNxQwEk1pyCFBy/JBX45qQwCqo54wbSphbhfvW+W+40cb
         Yr97rhopnUqjWdq+PxHq2SR1WcnMiU2K7QNsTQpjBYONj6mzg4wFU/JJ5+vrbwX0E93y
         DRIkou0c8JTEGIsJNtoat301mjix/ed+UDeniuZmWi4/o+yXacN7BxcHy6Q/ZVL+XKTX
         XL3eC5RNvdudjuJmWTJ8+PDyIjPdawqtygVV42B4V0DzePR48DxzpbhL91Cv8zQgTybb
         1JCQ==
X-Forwarded-Encrypted: i=1; AL+hErHylkICwZIOv+9GiJ1iE0AqXW1Dr6nYHG9PeB798QzLX/3oGuY4aEfct59DpOIgB3edDh9jb85S04LD7Lm5@vger.kernel.org
X-Gm-Message-State: AB4q+uHZIEFNz7i1/F7LJl8mPI8M+W8P8onHM+ifmSRMK/PBhwu28JR9
	sKvuPeS8GiDYyZpjnQsUmFkW2fWXWYyJa0FRFx3Y0JdgKggqq+JpVbaK
X-Gm-Gg: AZFdTZeB98dEPoJFs1LzrJ3AXTmS5w4SUq0TjxZOfctG/7qtccfXRLnIURT1LQLHcPe
	DM1pyD1fnLCioXi/78jkBoJ2/MNVRwBMUOgecp7nI7Z3VXYheFBjyOumKf3e9h4LNl7G9G/ChP9
	QQFutChVTmmK+cTI94FaniOxMq/Xkn2QbWGQSejooRAcrKzcwhqRe/OYUyFzAORe5zWaDkCD9Z2
	9ib+Wc9WwwcZzIwbRHL5OGjlTgcr7MBbvUCoCSs1RuFa3+zJuwBfJ8+ZRfiOch4/JV5BqIkQqa6
	MhJQxBzjZrgEmHYpJWWKAJ+7A9UQ//vylnp0OepaNw3Rctjr9WJonSbWUsL2TToT0gdchqBKxou
	Mbi8gap3JEBHU/0LLMuiB/FsNjQ0h5+GBb8umDrLw87R68fGjmb8RarUHYzUEK2lE7dyy/sq6OP
	LxvbZCJr6FcEuv3TNSMINK3IqgRY1+SQCiTcNKgnQSffJdejx4Iddi6eBg4RWcXfKMRddXxN6X0
	4/br1vvA3+9HJJRcNHG8yKhtOoOYh+3myEYQsTzNAMV0lmeKYDdcoKng+7ulDFsvTvnQdAk3Ipq
	HZA3VSslPIAqK1aHtuuwoAMdKPJ2qBf35MODN2usmTuEsX/8dlojectne4yGDnk+aIfxkE2QRBU
	qPx/qd9OJsZY=
X-Received: by 2002:a05:7301:9c87:b0:38a:bd7d:df06 with SMTP id 5a478bee46e88-38b2791031emr21758822eec.17.1798268009335;
        Fri, 25 Dec 2026 22:53:29 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm44796842eec.15.2026.12.25.22.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:53:29 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] exfat: skip same-block stream lookups in exfat_readdir()
Date: Sat, 26 Dec 2026 06:53:25 +0000
Message-ID: <20261226065325.379610-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Commit 6b151eb5df78 ("exfat: code cleanup for exfat_readdir()")
stopped reading valid_size from the stream entry. After extracting
the name, exfat_readdir() still looks up the stream entry only to
drop the buffer without using its contents.

When the two entries share a block, the file entry lookup has
already checked the cluster bitmap and read that block. Skip the
redundant location lookup and buffer acquisition in this case.

Keep the lookup when the stream entry starts a block. This preserves
the bitmap check when crossing a cluster boundary and the readahead
at page boundaries. The entry set validation is unchanged.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU with lockdep, using 512-byte to 4 KiB
sectors and 512-byte to 32 KiB clusters. Checked getdents64() names,
types and offsets, including seeks around block and cluster boundaries.

With temporary instrumentation, one scan of 512 short names on a
volume with 512-byte sectors and 4 KiB clusters made 32 calls to
exfat_get_dentry() for stream entries instead of 514 (including two
retries at buffer boundaries). The eight readahead calls targeted
the same sectors. These are helper calls, not physical I/O counts.

 fs/exfat/dir.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/fs/exfat/dir.c b/fs/exfat/dir.c
index 46514b13be..1c9d9ce982 100644
--- a/fs/exfat/dir.c
+++ b/fs/exfat/dir.c
@@ -140,12 +140,15 @@ static int exfat_readdir(struct inode *inode, loff_t *cpos, struct exfat_dir_ent
 				dir_entry->namebuf.lfnbuf_len);
 			brelse(bh);
 
-			ep = exfat_get_dentry(sb, &clu, i + 1, &bh);
-			if (!ep)
-				return -EIO;
+			/* Keep the location check and readahead at block boundaries. */
+			if (!exfat_block_offset(sb, exfat_dentries_to_bytes(i + 1))) {
+				if (!exfat_get_dentry(sb, &clu, i + 1, &bh))
+					return -EIO;
+				brelse(bh);
+			}
+
 			dir_entry->entry = i;
 			dir_entry->dir = clu;
-			brelse(bh);
 
 			ei->hint_bmap.off = exfat_dentries_to_cluster(sbi, dentry);
 			ei->hint_bmap.clu = clu.dir;
