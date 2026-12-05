Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434296;
	b=NnCabw4Exg6WAdpl125WARccc5UXj8uAUwuVU6GQVMg66b4RFJbYKKsZLF7AqVd/nceF
	 2c8yfI7l0xJaVDivBd+kVzBbmWdIo2cuiYBb7mLhDSMnIdIY/Q8+M7tDl1KvM1SpoQB4K
	 +wSMedhhibbOEg29Q0adHxYoE+cU/ER0+VlKXvWVxX9ijm0GcNVDYqMoNGoZOS0OTJmTq
	 ar1LQ6Q6tbH08cOyluuUE53jwE+sA8HV0esJPLwG5+O4a7JQzf3Zfg2vwhd1+y7bGYpvE
	 UcQrmwuQrwpEYdGFyDCMuY0gkjJpfcbOqScf0QqazhEHkzzczy3VXlHGqRcBs2Vml4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wS5T9zOZmDHRZw2VQyCFl0wiwMFVCAhksp98o99UMsg=;
	b=lVx0W88ovTCjgrhWtK3kaHJXsdR8qHG5trSCqE+JJJTYCCkWDQNcOvL4v53BgOb3mP+8
	 heCRNNkMCVLSMB1W7m9tFac94Xj1CCdnjpUX12VoJtlvArHOchwBTwLEm1gCeQ9gRLFhS
	 pi2zBvZXwXiCYqBm6h5KFGFmuz1ZzndBq0qma+IpUrmYbQ7YOg0sAUX0sNBIIZ04j/d0Z
	 6cHDy09ZVTyoiBNDgiE70tnYuB4ehpMOiclXhzzHhsU4wKHhm5BjKia36swzgas/DjMao
	 Kbd6ciJcMsHeFMGoM5UKNMNy4MIjsaSjI2Vq8RR0+m7mJY33TOkN20iHZnvjeJErSRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KphP+ARQ;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39D5606A33A
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 01:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D39D5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KphP+ARQ
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso14251047b3.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 17:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796434295; x=1797039095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wS5T9zOZmDHRZw2VQyCFl0wiwMFVCAhksp98o99UMsg=;
        b=KphP+ARQl0bbZPGRIjW6wUawgw7hi9p71iyr3zm4yjL83mEfdn/Kjky2em+ULSJ/Jo
         WeMuVFxOAmEzjX7A74jtheS95vwemDcDFK6NwBXmVZNfJD79VFAb1d8m44WI6s709Sjh
         xAfL4nIwc36C4cExAYgG97xae1klK0zQHd23Aq0hZLQ/UNnWU4r7brkl5ELSA/pXspMg
         oVnPdzMUDU10l7r6IY2lmBohUsYpqCy5NEk586p9S+xdM+D1a0Yreae3aYJiDTkouvm1
         jN7Aqm2IYF46rlR/4XDxT6Kh653J/ybiHnDl5my/4Pw6KXTrb6jSKCr+XNCzvw12wlc/
         KsTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434295; x=1797039095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wS5T9zOZmDHRZw2VQyCFl0wiwMFVCAhksp98o99UMsg=;
        b=v2b+oxwV7mSY7B+pxp6649aVb+2swO8livJYo++EDkBSOkseH/dZs3FyKfzljvcaGh
         76/v3MLuiiLBRaUK3yd9ovmrROtwnv+6jCjZzO150ocMj4kHbX+DziY/Am/EKTAKBcLx
         S4sLebW14NRZ/PznrNEyvSvpo4zKKLbP3sxvEy5t+mnhkGBn7jaBM48cUfJJmzb3LqjJ
         m7XXgb5WkhJ4KiVYvyBYcO1HthUHYFGDSV1oRJjJbT7xDiumpggMmv/ZWcUAhiMH1ibg
         lPLGRfJhqbhAWqenyn8E6f7r3v9sxBXFj6KujB6eCIvkOLmdZ5PtlUf2QY9MLy4dUPbp
         1jxA==
X-Gm-Message-State: AB4q+uEqVFQNaLFnCQOG812XLisQk00WxZK6N8fSxalJCURPvZ0xvaQJ
	hMuOnN3+2L5+uWOrC2yftvwgETbfhDNBE4o5+/f+3VXJiC6NpAQEo/enUUfZyKjl+KltoA0UxKT
	61qdCvVo=
