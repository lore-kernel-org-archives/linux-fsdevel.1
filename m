Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588971;
	b=JiqoxYTj+9A0uypPxjf0hteMfnSKBOfgEkg3CQ560K3PMaY8alQ4KRsEmkuqvdp5KXGL
	 /RJm/AV4VB/+ht6y0nst0jRtkAyyvhzwu3MVNFdRWDzlAQZH5g0Y1SnQcZ04YZa385egL
	 Lo9IKxedo5XrzZ73NOBjXU+1fqIjZWLZgi1GhxGVD4IVgT81INjdfPduqWmKyL5jK4VMb
	 rHQnc/5OyzxSW4k+sb3Z1TxhNR8J1WIBvQ6X67pFE7Ptb9N0p7gTlAeu+TQBXiXLvygy8
	 Zlq7Ro+vtTHlZIhlRSY8vTSNqh5WVfy6hU1IiHWadNt+hO2Sk8QLq2SwDjd62DXvEvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
	b=amwLtH631hKrsIFeA0ycSDYDjUlbIjrI6jS0YW3bhWBRKv9t40MmwL9Tq39IEFAirf24
	 MajbzReyPlcGQkVUGAJF5q5OTK5Q5CZ/gBYW8GCG9pJMmVBzIc40SaPltWTPAAGeeKhLr
	 iB5H99xFeRBWUW2tczMzValG7edWSXJIzQWuPU2zoMk6xDbHgMUSksbF11iGEy4SLQoXI
	 AVmA8RgRMA7pNhGRR0IjRaqFUZIWG57z2QmG3yDfNzKydqfYx79QDd11guZNZO/7YOqJr
	 GXj+zeGTTIowhVyjWgqqkvm0sYhf9OL7sEH5lhDDW0GtO6EOzGKAclHFSp+1au4MTTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDU7qpJ7;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96C6606A32F
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96C6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDU7qpJ7
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b959916493so219048a91.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588970; x=1798193770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
        b=nDU7qpJ7QHJJEk7YCp3YBdFyFMs+KSk5VXwZ/AtXrvRT94qKodTOURuAykGM335Ei3
         4o0h1qxm/ouWUfaUId9/OzwxLMQD3e/Ru0xrcJRmOpKHBw/IEwT3TjLSFOxS7qTNuMOb
         uxrjZ+sIASbIbj/LT0owVCFN9e7DRUBCjBWHYT35H0AlMwfXSKRaZFa+NcgSAp4Er0qg
         NkFIY+fVqQwaG5vzYAmPJuBkBmz77Pzj+Kt58F8C9wHZ9uFCLqQs+O9AjIeNNz96auAA
         imjn5G3nHRoXTIgBg72Rx/xLMrMGFSB4I9ucGvIMlncu/hh81vYCj3d82J7GzHSvIBjT
         jU9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588970; x=1798193770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
        b=aPj0g9KPw5xGv4geheuqTMi1Asdcj6vwfgElNWmE0kGK0kD7buA+Lok7yuOHnHGq3Y
         ZSOEiqrp9+io1q2yLfiYnYqut7/mgY2xcjVtZI6Htmemwd++MPuUK1dYxtKycH71kqmp
         ofhPPNjLkGr77UVeVkjxBZbVsTobmBMljzdPU4nRE0TIpXXHLtseiFS3MwDC3tJatlM+
         pBJiJSWuFrhw9LWB+WGyo4AvSybuTyV7Jw4KC0tGwMzgdYdmgJ0CnPAttx0oVN8tZz3+
         jj5xEzPAtQBziijwNJ5kBaCfOKNVfJwqsJnLh6F1DJhL43BffIbUpPw0iMSHCOyKkNDw
         WhDw==
X-Forwarded-Encrypted: i=1; AL+hErHJAST4oMUQ/IriDXs5O03wHn80xGgxl84Vbw8iqMc3eGGoPyLaw/I89gAq/U9MgMZoxfN9BR+AGIk6KT8A@vger.kernel.org
X-Gm-Message-State: AB4q+uE1UgSDS6pye+NwK53gTu2zF0RVq7e157W51pqGJsdzv/o72R6H
	B/A3ZOZWFGSdPZBOnPN3bsIEsFKsRSfVW987lpKyUe9du+kX1Qt4jjJl
X-Gm-Gg: AZFdTZdihq5QmPR6QXGPO508vbRUHSTzYlsFJ1jJEh/JNXQtghQ6IuJf/bCN/Obi7ct
	i+cv7QG9wnvEUFN8xxt9rqON/KBjtvfkMprM968J50TZXiB8qFUVR63db2ukt+YfrURyV6m/FUU
	yckKXfzrlUk9LtI2Uxecl0DHTEZYIYKTx9W37z2W/lz34yMd2ASV/yUt0SNrbuwhqYuJnFJ04xd
	cySamYQ0fCRWtIypgigw+OKvr0C5MBqSpkHPLo2gYzfGLn6ZEqBXQGFWloyb2Cq8LzgObzGWnbP
	fgEsqsPZH5/lw4qbcF21LvnhEhdNCCGgikzRSaEK6/7SFR1mIYVGXL5bpikrnQqTiAL67MR62dB
	2vIdtYoJQd0/6EROlQLsZCVETb4SzSGM8/0X4MccqjxE9x2jAVPLv2amuIkfDxHFotRgbAiSIbS
	cYxPJyPqKq+HXDfZyOwkCZ5+YtKPXjC0wiMR/uzde9V8Ff289tXRbxgmoq03uv3H+Uy3fiKMmLN
	XcCafx5bTmLZAXKK9uV0U5AgLGU99nsLFfijZNBQ6IQcVno3jtG3BnpFsY31CpnJ9gmKI3F0j0p
	097bTT8E41uLvQT2qO8WzdyYltBdl78uZdGKXZ1RbboG3cw8jzTrONJ8RyD0LXcgoqzfem5/nJn
	TUFyODy2KsEpP7YI2pON/UjPUbVOah00pZN5WQnOsz8vbBpMVeSpdrf3/Xw==
X-Received: by 2002:a17:90b:4a50:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b96ffe48e7mr5939307a91.5.1797588970036;
        Fri, 18 Dec 2026 02:16:10 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:09 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 04/11] ext2: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:55 +0800
Message-ID: <20261218101202.241119-5-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

ext2 does direct I/O with iomap to the block device it is mounted on.
Report the alignment that needs with generic_fill_statx_dioalign(): the
DMA alignment of the device for memory, and its logical block size for
file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ext2/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ext2/inode.c b/fs/ext2/inode.c
index 9a5416fcd8ab..7db0d4f90837 100644
--- a/fs/ext2/inode.c
+++ b/fs/ext2/inode.c
@@ -1628,6 +1628,7 @@ int ext2_getattr(const struct mnt_idmap *idmap, const struct path *path,
 			STATX_ATTR_NODUMP);
 
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

