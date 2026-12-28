Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458175;
	b=cZgfTyROt34J8aa7BePtWtV/RMlgHntvbXuZnqGQ2hr2bRWYWmXxz19e8rl4mI00zGjZ
	 dIPWWXF9I8ZLvz6/juBBZ5dexwMSr3q8uRrsDi9lI9VIy6EOSbQOu6iXhcerxnfIavfSQ
	 3SIRVpsK/K0ffA4cc9O8li7LuKOUU/AewZ64puUjwoPyVorIcCnh0IDntMBbClaFecq2q
	 38U8xRo6PRKF3qUN5BevwGV+F8+IFlHcsLNdFJebofYct2Fg5xxmMJXgKDFWx233LnQox
	 ztdshk/9da9JtuLGfYxT2rb0Fx9IZGXGIHclFWjckgX/MsLo9N/f8eZNFzdlUOuWp9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458175;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FjtjVaJBWtjYxGgVgX5jSYQjo7t18rfKtK52ROYYowg=;
	b=yOHv9KvResR/FmBdwrVq4dYHp5psnMOK9HyyvxFEKIPbVgaw9Z/qkHsENa1Jdyrns8hw
	 4c0ifZtjbnlKbsOWrZw2Ig8whL6WFIQVaONLuN7tdD9+f9A53Y1UXOEuxGjOflMbSao6t
	 OUWuv+l+9vSYA7h3goiWFPBdo5V29SSn0dsGmXJa2nxwhIMiSllfDEJRRH09+jzKUM1q+
	 bKTO4slt22vc6RcmSz1rYR3WXVmCwyKiu4IWUcOrxxCe+xniObyGBoXd0JgBHfGoJ82cM
	 X3D8Y/46ziwjidWCxk5ljdoBujKIXM1Qhfuy93jmoIMlqMIdfqsLCElkqTUj+/yaYDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=QWSr8Thd;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D034606A692;
	Mon, 28 Dec 2026 11:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D034606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=QWSr8Thd
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 5B2FDC92FC; Mon, 28 Dec 2026 20:42:54 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798458174;
	bh=GAokVevfVwtceZ6PvP85tPwhQ/eJzSWjGFSi3qvObV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QWSr8ThdCUaPc3yMmqSNuFto4r/XAObRkRwT+uWWLd66uDRhhJ90IrfAWRGE/l4es
	 vacIget7gsoY+zAsJVa9oO8dPCqOVPe7LFvsjIBFAXDobK+bTgkmbSdEmFA3dmD6ID
	 sX2MqUibYf7qE4fJeK1j/TPFBkbFwcLEp7iiT5JVfGsy9+TVm8DMdjZmO8pyiPh+2z
	 btlBqHmAuXnr4mOQzDwfJr72rnwlCd+oy4cIUx0S66+IujV9M0cDDrvg6HpDaxpmKc
	 qhgE+Foz5VRgdxaOiKKAtlD7181UzQw1aAxkxMi6NRuD/kZhouEhV7Zx/GJziMu5mz
	 546UN3OBdustQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Ali Ahmet Memis <ali@iusegentoo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v4 6/6] ufs: leave fs_clean of a 44bsd filesystem at 0 after an error
Date: Mon, 28 Dec 2026 20:42:45 +0900
Message-ID: <20261228-ufs-suj-6-v4@snowrabbit.org>
In-Reply-To: <20261228-ufs-suj-0-v4@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
	<20261223-ufs-suj-0-v2@snowrabbit.org>
	<20261226-ufs-suj-0-v3@snowrabbit.org>
	<20261228-ufs-suj-0-v4@snowrabbit.org>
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
v4: only moved to where the lock is now.
v3: in ufs_set_bad() of the second patch.  FreeBSD's fsck does it too.
v2: unchanged.

 fs/ufs/super.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index 4378579b7..365f46310 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -277,11 +277,18 @@ static void ufs_set_bad(struct super_block *sb)
 {
 	struct ufs_sb_info *sbi = UFS_SB(sb);
 	struct ufs_super_block_first *usb1 = ubh_get_usb_first(sbi->s_uspi);
+	__s8 bad = UFS_FSBAD;
 
+	/*
+	 * FreeBSD and NetBSD have no such value.  Their kernels and fsck test
+	 * a bit or compare with 0, and would take UFS_FSBAD for clean.
+	 */
+	if ((sbi->s_flags & UFS_ST_MASK) == UFS_ST_44BSD)
+		bad = UFS_FSACTIVE;
 	/* A remount to read-only writes this out, or this sees SB_RDONLY. */
 	spin_lock(&sbi->s_clean_lock);
 	if (!sb_rdonly(sb) && sb_set_emergency_ro(sb)) {
-		usb1->fs_clean = UFS_FSBAD;
+		usb1->fs_clean = bad;
 		ubh_mark_buffer_dirty(USPI_UBH(sbi->s_uspi));
 	}
 	spin_unlock(&sbi->s_clean_lock);
-- 
2.54.0 (Apple Git-157)

