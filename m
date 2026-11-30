Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032484;
	b=4/MnP3CGDBgRpwA6t73oNoxTsQiVW9rD4z1hmV98AOfHKZlndhvOT4mYkQgBESAqsMUK
	 0fQbnciVkybjHZMiPL7jXr20ugQkUkhaETjFPGxKmvvMqNSN+2cK7s/Hv4rZP0yahNK2t
	 V5y+oi7D2piUhhSgeRQTF8do/MidNFbBHcXsOSeb4ktvElLagX2Jtw88t0+OUda9fGaiP
	 YqYu9D2sp9L/gVA0zoyYxhuZVfS0XK09+rSMQyvkPGRBNh/oYSY0G3WWIRTzq7s/uInrE
	 lkDqiPVRkhZUvqT8b1Davf+KgFk0U/JpiPzIig8EIq4pY8v+Z6Gy1t9sUygrliqLrjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=VIb43apiDL2r6/WJQuYyM5geG/wf0iik606v9jzBTIE=;
	b=ibZyn0Qt1rVskFbG4C8KuIQiCovNisBRZbsgu4uCzPeEqGwHJIIV5HzuEmCO9pe8T38a
	 Aiu6E+HyQ9Bir0ln3QD36mippZ3uUvDHBYMBR7LpPu8u6pZcX7bHwizBV0oV/6XEUSHvY
	 vT9JnL06amED0XuCdpJs2TljH2cifaMFcI/ZyseayLvspuhahf6AjVeohdbvc2R/adTBQ
	 JIg5LVPpv/CvsVwMm1zVJ0egtlvd8h+desLPlqQcdshhyi26YNglgrnr3dLJGDZTYg/YU
	 kcJ5sb2HgO8FUcX1v9B6BpMYZwz7mLJY3iwb1+UQFFyQnAPWF+9nh1Yrfo4tLytBQ5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QbBxi/KM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627A0606A331
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 09:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 627A0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbBxi/KM
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3597019ceso58218e87.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 01:54:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796032481; cv=none;
        d=google.com; s=arc-20260327;
        b=OsoAL01W/0r7BX3IrJoIAV7edMbnxU09s4wLcHh1kJNQ89SPS8ABPLXsqq40JXRC3J
         b4R1YV8vDOl/iwkI9CQCoBes3w76k6OryTW3NDXdZRq6X8JD2R9ocS/VyDGzhfvMgzyK
         of6ZmROahdvXIKCWCQdhdwlba5cyGUZcpkCuTRkFkszzUNa1ouJ1EgxtkF6DrU+o20dt
         fHrDr3MdScclhm3HyJRKAuh60VriOXWl6zdImfLauVstSfr3Ka6Vy1ATOuewL26S4CvQ
         cCFoOlvtckDrpZkUOUS858CMXHtvUc8f87S0aa3UvwxRvL0RbucAmx3w93ydvCwkfRi4
         Zt+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=VIb43apiDL2r6/WJQuYyM5geG/wf0iik606v9jzBTIE=;
        fh=sjqw25mPH83d9MVlXstK7AHAk0WkmaC270K9rZjmbPM=;
        b=q1eIJYL+PLRMmpot40lQxAlAr9rsMgOzBFJCVB2smRf1q6hE7p8O6puecDvOCZNC1m
         UxO9bMIWw86Ms2LUKQd0toibx7B5oN80AHNOoH9/Y/dp8DXsG2/TMnIxZThBgGIaxb8s
         P7vELV/CFHeCFq6rJMZ9Q3EoLYhuqX3pj9RjBnvDf1PbasSaYUDjTvfn3Z0A8HnVp4ie
         YR7zf2rQ4liZfjM3NZemvqh+AdoZifIo/lynA4UMe1ZExkZP6O48oOD14yDTYK5jwvQX
         VJ+jKwob1ioGFnlLvN1EaXP8CEycCRvnG22JEOhmVpKz5duw5eEaLW3OZJmV0RrFoOXk
         NFsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032481; x=1796637281; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VIb43apiDL2r6/WJQuYyM5geG/wf0iik606v9jzBTIE=;
        b=QbBxi/KMZ7zvxVxWBksH9vsC0zKB0eM1YGdTVI5jYcMRFuIZK/Kmhpmf12dwB/91c3
         StlU+6A1J+fzxg9VrqQI3E56BAX0PhDCBq6A0Sy4FFlNCVaH3Zhs4VQOYT5Ae/5G+8iR
         cKuUWHbyjX3L2F1u6Y/xIrsbla6dVoTTTjSwltoqpFq4BgDscrVoKBfSlHgpxjP8NFVQ
         4o1pHVaF3UuAk27tegogWUwWN8ajfcTHxwmBNS0PZD2hWP9uwKYy95ytQZzNwk9p5iHi
         qs7BjE05P9ijbZnh0FiHv0FKDq42l73GSwSjr54P9U0ym2hQN+5sDCI1TuAxhRmSYbQi
         Fxeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032481; x=1796637281;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VIb43apiDL2r6/WJQuYyM5geG/wf0iik606v9jzBTIE=;
        b=yQcShEiC1l9I8Rc1/kPNurpwEuB7nea4X1JUkvSj2TsuJBFJLSUo41yUIut5zH2qT9
         6dnJS6hpBJzpDaX23gpXDkrBGIOJyN0aekTWW8hE1GidSZxiy6Jpu2Ov3RgJkSZkYRIo
         7nkswg0oyi8vTj467BiXiqX3VRB22lJZnf9/8iP9Va3X8x2166SLiKuE+ge7MSBiCmMf
         8Up4JnAas0B9LXxmT2LUdXhjH2IpNzQ4FtUm6xxy1IHHFrehflE8xyVrq9BskkeR7/Ip
         uWC6XNG6S8zKUGX/+YpegQu23dYF1uFqMehlGk66Rg1Nx9kG3XnkQHmSPjjkys47OHru
         vxGw==
