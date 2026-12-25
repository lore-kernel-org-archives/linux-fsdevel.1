Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234337;
	b=U2g6LueflOEfnVJMpXpnL1mSYU/KTf/N0JdbxDnq2gt78lX2lq8ogWSlNj/RhWW7AiY0
	 oyJZSMrw4YU4fXaJJsVsakhjd4VmMMI5e5yf2rrTAky3DuDX2lbQIlDtrL4uIF6WZHbi5
	 8vt2VzU9wmhd6nkuBlhKz8IUhOLwv6XPHoepACaQwLrPNFdAgL7rOkhHdvL6+PLeZJ3Aq
	 XVGUr+oAMUt6u/EYP3MTASykJDCmLTY6cCmRPNyzqHad2K+2KheujEOeg5Sl32HtFogXp
	 wuUy7BxC0aD6L0+IRhNqdKxTc9H/jT8iZu3NgyhxbNWb3AhuAH4gvJ0CwsQ7//cbSBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234337;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1rGEhrlrlpmaYLNmh+tTzg350IBcWnMWjB4LEsS6Xy4=;
	b=EF6WpRg3dDV29AcwD0GPMw+49hUhhUjY+oYVNkUuTiXCl1fGii3QK3e/i8LV2GJkUXdz
	 jer2Nj9GLiDeOT+lxagfoNYdDNJhG+vy6fl1YeOyofEz1TR0zZBhmYywuWUfy0xDZg5Rv
	 KP2TyctVA8lWyMSrjDMCHqly04SOcF8LmIVd2YL/CqOWv1wUjT16b70jCOlLI+eXJ8mtv
	 zp3TvYzd3tnw4IXrYog8C2XvRDugYYDL8ZYqpbksvInuusSGCbZBssjyYNcOl4PQLtczg
	 Wccx9JubosXvmtH00U/cCnZ/pgbuwXpkrBgZdM2PV0xbjCpR3xHL0yv0iwb4o1qsT4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="d/4Y0Q2S";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A932606A68C;
	Fri, 25 Dec 2026 21:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A932606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=d/4Y0Q2S
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id BB463C9336; Sat, 26 Dec 2026 06:32:15 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798234335;
	bh=73fSN2VoLnWwstZ84Bxw/KLHxw2TKKq4OfbpD04lnY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=d/4Y0Q2SLV8bTf7WZhha5a/QZTUUi/cT7j/U6Nqj0KBn4gjFLz5MjU5xr9IucpjzC
	 d8MDGBHZxGxoUdMdndtbofdEm7HRKjH/z/bdIqB4tZxm4RqTCOFCcMTJLlfA+ro+Wo
	 RHbWiGZl5QlIDgLQKDWJHwhsMSc2kgJd4b3+emgH/h/68iiFMB/MgQt8mlW1pvakN3
	 abQgg4hMSoxKTKnuzgnQh1tN9sgVKULfi55r0JBMBBENfYl4z64lX0rMfil2LtPXeP
	 xXX4GeaKYNHMCw/6/YOMJa1MzllWDeDP5KLN6Y+WlltnLabGeJX4IgpGbq8v17tALp
	 13aQezWKc1y4w==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Ali Ahmet Memis <ali@iusegentoo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v3 6/6] ufs: leave fs_clean of a 44bsd filesystem at 0 after an error
Message-ID: <20261226-ufs-suj-6-v3@snowrabbit.org>
Date: Sat, 26 Dec 2026 06:21:22 +0900
In-Reply-To: <20261226-ufs-suj-0-v3@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
	<20261223-ufs-suj-0-v2@snowrabbit.org>
	<20261226-ufs-suj-0-v3@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

ufs_error() and ufs_panic() set fs_clean to 0xff.  That is a Solaris
value.  The kernel and fsck of FreeBSD test fs_clean for 0, and those of
NetBSD test its lowest bit, so that they take it for clean.

Leave it at 0.  With an image whose fragments are marked free, removing
the files gives the error, and fs_clean is 0 then and after the unmount;
it was 255.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v3: in ufs_set_bad() of the second patch.  FreeBSD's fsck does it too.
v2: unchanged.

 fs/ufs/super.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index f56901777..3c8040dcd 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -277,11 +277,18 @@ static void ufs_set_bad(struct super_block *sb)
 {
 	struct ufs_sb_info *sbi = UFS_SB(sb);
 	struct ufs_super_block_first *usb1 = ubh_get_usb_first(sbi->s_uspi);
+	__s8 bad = UFS_FSBAD;
 
 	if (sb_rdonly(sb) || !sb_set_emergency_ro(sb))
 		return;
+	/*
+	 * FreeBSD and NetBSD have no such value.  Their kernels and fsck test
+	 * a bit or compare with 0, and would take UFS_FSBAD for clean.
+	 */
+	if ((sbi->s_flags & UFS_ST_MASK) == UFS_ST_44BSD)
+		bad = UFS_FSACTIVE;
 	spin_lock(&sbi->s_clean_lock);
-	usb1->fs_clean = UFS_FSBAD;
+	usb1->fs_clean = bad;
 	spin_unlock(&sbi->s_clean_lock);
 	ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
 }
-- 
2.54.0 (Apple Git-157)

