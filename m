Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475472;
	b=dGOqnAO9mtyeUBiGcyKNP06P0cibR4U+ss5TS2sJPjj2yE5YAam1ZgeYybUthDbUiN4K
	 0YmLJ1wLe/v0Ndkec59xvsxdEVNUrKv2/tEN8uqPsEZYPgHZFMG1es9IheFH6qRcyCcUC
	 vpO0nF8LF+VF0FF918JRA1y9EY1PqgRbcL3C8HZ5+z8FiQEjmSOtJ1tlxKC06yapuBAqa
	 mImXyeYebzeYLtzPamDAT8fYGr6k7q10ZEOpccCRfcs8qfpWKdrZEu+p9fc806gzV1HQ0
	 t1sM0oNnOOs4/OVkuBdY8AOhjoKT4TWXHUNU/irT0u8w7bgHvt1/IRCldGnDyyk8FgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475472;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t/2Xld/qV652LbQ5ZYro3ozLtmBCa6f/te1e+szPmIY=;
	b=eIYFO6x8O8/PMPlx8RTduJngICl761Ji8tJh3lvKR8b4KJ8TsxSvMHb8osQlVzphz6ms
	 iJHoMUoThICrA/tYud/1wg4xDY6zH37ilIY9aIeudDYOUj2inBFjr+0wnNSFUKh+9+pT8
	 auQTTNRr+1WIBfS5jgEJ5grSxfHDVPxLs9W2eQ0iFo7Qz3CzGGvYtmHckSJLT2FGu+Wut
	 Gh2FhwroTMB/DWzKcWQEmVI01+LeyC0nKAimXU4hvP+rcU7giM55nsKo7vD/A9CiiFVIn
	 ombT11xYuRSDSdZbIAXDuEewK63tOIwfckSlPbsMZftwNo1HQo4XnCJb2K+BHoBDthw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=1I9OloUG;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF413606A686;
	Mon, 28 Dec 2026 16:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF413606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=1I9OloUG
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id DB2C9C9358; Tue, 29 Dec 2026 01:31:10 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475470;
	bh=LxmC4x+9YSzJg4TfTfldzIbDKOwECnNK9DfyKhwa8bQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=1I9OloUGXemg9yU/+kpaEAxKGnERXIv0H64vBIUKUhTk5w5O2twXu0336wg5Z/HQ3
	 XYG142HeOg6W6t3n1nyks2fLGvz68f4Sw5ehroLES5LPHl+Ds5UHzADhsJsNDSCAOh
	 X5Xl+1dR4aMexHEm0G6V9RuG9SecWg+T6AuGIFDPPGTcbCiAVa5zRm67HyPwKd8AMF
	 2CVFwuzuYsCiCZMKzm2O8cufsLsf2xyDC+MNGtgXnFX3f+EfAb5Lygsv38iG3BOrBC
	 xzJziULNu1Mtqcw3iLTc2x0uSIz3fJOqqUoKjWfc/cNxeAbCeSudjnHipxA0KqA4d5
	 QArLum2Ox6Grw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 01/13] fs/ntfs3: do not make a directory entry from the name of a stream
Date: Tue, 29 Dec 2026 01:30:49 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-1@snowrabbit.org>
In-Reply-To: <20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
	<20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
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

If "f" does not exist, "mv x f:s" and "ln x f:s" succeeded and made the
name "f". ntfs_nls_to_utf16() ends the name at the colon, and
fill_name_de() did not look at the rest.

If "f" exists, "mv x f:s" replaced "f" with "x" and its streams were
gone too. This was reported by shaos.

Return -EINVAL, as ntfs_create_inode() does.

ntfs_rename() called fill_name_de() after it had unlinked the target, so
an error there would lose the target. Make both names first.

On a big-endian host, ntfs_nls_to_utf16() did not find the colon in a
little-endian name, and "mv x f:s" made the name "f:s". It took U+3A00
for a colon instead, and a file with this character inside its name lost
the rest of it. Convert the name in the host byte order, look for the
colon, and make it little-endian after that.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Reported-by: shaos <shawnq1@163.com>
Closes: https://lore.kernel.org/r/20261020003616.1011559-1-shawnq1@163.com
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: convert the name in the host byte order, so that the colon is found
on a big-endian host too.

 fs/ntfs3/namei.c | 42 +++++++++++++++++++++++++++---------------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index 41a19b0e..2e0d49b1 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -43,12 +43,24 @@ int fill_name_de(struct ntfs_sb_info *sbi, void *buf, const struct qstr *name,
 		fname->name_len = uni->len;
 
 	} else {
-		/* Convert input string to unicode. */
-		err = ntfs_nls_to_utf16(sbi, name->name, name->len,
-					(struct cpu_str *)&fname->name_len,
-					NTFS_NAME_LEN, UTF16_LITTLE_ENDIAN);
+		struct cpu_str *cpu = (struct cpu_str *)&fname->name_len;
+		int i;
+
+		/*
+		 * Convert input string to unicode. The colon of an ADS is
+		 * found in the host byte order only.
+		 */
+		err = ntfs_nls_to_utf16(sbi, name->name, name->len, cpu,
+					NTFS_NAME_LEN, UTF16_HOST_ENDIAN);
 		if (err < 0)
 			return err;
+
+		/* The name of an ADS is not a name for a directory entry. */
+		if (cpu->ads_len)
+			return -EINVAL;
+
+		for (i = 0; i < err; i++)
+			fname->name[i] = cpu_to_le16(cpu->name[i]);
 	}
 
 	fname->type = FILE_NAME_POSIX;
@@ -322,17 +334,6 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 		return -EINVAL;
 	}
 
-	if (new_inode) {
-		/* Target name exists. Unlink it. */
-		dget(new_dentry);
-		ni_lock_dir(new_dir_ni);
-		err = ntfs_unlink_inode(new_dir, new_dentry);
-		ni_unlock(new_dir_ni);
-		dput(new_dentry);
-		if (err)
-			return err;
-	}
-
 	de = kmalloc(PATH_MAX, GFP_KERNEL);
 	if (!de)
 		return -ENOMEM;
@@ -353,6 +354,17 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 			goto out;
 	}
 
+	if (new_inode) {
+		/* Target name exists. Unlink it. */
+		dget(new_dentry);
+		ni_lock_dir(new_dir_ni);
+		err = ntfs_unlink_inode(new_dir, new_dentry);
+		ni_unlock(new_dir_ni);
+		dput(new_dentry);
+		if (err)
+			goto out;
+	}
+
 	ni_lock_dir(dir_ni);
 	ni_lock(ni);
 	if (dir_ni != new_dir_ni)
-- 
2.54.0 (Apple Git-157)

