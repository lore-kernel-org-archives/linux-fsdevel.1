Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588963;
	b=1WNodTbqyTdo+1Vkh/qP4CSYFK30UOMYD9YgTPLfkIF2b8UL4obljz3TS8Gmv1oRTDMO
	 l9JE2F79MgVmlxxIEDq/aeC56AQv6yP4LvkEtbJfqZLRKjfdKd1rWU05qvlNOpT0hpXn4
	 0+Ds5YRdaRJMND4SBPXsosSAxpleYkPFSYHqhxTdHnbVQa7uI0NiPFWoykOFEj0sehoX9
	 G1xJcz6AQ3JQLsDikFPj5stWoxiy4h8/vVDL8Sdpi7iU/MQdNxDZXlBtoLJoc9g7gkRJA
	 Y4ggsYPMSd39hibB2idIH/lzYi4J2aV6nJDSoza096CLvjS0YOX8B+ePvE4Ukt4QSlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
	b=eSP9h1A/CL5cVByJlOiUG1Hq+pSFbVmFgtOh8jPG2xe6WAoce1W6+AmS9QiKdmzn7ICp
	 9GS2PQ0PA66Gs3ftpqsMZijgsmaLaavP5vrX3VKeIle+EbD92/8MGaFpKCLaEbjAqWWKO
	 Lg1g0BljffSykqi9IZjF3LeNSb6SFzaibnb09d991vfeFbuBK2BXmP8n0SeErqHw8Jc4O
	 IgaRuaw0zoRk2nRHdfk9MNMWt8NO2MUf9YCJ0vaXQHM2UJQYUlnn/UgVQKgp5BqgyZEHA
	 fmQSFNEGL6NreeoDoCIMibZa5FqfJJyKVcs8KbSIKKDtrmeutMIxmgdjUhz0aJ+ny8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wjwxoyft;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B65E606A32F
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B65E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wjwxoyft
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f45de3b78eso3718675ad.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588963; x=1798193763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
        b=Wjwxoyft3+MIXFjFEL3xJNLQZbBSWh11445ZnqdfBVIuetOVRignIPrvMGTFhsEAa/
         x6j/LjevDIPyCL8Ciex+DyMjCrActfdEvUWiQhBX/QvhmuLt6qNJc8umVF9gc2YtLzgh
         jKFnLrVGD/3mPF4FfPb1syZpB32O8yYgaGkYCbVT8b+wJuSXZisNo2hDk3LvGkDn+CCC
         Ohzw8r3xm0L4MS62aEz+9QzMYJt3G0fgUK/57HiF9x10PTxsl9GkeTkE4eyRMqLu+QoQ
         0BnHVzyZvN6B9rEeAHNi9CMgXPY/x+YPDPwWGYgjnn4dmMog5xuTkxmvcThD9M6QiFAv
         qiFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588963; x=1798193763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
        b=2MGAo/Nhi+ur15JVRkzO0128zpKbYaip7Z5vCCjlfGU0KSJ02ERNY1Twz9wqPoEDVr
         Lxc1Bg48VcHFWlWB4yzWnb1sa4ZF2ZSKA6cvyaj7c7hbNivKFBnpRNSMRXb2PYSEaTQa
         C+kNWWPFppjfHpVy8hxanODj3yh2eAv+v76WF2KhdDFK7UI1jeTwReCMbLfYO7GIi2aA
         Mf/nRXrIK0kPkFII3fczbu3V06fY75NpDX4HFX1FtexLCKhPev7V+nm/QHnUEzbT7Pth
         f2O05M0rZ8dImunLNcYX6W6cK4Iy5MsxYCDcWOUon+VGyVz+D1yCBjYNQPjpRaaSRoir
         XvyA==
X-Forwarded-Encrypted: i=1; AL+hErFGH9KMrlQL8g0PsgxUsM3kcwgO0KsxziiRJJSUz+PvVdtRjeEExua2yb8+CAkWzL4Je8y4m+GGHx7LYEnP@vger.kernel.org
X-Gm-Message-State: AB4q+uH5uP5ubvi+4yqDWx6+83lZTRvZGJSxhhQjjkyK9iL5Dx2bXsDo
	W1PqE3rZEqY7FXh1OJ1IirrZHMq/hS1fFPhC94l27GB6pOK7g9bcgVRC
X-Gm-Gg: AZFdTZd+EVcAdo+CrevBlsTrvEWsi5XxK076s1txkzrerb0DuXik3vZw5yYVIhrqn09
	u/DOauDjdL3jozvrjst9Mi3ygzo+clqqHaC93tHc5BLQULG08FrMW2p/BP0zbyMTr6Pyh98lNTH
	Ado0IA2WFze9wv4C7w7pKdPhTu30jxm6ERtAHi8WXDTNoseU9HZm5azWt3CHMvCzmhatJSdn/Ol
	ecODanYrouplr5rKCRLMEBqEXNCN0D5Ex/IpiL8cOVwxum+gEYpa2AGWqA3tWk7W58aVGcMvh++
	auDsK12sKlHTM36qOjd106kcLW0VP+kNxYGFMAT0dj1JZDFmqoEqLXRzS726RZ44qLu4CQLM6WP
	kFk+cdZPl5Dy18lhlg4zWWl7Eatf6XSmNrhfl3/flF35nNSqDLjSsXlULDDOJKI+ps57JvB7byz
	bPYB+QizPPJ+UNUpN4EAts9/iVqe+QSr+QmRDuDMOgSVPo7fayOA/AwJdd3960Le+OZhTtFCMUT
	1G/F7wFr4+Wpr+sk70KD9KHRBwn0VECDWPM37xUe92Awsg0cqahlL4Bh3KmE8Xfoxc37XNJO36W
	QRLooOvZbr3dPv1/ly8SP5Zra5QPt5K6zgjsMIbFR/Mnddm7Sj79OpFk0tPHcLEYEnsuJ/jWWEv
	zt0dHNcyI6ynOqGrHhkWtuG1D3kwHEt+WPljE
X-Received: by 2002:a17:90b:3b45:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b96f5b0d0amr6806287a91.2.1797588962879;
        Fri, 18 Dec 2026 02:16:02 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:02 -0800 (PST)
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
Subject: [PATCH 03/11] exfat: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:54 +0800
Message-ID: <20261218101202.241119-4-zwwe1f@gmail.com>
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

exfat does direct I/O with iomap to the block device it is mounted on.
Report the alignment that needs with generic_fill_statx_dioalign(): the
DMA alignment of the device for memory, and its logical block size for
file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/exfat/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 435bbef288b8..cc6baba4fc2f 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -388,6 +388,7 @@ int exfat_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->btime.tv_sec = ei->i_crtime.tv_sec;
 	stat->btime.tv_nsec = ei->i_crtime.tv_nsec;
 	stat->blksize = EXFAT_SB(inode->i_sb)->cluster_size;
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