X-Forwarded-Encrypted: i=1; AL+hErFGIbuAkqjdZfIS5nu094vJWvVr90niZxfUcQOQWJjrAGsqzBZ2luxPhIqk5WwlfdHJpKQeHQ2ZyHbsuiVP@vger.kernel.org
X-Gm-Message-State: APuU4Z9jmP58FFf3A8vbCxI+Hgkd9zehKmXVy0n5sHHXAMOQu2oeKXNV
	3XaeCEiNi05+vk77axlJdp+KnsHR9ns7JQLBtovdYX46l33MCDTiWTxfhFXhAgqGTFMS4932fV6
	aKwJGl/WXsmwYoahkOWrIjJqa7G4R4wM=
X-Gm-Gg: AZFdTZerhZP16Q1yYDgA99uxXNJN1n5G9B1kQtm4PWNvGiuYg6g+SDz8yY5KFvMeeDZ
	519ZbnS4T2XcY1b0DmBO/H4Zyq0I0oGYVTDi6+bSss/7Ha9V5RJoziSIj8i1yoE4KaqlKMyevcX
	s1G+1LmSBAkTtQgVcT/8q+e+846iabhlAlFgafCk/5Jl4sajSzyB+GdvWrcfG9vtydafYHZ9LN4
	pkweIk3LUEJo533Eah9nRTlLjev3tdpr9r1CUwofm0eS8zUvttf8aUHLfvNjbX7JCV3svqj8Avo
	k6PPEPzvZGTbguQfRnamP3J4oR3W4pmCd9+UcBHSDB/O8huKQzHzeMO13+bDFxMXTTFbOefKXn0
	LYHekPL9Nm3lGdTktyMSOabbfALZWCm3/rM93rxsOxeArukJW4A==
X-Received: by 2002:a05:6512:304a:b0:5c1:57b9:90d3 with SMTP id
 2adb3069b0e04-5c1bc6d29ffmr10959812e87.1.1796032481283; Mon, 30 Nov 2026
 01:54:41 -0800 (PST)
Received: from 847330351114 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 30 Nov 2026 09:54:40 +0000
From: Mohan Karthik <hi.mohankarthik@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 30 Nov 2026 09:54:40 +0000
X-Gm-Features: Aa3M54pS6sjgeWiucX7_ryylwzZ1Dk1xJQqrtmeDOCnUzGMid8tG5SWpPwC6aOE
Message-ID: <CAGmQNxM7hEo3Ys+qO68sfKribLd6=tjPRoSBomuVpZnzU6fd3w@mail.gmail.com>
Subject: [PATCH] fs/ntfs3: do not rewind readdir() when opened mid-stream
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Mohan Karthik <hi@mohankarthik.dev>

