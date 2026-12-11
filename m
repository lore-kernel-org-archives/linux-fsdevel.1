Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998958;
	b=4+sleFru7ono194HtNyb8bWWv8OVo6V+UOjn4XDffHx4gHEsLvxNcq+c2NZcAFXYe14J
	 Qgl8Yijf2A1Dlc8CozzCB4A+o+ChX0nTlN+z7o9Uo4TXshpu7McIwtOiWRX8QpI4gB5o5
	 sM/wxy4UEcij+SV5Cedr1+XUkXZ5UTzc5Ozmru+YLfiiWQY9VeBpGVJ46DkIUvkYqocla
	 a22XV0lP6F6AexOEAuODYRycxol38zVOc8e+KTBgYH3iWQcOOR+sT1kQzzVQp3WM4jE5i
	 qts5Po60d6hNr4ibgHzsW1GKzMmlFvYkdoE1ByMeCAnp4d/gT3PeDBsZrOu91xe0vwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wC4iUfHiWXfPnGRpZpgSptYfBeXUQzpiMc0xlvSh4ws=;
	b=JAyjJt08HJA0uoa/hOYOgB+DVjGFSEJcyjLirgyGIPjDTmZ5s9YzovqaNGjDOu/z32Pn
	 1UyXLFFkQLywxtJuMZoeSniz8mC+xpvu1hNpyWcy7ZuzR1aIjB10n1VYl7JatPLmoz3DZ
	 XqtvxQ8ZCYR+sETe8CbWdiGbv7CZ/BRIraAZn7iQGNFAE3tCrFOwyaYxGrWD118u72Zlj
	 UFB9qY8SlPFL+XaPjvP4n74tYKzbvxE04PCrlxXplLNL+8oVb5WSBepsPBta2MtM6o67M
	 7HF9/w52YROhM/YeNicRLfdVzUbOjRnBPUgvPcTP783Dx0TlLtMG67H+J6oohXevUsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeD51C+I;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43282606A330
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 14:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43282606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeD51C+I
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so946946c88.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 06:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998956; x=1797603756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wC4iUfHiWXfPnGRpZpgSptYfBeXUQzpiMc0xlvSh4ws=;
        b=TeD51C+IHb+s3/3Zt2C8Pgs1rOnvUC5hDP9gJHuzks2yV5xqUYsQkO3zBHWXHcpL0S
         +j03a3NwUYroFqGT61XzJzSSyMn7Ylw03zPn7HJQiQnrOPVQUbrhXn/cRopCFkiO82wX
         vonOYXoQSNdlMeCo6CoRgaUPsKAytwv9GZldUJnpE52zN8LNZxkPCWhJyGBN1P2bOieM
         C7v/fEr/atFEcG/uff4lJTAEU/HLtyZmXIQoZ+MdQPpMlK/PovLzTNuKNuNi7x70sOMg
         hLQUKsz43rDJBJ5ruCI+MZGeS07hWQctvag+4eAotNinFI/wurf/3kkC5Iz/vPxlUizc
         nrYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998956; x=1797603756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wC4iUfHiWXfPnGRpZpgSptYfBeXUQzpiMc0xlvSh4ws=;
        b=iEIxeWJPTmOns+9NS65+TijjazwJRkGk+0+ewXvMJw5nnK5p4zhUQvvNlEvP0gjoAm
         uPxiEPkRbttNaDOAzXp0SUUtxpmSTHNnF4id91xd+WuOZRvZ0dX2EK60YJmOOZjE+P7d
         gXutw0lDf55NNgC6K4MuEvwvgQcnR/L0nM5ztqTp9VyeLLfegvsHrxbrdUvdz9KB2Fb4
         UsMtBhYc70J2dvYaeQ7SGS56rcjPUFVn/FME4ow2t0JfgtXIbm0/RYjWlgBgbFfyKHf0
         Z7pUKmcLbTIF1whcyymWO1esqzF/AcEx3v02V2mDXx3cyC4RjIYO0PX5tHMEKiu/eK/G
         71xQ==