X-Gm-Gg: AZFdTZe0T4glUNwH1g7tPiB4Y2dHeynl2CkjrkZQUV1RkwNM/0hWmch3Oyqp0TBPI/7
	mrcTKcmZ1u7FIw+Vz9/76IngdwyWHKC1MJMWhERdk1oL2xYd/zHC0L0eaFsWecn7Vl9AxNA/Eo4
	tn/I9xoGkplcoOeS5R8Y+d0d8m0GdeRSEvujJvcmlJ4qICz4Fy/aqFFAuf6bj4tCJuaTyTuAvK3
	mW22sRhii5Ag7LkUrc2y+uE+hubn02sRjbP/hgsoYeWU8GOuq/99pqkbKzafcPdqJMCwQhbYtfT
	OK79sXC3Oz+Q9cKolP4qeb9vqlJQzcXvoUGJYJGMomeIw+9iN4/Frth8Elfwjt7vOCagJWf72ZI
	yybNFfwoNXhZjT08D1x8k7sMyyI0zn5vD0Fjex+lz4IjYPKla1iDh3g3ap3QEA+X4WIJnn5owum
	rAP9icndKcQ0nYock1YmA5Z/Q9udGDBd7V/9gXt8It3jBquwDUbKgg1SafNFR18OtK3d4kZJqzm
	M5TqOqrODWDQrSHrq/r71/DnkBnxWEYPSkYqHETJON7vJZg9lqk0jJPQBOb+YGZOUpdETZWvutw
	ZHf++gMoPDW4wUutAsUwYEcgM8BFRFNaYrZCp6CjQJVYn8q01ywblg/5uSBNRw+7u/3kuP9RPHz
	C0W8XM1bOoAJJD7ypqEjNj5+IaiM9yJObH65MGRE117p9p1UFf8yeIeAZ7gND5qBVNhkCCTk=
X-Received: by 2002:a05:690c:79b:b0:8b4:dc54:1d3a with SMTP id 00721157ae682-8b659db80b7mr18339457b3.8.1796434294803;
        Fri, 04 Dec 2026 17:31:34 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:d9f4:eaa9:479c:5d66])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e183acsm17228137b3.45.2026.12.04.17.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:31:33 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Aymen T <atijari00@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/6] hfsplus: look for the volume header in the order of the on-disk layout
Date: Fri,  4 Dec 2026 17:31:22 -0800
Message-ID: <20261205013127.1533652-2-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205013127.1533652-1-slava@dubeyko.com>
References: <20261205013127.1533652-1-slava@dubeyko.com>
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

hfsplus_read_wrapper() looks for the volume header by rereading at
part_start until it finds an HFS+ signature. For an HFS wrapper, it
moves part_start to the embedded volume, and for anything else, it
looks for an Apple partition map and moves part_start to the found
partition. Both offsets come from disk.

If such an offset is zero, part_start does not move, the same wrapper
MDB or partition map is found again, and the mount loops forever. This
was reported for a wrapper with drAlBlSt = 0 and the embedded extent
start = 0, and a partition map entry with pmPyPartStart = 0 loops the
same way. There is no iteration limit and no signal check, so the
mount(2) caller cannot be killed.

The on-disk layout allows only one order: an optional Apple partition
map at the start of the device, whose partition contains the volume,
then an optional HFS wrapper, whose embedded volume is the HFS+ volume.
Follow this order step by step instead of rereading in a loop: look
for a partition map only if no volume is found at the start of the
device, require the found partition to contain an HFS+ volume or a
wrapper, and require the volume embedded in a wrapper to be the HFS+
volume. As there is no way back, the mount cannot loop, whatever the
metadata are.

Reported-by: Aymen T <atijari00@gmail.com>
Link: https://lore.kernel.org/linux-fsdevel/45bfa4d7-e9e2-45f2-9e12-a794defae64a@gmail.com/
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
---
 fs/hfsplus/wrapper.c | 80 +++++++++++++++++++++++++++++++++-----------
 1 file changed, 60 insertions(+), 20 deletions(-)

diff --git a/fs/hfsplus/wrapper.c b/fs/hfsplus/wrapper.c
index 30cf4fe78b3d..33dcdcbe5761 100644
--- a/fs/hfsplus/wrapper.c
+++ b/fs/hfsplus/wrapper.c
@@ -129,6 +129,22 @@ static int hfsplus_get_last_session(struct super_block *sb,
 	return 0;
 }
 
