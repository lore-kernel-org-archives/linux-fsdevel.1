Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588979;
	b=sRGDvWLYmic4lUMBm4d4nFJ1lFvRbT3McjmElE3mt4P4E+8VGEsC7WuLBevJWV4f/0+V
	 1fJFY+lVqERckVzJmxzSImV1/YIrB6rAAEl+JLDPU1tz4LSkPAYg/FvzkoeNqeYDXO/m2
	 fzoTm92njhMhgPEAaWNHdv8utS74VaxKhzK5H5ZFl/yiup8/NpFHS+tohdt1zcg02uhs5
	 9sjq6UXsf92fWtdbn280zXC1yzEsz4lUOYY7o5Q9mInL4R69Hfx1dPt7eIfY5BiTE/KRJ
	 8RSB6m1siYWoHCnJCACEuRWNNhA6JYZDoJzCSOtnSSfBzmjEe/GRjUMiN35bXg8e7cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
	b=NLhLQCQBIJ3flv3CweiyCk1BzpIvTfwBtHUY0EErZUQzctDMqCqUxP4W5AU2Jp+zTTqV
	 g7303UpG/NG3L3fhY9yAfaK+cfPPoH1L+k+pPIDK5aTv49TmYT9y0GGzz2n21ZVH5qvt2
	 w6QPJr4OhGTFab/wzy+ChZVlD2NSkrtHCBwD8WOaIYoMI2/PoPr5IHPfZmFpw2EsLh6/Q
	 sNxME6W2n2gdLYa4m0kJ9vt5Ko1AQERPmLTHUzl46p/ZxtNDqyUwpTN9vwy8KHHWkwHxh
	 YZgryEV819L5VqPG5hI7Llh3jSffLYQrAjfIrXVY2bdKOyJOtHwXANs/yChkWM4hD5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bI99xfwK;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B2E606A332
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B2E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bI99xfwK
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b959916493so219061a91.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588979; x=1798193779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
        b=bI99xfwKQ2nxibsliKRx5h17qT7vESN9hPc/yTHWlKjw493KrEJOq5cKPBjEhDKLqG
         rgkW0YoHJZ5ETTSBvvvVYwVoB8HMEYqKdFfNee0Bp1Gtdsaz10/YAzDbmv8O6wi2M4qC
         gpj9cdjW0IFfBEMFr4oEixqTiymoERXvb8r9u8+d/FgexivgXi11NQdF5ULx/ZssRfsJ
         ncNox6eC4QoRA+Z2p6OypHQBkZKROCg00B7n/llRjO8IWKsTEKXc6TQZeZKioILIWATg
         V3Fz6HVLLT+G0OAL6vf++1lVXbnw6u+EqlS4CLTqyIoy8dQjeDXvkl7WT8uSysXqE6p3
         hlnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588979; x=1798193779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
        b=Mj/m6ko4Og5D4dSzoCpCO4p2WJbq6zrqzDGkWDeAiBuMY1QsnR53RNojeuszwvKigC
         /+hDE+z3QfLJ0t5tmnifbwstiDJtqWQ3eMnYha9HJoZ4s5FFRZGlF7+YEj+ITMuiTRVp
         bN+ZEKS8hNBUHk3IOMgoSfTRNBekdLXM0LpdpJGN6jE8d+TbQnDcnUXwL3ks01IGo/0d
         ZEhfqZz9pTHKlVlTIFerfGqIC8778kZhbg+pc7VCbbBX2gEAUNsledLs5nhtvkuPeZzW
         z/3J/B61YY7bj0sBTuljyXAr6hlfvSvqNWCgpB/DAdUabDMIR4eb96jx6YXSuqoRpfxL
         Qg3Q==
X-Forwarded-Encrypted: i=1; AL+hErFBTQhwNcBXceHsRJGm4MmY47t5+E6NSqv8dkXHU2QE6m14mwYHCr9DTKWZA1M/8DBh7H8mXzJntPVm3cef@vger.kernel.org
X-Gm-Message-State: AB4q+uELqOzSnVuQyh5znjuHvesRY3ylvr2HX4GDnhZNOSAchIZ6ThBN
	IPxKhie/pCCuKH25fIwIIaZOAQoKq+0VM++AirKTENXdKGcy+tXC8/nJDBDJ4v5D
X-Gm-Gg: AZFdTZcUgT3kyt6Jhe0Nyg52MMH8wMeATUFUffYGkR5M7Q0NKfoEpBc7HEcHAKJiR7E
	Yfx5W8wM2oIlSOqq+/mlnYnXI5KELTR68APzyT7X6Z/SbhDblesPJvKUDwtpz9NKkcaOCFk9MhV
	mHV8s7N5t6vSYo7Xnqrg1lUqswzpjkut3hjf6UH03nN2r9IpjbaXYENfCyCpRq61nzcOQOAaVAL
	ogf6k5BqPBCLzwkUd6kIgJCzJa2moET5I6/AthBjCh3QYWWHG/FNEuUFSLvb3X65S/4ap3JD+wX
	dQrYe60vir2MdXNBivSYdgDGpsRN+SSAtTck4BHULZszi8+PIRBpyZXAzaDT4XaVxabK9L/fs12
	Oh6MFvYPxRZyQFB8tjE28DuWAMexY4Szixm/QnjFDQe19LABq4Yw2xxdzTAaAiQy8kCZE9mrqa7
	m8LDkd/TR2xUgnoXASysC8BHHybX7F/aL6Bt+q/V/WgchU2bxeTdZVggjwDEtg4N8Ukeqx5VFUE
	dHJ6q46WCcToof5TdtW2tA+MgAeEDh+2W1TVel0djyvQHNNTcecw2WIoO2zvueUcJRP4yG7jiF1
	bgbxWVgb7I48zNVLx1TtxZJIU/cTLTNmY7zmjkdXNCrrc92ofyxtJ+iSX7ARX2OswElodC7NwbC
	b7Em2QCx4Ns0PbbPQBb+uw4woUuMahuNA21K+
X-Received: by 2002:a17:90b:1642:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b96f197969mr6556722a91.0.1797588978835;
        Fri, 18 Dec 2026 02:16:18 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:18 -0800 (PST)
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
Subject: [PATCH 05/11] fat: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:56 +0800
Message-ID: <20261218101202.241119-6-zwwe1f@gmail.com>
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

fat does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Report the alignment that needs with
generic_fill_statx_dioalign(): the logical block size of the device, for
memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/fat/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/fat/file.c b/fs/fat/file.c
index 70583e791bdc..24d49991f04d 100644
--- a/fs/fat/file.c
+++ b/fs/fat/file.c
@@ -470,6 +470,7 @@ int fat_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	struct msdos_sb_info *sbi = MSDOS_SB(inode->i_sb);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	stat->blksize = sbi->cluster_size;
 
 	if (sbi->options.nfs == FAT_NFS_NOSTALE_RO) {
-- 
2.53.0