X-Forwarded-Encrypted: i=1; AL+hErGe5B93VBnXtCixjHsU2MCG0pwiT0DQkOuV4sp1B4DHIjKDcDcFdBrdSMf2d3vsxed6SB0KBSFn156KSCu5@vger.kernel.org
X-Gm-Message-State: APuU4Z/8lw3XhVOPsW1v+h8CzrmXDcRB2N4lib92bD0uBQ7uXKh8uSbh
	8+uxSyo4NqBq/xNBjtXf5CVq9XC78W2caGw2t8leoivStQONJs8aQ+ur
X-Gm-Gg: AZFdTZe6EDMaLwEwl+73lXVYgcCsg+61eZoHDIQyjjg1/zPRKOH3a9Q6KUc8j63P2vh
	Z5pAV6MvEafHyFu/OBk6w7Lv8n5vtclXT8BHXp+u2PCBvIvteR6c/itCi5OQ1ROGova9xXxPRFK
	2tbgC0JScx7QG4f7QOKKnMo1BP18+OvicovOqVHxZ7mTIsU9Dnmag9PcWtr/BZH7Z2Hfx20iozH
	plLFIsFvtUKYFZLYn9viKFBr6bgLPaC9s7F7l3ozTQpGZc/1HG/iJ5m2NvHz6mrvTidy7zHfblw
	1Sw3XzoTDsf81IjU82NE73zdtRTjqgSxBG99+Wl0aduT/ERSwXui9axootpebzFOAIuT2ltlJTW
	7SsE630N0UehsPfXWQmGb6Ho+3Uy7DNekPXMBaZ96GRdi4TJsQhJIJB+LGeyK2m82n3FgU4qeOl
	06/Y9MJ1VOpiHYXsPbJv53eaap1nZJt0+oClW14mgt/wF6uhBFBM+0woNsr7ebzs6cuy97Gt186
	g0GvtpgfLW2WNNk2kuCG2V2TJyhuRZUZzVIZRnNn38g8Nizqai0eiVM4M5g19gqlne8lDypWRGE
	/J91sN9+J3TD7KCOTtqp/3y1SrJmImpATt32DgxgJp+PtoxffSDJ+p3CNtjh5bWdNyNNDO3FJBT
	aDhUxx6lXHu8mpMKUQfj+tyQ=
X-Received: by 2002:a05:701a:cc91:20b0:1b6:137f:e2d3 with SMTP id a92af1059eb24-1b614e0f49dmr2326194c88.41.1796998956320;
        Fri, 11 Dec 2026 06:22:36 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c276c1sm6235615c88.9.2026.12.11.06.22.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:22:36 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: reload the extent inode array after retaking extent_lock
Date: Fri, 11 Dec 2026 11:22:32 -0300
Message-Id: <20261211142232.51609-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

map_extent_mft_record() reads base_ni->ext.extent_ntfs_inos into
extent_nis under extent_lock, drops the lock to allocate and map a new
extent inode, and then retakes the lock to check whether another task
attached the same extent in the meantime. That check still walks the
extent_nis pointer read before the lock was dropped, up to the current
nr_extents.

If another task attached extents in between, the array may have been
reallocated and the old one freed with kvfree(), or it may not have
existed at all when nr_extents was 0, so the loop reads freed memory or
dereferences NULL.

Reload the array pointer after retaking the lock.

Found by code review; build-tested only, not runtime-tested.

Fixes: 115380f9a2f9 ("ntfs: update mft operations")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---

Notes:
    Found and fixed with the help of an AI assistant; I reviewed the analysis, the reproducer and the fix.

 fs/ntfs/mft.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index d2852fc68838c..6721e107e7efb 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -350,6 +350,8 @@ struct mft_record *map_extent_mft_record(struct ntfs_inode *base_ni, u64 mref,
 	}
 
 	mutex_lock(&base_ni->extent_lock);
+	/* The array may have been (re)allocated while the lock was dropped. */
+	extent_nis = base_ni->ext.extent_ntfs_inos;
 	for (i = 0; i < base_ni->nr_extents; i++) {
 		if (mft_no == extent_nis[i]->mft_no) {
 			mutex_unlock(&base_ni->extent_lock);
-- 
2.39.5 (Apple Git-154)