+static int hfsplus_read_vhdr(struct super_block *sb, sector_t part_start)
+{
+	struct hfsplus_sb_info *sbi = HFSPLUS_SB(sb);
+
+	return hfsplus_submit_bio(sb, part_start + HFSPLUS_VOLHEAD_SECTOR,
+				  sbi->s_vhdr_buf, (void **)&sbi->s_vhdr,
+				  REQ_OP_READ);
+}
+
+static bool is_hfsplus_volume(__be16 sig)
+{
+	return sig == cpu_to_be16(HFSPLUS_VOLHEAD_SIG) ||
+	       sig == cpu_to_be16(HFSPLUS_VOLHEAD_SIGX) ||
+	       sig == cpu_to_be16(HFSP_WRAP_MAGIC);
+}
+
 /* Find the volume header and fill in some minimum bits in superblock */
 /* Takes in super block, returns true if good data read */
 int hfsplus_read_wrapper(struct super_block *sb)
@@ -157,39 +173,63 @@ int hfsplus_read_wrapper(struct super_block *sb)
 	if (!sbi->s_backup_vhdr_buf)
 		goto out_free_vhdr;
 
-reread:
-	error = hfsplus_submit_bio(sb, part_start + HFSPLUS_VOLHEAD_SECTOR,
-				   sbi->s_vhdr_buf, (void **)&sbi->s_vhdr,
-				   REQ_OP_READ);
+	/*
+	 * The volume header is in sector HFSPLUS_VOLHEAD_SECTOR of the
+	 * volume. The volume can be in a partition of an Apple partition
+	 * map, and it can be embedded in an HFS wrapper, whose MDB is in the
+	 * same sector. So, the on-disk layout is:
+	 *
+	 *   [partition map] -> [HFS wrapper] -> HFS+ volume header
+	 *
+	 * Follow it in this order, each step at most once.
+	 */
+	error = hfsplus_read_vhdr(sb, part_start);
 	if (error)
 		goto out_free_backup_vhdr;
 
 	error = -EINVAL;
-	switch (sbi->s_vhdr->signature) {
-	case cpu_to_be16(HFSPLUS_VOLHEAD_SIGX):
-		set_bit(HFSPLUS_SB_HFSX, &sbi->flags);
-		fallthrough;
-	case cpu_to_be16(HFSPLUS_VOLHEAD_SIG):
-		break;
-	case cpu_to_be16(HFSP_WRAP_MAGIC):
+	if (!is_hfsplus_volume(sbi->s_vhdr->signature)) {
+		/*
+		 * Check for a partition block. The partition found must
+		 * contain the volume itself.
+		 *
+		 * (should do this only for cdrom/loop though)
+		 */
+		if (hfs_part_find(sb, &part_start, &part_size))
+			goto out_free_backup_vhdr;
+
+		error = hfsplus_read_vhdr(sb, part_start);
+		if (error)
+			goto out_free_backup_vhdr;
+
+		error = -EINVAL;
+		if (!is_hfsplus_volume(sbi->s_vhdr->signature))
+			goto out_free_backup_vhdr;
+	}
+
+	if (sbi->s_vhdr->signature == cpu_to_be16(HFSP_WRAP_MAGIC)) {
 		if (!hfsplus_read_mdb(sbi->s_vhdr, &wd))
 			goto out_free_backup_vhdr;
 		wd.ablk_size >>= HFSPLUS_SECTOR_SHIFT;
 		part_start += (sector_t)wd.ablk_start +
 			       (sector_t)wd.embed_start * wd.ablk_size;
 		part_size = (sector_t)wd.embed_count * wd.ablk_size;
-		goto reread;
-	default:
-		/*
-		 * Check for a partition block.
-		 *
-		 * (should do this only for cdrom/loop though)
-		 */
-		if (hfs_part_find(sb, &part_start, &part_size))
+
+		error = hfsplus_read_vhdr(sb, part_start);
+		if (error)
 			goto out_free_backup_vhdr;
-		goto reread;
+		error = -EINVAL;
 	}
 
+	/*
+	 * Here it must be the HFS+ volume. The volume embedded in a wrapper
+	 * cannot be a wrapper again.
+	 */
+	if (sbi->s_vhdr->signature == cpu_to_be16(HFSPLUS_VOLHEAD_SIGX))
+		set_bit(HFSPLUS_SB_HFSX, &sbi->flags);
+	else if (sbi->s_vhdr->signature != cpu_to_be16(HFSPLUS_VOLHEAD_SIG))
+		goto out_free_backup_vhdr;
+
 	error = hfsplus_submit_bio(sb, part_start + part_size - 2,
 				   sbi->s_backup_vhdr_buf,
 				   (void **)&sbi->s_backup_vhdr, REQ_OP_READ);
-- 
2.53.0

