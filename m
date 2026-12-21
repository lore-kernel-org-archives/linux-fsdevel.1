Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863392;
	b=ba7b7/hhZkJ0jUvGvQuyCmGSHejFgX2BG9KT/tBXjdi1YvS8vDFB99KSpR9jFDgA0fGM
	 C7za9CzaChBVMN6RAWYA02VMVKsjUeyy3Tyd3wEHaqEySczskJRRvn1JtB1dhaWj4NjxO
	 W3d0FnC/3N6HwE4/X0F2RVMN3lDf/4RKczbMWmvMnqAQ4JQGSWnczXaWC3E7yV99CWgcT
	 wb7oB5og8F0z8B332E1vsUVKEYARGKXVYdg/wKaTpzVA4Qe9hy2BhlIE+U12QM0gJZBSk
	 yYnob1kh3eH5KgHy+qMbMQ0FxS9SQoNm2hHTpI/C99BfbgRhUGRfQ2MnSSYh6YNRhIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Q/5LXRoyklDYipJGD24a9WlT7SpFljuRTwaKZfTCrg=;
	b=DtwO0A8z5E8rt4LM19mQdwgmmoynsq+RkF5Hu/56XysKDfKfYuJORk9wK3LoJqllPlRs
	 S9VaDvleSfmn8rhh+qauPeS/iT4k0zURjHJ8/I9Ql/4MLXy4MtqFe3piwmV+3UPcrABBz
	 uRcK5kYHfFgdduyPIYIUMG8hoj/ioV3bwD6TvGmmm90fWXJ5HGtDiXTaZqNvgU/1gueQQ
	 ub94oP8eMiF8gKDL4X0uSK8ryGanc1lJ+9A/D+JotbfzqqDSYR+8VGwVGslvx7AE2Op+B
	 inSVxDfrh0luFJrUCT7VAIvrXdX0VS/5ia4O5i24k+S/MbR4FqrnHgBal/76Uzb4F/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmGKaPkE;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443B3606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 14:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmGKaPkE
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bba839b6caso56717a91.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 06:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863391; x=1798468191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Q/5LXRoyklDYipJGD24a9WlT7SpFljuRTwaKZfTCrg=;
        b=tmGKaPkEPBjSmlzR1C4dvc3/h9GFbC7UQyF+Me9okxZ+6L9lRQLXI4mxHuk1m+TrF9
         1pTu05GS0WNrFuq5GGZSRH57dQFz22bnNarfYBiyDzjLHY2r7DvWyiMdOiOrhAUS7qoe
         1OxP3EUap5yUyj58bIFygP+KR4y7kmtG8TkG4IzYk+cB2OwyXOMHHV8/OStohpzpEf6E
         ke/Z1IPrCn14GOsoWPrZmeneqGWJHMAeQ5C8OmAkozYTO8Sw7cW/b8cKJgI6leQ5H9B7
         gkFj1OFEYtkXLVimtGD1qhfQtCCCr0u+QN9tR9SVcJI1OnOzxWiJsYKIiGLsqgnxLcIL
         zp4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863391; x=1798468191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Q/5LXRoyklDYipJGD24a9WlT7SpFljuRTwaKZfTCrg=;
        b=bS3JouY95Vto4dhZhVHS4PLi+HyzaD1VVZT4qozi8OQpiQhvMxNGlFAvpxOrMVbBWE
         3qiQcHNLDFuZwC5PDWkREUDTOgXm/sdz+DBqQbj5wl4lEpH2XV0uAyAuyMfxCDQnLOCw
         gfWRzxEWbIJpqhFW2NauZVrHZFbHAif9EowT2DuhIcGBKMYwCVb9sPZYj+6QAapWuQhv
         X2+LZVpv2sysxAme/xveeFiY6hWTYSHFTVZr5PWwqIOO4tf+qg4PvQkfQjpCCxRVU1Lp
         GEItwGFAE0CDbVwKJzG9rJ2iXuWk/usc26Yp+JV9r8W84YaKF+GG53PLagOcFxIUSEb6
         Gl9A==
X-Forwarded-Encrypted: i=1; AL+hErEwgps8kB5sIGmzmkgk2HbfBElgWM9360ZIFfqSSUnOYgtgqw9S6/ZmMbzkRh7KCwwkkbnYwIF5C4UQ7pVX@vger.kernel.org
X-Gm-Message-State: AB4q+uH93q4Ammrn4M80dRpeQPhOE12vnQqrY/CExlG0kJ7HHDOuVtmy
	adANKZOFWKsfVDE8/JoQygQCLUFPdZ5AM8DTrXSZJHhRnKPPU5h4BtYG