Commit dffc7f2f177b ("fs/ntfs3: allow readdir() to finish after directory
mutations without rewinddir()") stores (void *)ni->dir.version in
file->private_data when ntfs_readdir() starts at pos == 0, and rewinds
ctx->pos to 3 at pos >= eod if file->private_data no longer matches
ni->dir.version.

This assumes the same struct file began enumeration at pos == 0.
However, nfsd_readdir_open() opens a fresh struct file (with
file->private_data == NULL) per NFS READDIR/READDIRPLUS RPC and seeks
to the client's resume cookie via vfs_llseek(..., SEEK_SET).  On
continuation RPCs (cookie > 0), ntfs_readdir() skips the if (!pos)
initialization and leaves file->private_data as NULL.  When
nfsd_readdir_next() calls iterate_dir() again at pos >= eod to probe
for EOF on any directory with ni->dir.version != 0, NULL mismatches
(void *)ni->dir.version and ntfs_readdir() spuriously rewinds to
pos = 3.  Over NFSv3/NFSv4, this produces 2x-3x duplicate directory
entries or readdir loop aborts, breaking strict clients such as restic.

Encode the saved version with bit 0 set via ntfs_dir_ver_cookie() so
every recorded version, including 0, is non-NULL, and treat
!file->private_data at pos >= eod as an unmodified/mid-stream walk
that returns 0 without rewinding.  Callers that start at pos == 0 or
call rewinddir() (such as opendir()/unlink() loops in bonnie++) still
record a non-NULL cookie and rewind across mutations as before, while
mid-stream nfsd_readdir() and seekdir()/lseek() callers finish cleanly.

Reproducer: export an ntfs3 directory over NFSv3/NFSv4, create enough
entries that enumeration spans multiple READDIR RPCs (making
ni->dir.version non-zero), and read the directory from an NFS client;
or locally open that directory, lseek() to a non-zero dirent d_off,
and read with getdents64() until EOF.

Fixes: dffc7f2f177b ("fs/ntfs3: allow readdir() to finish after
directory mutations without rewinddir()")
Cc: stable@vger.kernel.org
Signed-off-by: Mohan Karthik <hi@mohankarthik.dev>
---
 fs/ntfs3/dir.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs3/dir.c b/fs/ntfs3/dir.c
index 7ee1a5d..e8b65fb 100644
--- a/fs/ntfs3/dir.c
+++ b/fs/ntfs3/dir.c
@@ -448,6 +448,16 @@ static int ntfs_read_hdr(struct ntfs_sb_info
*sbi, struct ntfs_inode *ni,
 	}
 }

+/*
+ * Tag dir.version with bit 0 set so any saved version (including 0) is
+ * non-NULL; NULL means ntfs_readdir() never started at pos == 0 on this
+ * struct file (e.g. seekdir() or nfsd_readdir() resuming mid-stream).
+ */
+static inline void *ntfs_dir_ver_cookie(size_t ver)
+{
+	return (void *)(((unsigned long)ver << 1) | 1UL);
+}
+
 /*
  * ntfs_readdir - file_operations::iterate_shared
  *
@@ -479,12 +489,14 @@ static int ntfs_readdir(struct file *file,
struct dir_context *ctx)
 		 * ni->dir.version increments each directory change.
 		 * Save the initial value of ni->dir.version.
 		 */
-		file->private_data = (void *)ni->dir.version;
+		file->private_data = ntfs_dir_ver_cookie(ni->dir.version);
 	}

 	if (pos >= eod) {
-		if (file->private_data == (void *)ni->dir.version) {
-			/* No changes since first readdir. */
+		void *cookie = ntfs_dir_ver_cookie(ni->dir.version);
+
+		if (!file->private_data || file->private_data == cookie) {
+			/* Unchanged or opened mid-stream. */
 			return 0;
 		}

@@ -521,7 +533,7 @@ static int ntfs_readdir(struct file *file, struct
dir_context *ctx)
 		 * https://web.archive.org/web/20220122122948/https:/support.apple.com/kb/TA21420?locale=en_US
 		 */
 		ctx->pos = pos = 3;
-		file->private_data = (void *)ni->dir.version;
+		file->private_data = cookie;
 	}

 	if (!dir_emit_dots(file, ctx))
-- 
2.54.0