X-Gm-Gg: AZFdTZdXIgcaepce04UVXesJkg0vlv7DKSlh001+kmYfXGa3xCKaW0YlF/spgzYSLyj
	JcvSSXKQefGS+6tRySTipX2L54IrVh5XhFnF06lOpX+ATnIeNshMFsUc05xlM4R7GazZIvUDWDB
	9HwhHV0CSGyFXEvvcnBFXWcrRCbSe1XB0BQFy7GjclJU5FfPumX5rz2D23Ee1WXqN2/+NYaoiJb
	wO+95q4Ha7cKhXZ+L2m2cXlpXm7HqnN1Po/ySqx1+FIUFiuYyEVQNZa8EIwpmQylXnG0hnE0p1a
	m3g8/gbg6fZNa2p32ZuQEbaNKmkaqU/VRUBmrXGMdUwAF2vcV5PPOtYze8JAkoHaDyn46RaYIEv
	oAoAoM+D7weLQgi1BO2cAaCNoLV+IKleURqjliF5d4Pq9L7hb+/e706v46jLODd4JEVP1MgBj1v
	Xypz7KLOsGPSun9oDvVm7y7k3N71VTg9nKnY5397ah9PAJh0pP28OPJcm/d23C/MscnZFxwsuep
	M8KaYXfen4SkhCakj1ogzhH7DYeDkdpS2JldIC9YC43OzT3m4iufn3ukjKXjA2ELU3ibFxFuBCJ
	mP0srRAoFhslRaw54CAPbJ2Ay1iPK06PHVoOGa4L/KDBREcFfn/tNX7Pk3USD5ZvYo5nZaC6BaV
	Tl6xC8UZhSJDHcsitXgBwTUM6ZUi6c0VvYNX4
X-Received: by 2002:a17:90b:4c11:b0:3b9:7f98:ba06 with SMTP id 98e67ed59e1d1-3b9b3e8ac33mr10030270a91.3.1797863391434;
        Mon, 21 Dec 2026 06:29:51 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm11945034a91.16.2026.12.21.06.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:29:51 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 2/2] affs: keep directory cache file systems read-only on remount
Date: Mon, 21 Dec 2026 22:29:16 +0800
Message-ID: <20261221142916.6723-3-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221142916.6723-1-zwwe1f@gmail.com>
References: <20261221142916.6723-1-zwwe1f@gmail.com>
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

affs_fill_super() mounts the directory cache types (DOS\4, DOS\5 and
their MultiUser variants) read-only: affs does not update the directory
cache, and Documentation/filesystems/affs.rst lists them as supported
read only.  But affs_reconfigure() does not look at the type, so
mount -o remount,rw makes them writable.

Set a flag for the directory cache types with the other type flags, and
leave the file system read-only on remount, with a notice, as
affs_init_bitmap() does when the bitmap is invalid.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/affs/affs.h  |  1 +
 fs/affs/super.c | 18 ++++++++++++++----
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/fs/affs/affs.h b/fs/affs/affs.h
index d65f9dee9137..145ff4e5580d 100644
--- a/fs/affs/affs.h
+++ b/fs/affs/affs.h
@@ -119,6 +119,7 @@ struct affs_sb_info {
 #define AFFS_MOUNT_SF_PREFIX		0x0400 /* Buffer for prefix is allocated */
 #define AFFS_MOUNT_SF_VERBOSE		0x0800 /* Talk about fs when mounting */
 #define AFFS_MOUNT_SF_NO_TRUNCATE	0x1000 /* Don't truncate filenames */
+#define AFFS_MOUNT_SF_DIRCACHE		0x2000 /* Directory cache filesystem */
 
 #define affs_clear_opt(o, opt)    (o &= ~AFFS_MOUNT_##opt)
 #define affs_set_opt(o, opt)      (o |= AFFS_MOUNT_##opt)
diff --git a/fs/affs/super.c b/fs/affs/super.c
index 4cdd0e850c63..396d807e9e01 100644
--- a/fs/affs/super.c
+++ b/fs/affs/super.c
@@ -435,10 +435,14 @@ static int affs_fill_super(struct super_block *sb, struct fs_context *fc)
 	 * when reading. As long as they aren't supported, writing is
 	 * not recommended.
 	 */
-	if ((chksum == FS_DCFFS || chksum == MUFS_DCFFS || chksum == FS_DCOFS
-	     || chksum == MUFS_DCOFS) && !sb_rdonly(sb)) {
-		pr_notice("Dircache FS - mounting %s read only\n", sb->s_id);
-		sb->s_flags |= SB_RDONLY;
+	if (chksum == FS_DCFFS || chksum == MUFS_DCFFS || chksum == FS_DCOFS ||
+	    chksum == MUFS_DCOFS) {
+		affs_set_opt(sbi->s_type_flags, SF_DIRCACHE);
+		if (!sb_rdonly(sb)) {
+			pr_notice("Dircache FS - mounting %s read only\n",
+				  sb->s_id);
+			sb->s_flags |= SB_RDONLY;
+		}
 	}
 	switch (chksum) {
 	case MUFS_FS:
@@ -552,6 +556,12 @@ static int affs_reconfigure(struct fs_context *fc)
 	memcpy(sbi->s_volume, ctx->volume, 32);
 	spin_unlock(&sbi->symlink_lock);
 
+	if (affs_test_opt(sbi->s_type_flags, SF_DIRCACHE) &&
+	    !(fc->sb_flags & SB_RDONLY)) {
+		pr_notice("Dircache FS - leaving %s read only\n", sb->s_id);
+		fc->sb_flags |= SB_RDONLY;
+	}
+
 	if ((bool)(fc->sb_flags & SB_RDONLY) == sb_rdonly(sb))
 		return 0;
 
-- 
2.53.0

