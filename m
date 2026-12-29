Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547039;
	b=TwreCuZn4lmTOuysgtaWSGlwrV1BXa0ZeuzItxHvoaYYUlad9HsWsEAkQffSM7mXFSYl
	 pqCI26EyY4QHS3Y345ibyl10LsZx+T00wxTd9eM55WTONeUnWR0kLSoyyg/7mRIb0mhvB
	 9oqm6ePnabEO6TWkRgmcpfaKVN7czduRhBpCo5XlH22kHPfwxwBCw6NEijrFWEiql91PY
	 Oz4S3S83agJ30FRuOL72EJbC6nv6hCQlvteOsbQB+v8LX6bGPREWx1Y1SDoan7OFHBqRU
	 mzxUt7+VxYB3osX4ctaPJsMF+qCLF6rr0Ygnu2nGeltkWG+KbCs7d4ERhPgJUwKDNaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iuWMRwbLUKPbXLz7Zn+4NmPNfBxGq2QIz0ODPThPPrw=;
	b=g+qC/lAVy5kkyUqq+LI0l370XyUXH6ZL9MkREnM3JdKl2Ioe0mecqSGHnGmhEEDWKs3S
	 RVcgCEsrwG6upBW2G4Kk2ATkO/KWyGrNr1ZDYqOzbqyCwTvEjCbVosHG1TmKQy1cqKwkb
	 DeqiCobLO79Uywk81Z1IobXbFdZgKmVhbHTRUNYbTNMW+NHUiTFr8fss3DU7shGWfdsYi
	 JvqrtUsVWY05iMph1em0KksK2IWXJxYdZEkJg3Jk4bZCj8KblT+D04VyGz2t5WvQtI10/
	 mMP04MRbMgL9wDTENPsWsLVgmzbjR43cyy+tMOh6r9eheHtoaiqmWAuOSHfRHanqVvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siBr98Pu;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253FA606A31F
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 12:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siBr98Pu
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f84129609cso3063695ad.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 04:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798547038; x=1799151838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iuWMRwbLUKPbXLz7Zn+4NmPNfBxGq2QIz0ODPThPPrw=;
        b=siBr98PuKkA+Urd1lRSPSItiw5TmbGUQGz096s1iCKHeFbz2VfrW7gT0TExMFgUG69
         L58P+IOI1F+sV/TAVjKc5ABMQTiMfoWX5FGg9pbmxXOgQmlrY/ViGUi7B14rngchfDbS
         r5+mYS0UaTOvx+6eTgYVDn5nmtODTCDXCrMEdZdorLQSgQ17miEovbzYllKX2km2rmeA
         Xf8gmShKmFi1cxyZaS2+MYbKn/yjBrUfkF/GPMcDPGrOV4udD/YZaIfu6W7mbMKfFfkx
         PA3BvwwzM9izkvyd+/5IX00KWQMtHN9hYZ1h2AiysNBm4Shb6tzY2O0vVZB7fe3L2X+j
         M93A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547038; x=1799151838;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iuWMRwbLUKPbXLz7Zn+4NmPNfBxGq2QIz0ODPThPPrw=;
        b=T9vgBoJdKSKwSAwVMCYrki89rKe3G0TgEPBCmIEKGnootwW6JjPLjdRdVAIvoSi98Q
         9cdanO9dJxTc+J4Pw/f2C+Pbn7ujLRDQCzoUa2j8Makck0BNclLx3IpCu3HGYF6LcfmC
         smP9l95VcKz/FkevkURgrSz9iCVlFL0lLp8Z+oBsBlvGOYi2ls6l1Pv7If+O3W80DJ/M
         ngFKPcIIMB22WpAeiLaRmg1jCMEDLlAuH1yXTs72ZVcUwRNhMtnO/eZKU02RVxZi4Pft
         Nag5suiPdGtxDdhbKzsPq1p9/a9kBjUmh26OsYqKA1oKCYuaHcVFQ7W6p0KMyKICX+nv
         sJfw==
X-Forwarded-Encrypted: i=1; AL+hErFazzZ3k0Yafga0PrHFrYwC/66B+ptCzA/BUQQwdBWNSBZTne0LUq40VKkgkQW3tvkuZAgrkl+qlkE7hvfT@vger.kernel.org
X-Gm-Message-State: AB4q+uF8WkBeOvrYkCv2kusISIgayAvpZsLMeCTb7WqbmslyqBBm5ZRm
	v3KYaO5bP1b0rjw/LsaWPR2vAO2uNZaKajAnmKIy0UYbrD1bh+d2xHp7
X-Gm-Gg: AZFdTZfykTy9x41OXIWc70X7Q5entw7niFvDEqK79nMgeQLZGXLcgbPAMuN8faxpHlW
	KKivu0+HvdvPLJc5AVI0bkmkp/G33EcUic87wxcYYy83P1mpI9kiF2XOScen/8plFP5CXj1sH2V
	oO1XpxXriAxqDgSWrVPloOl/B3GeUL6CC1XRNdt1L5AuKm0o3eLRRpBlJrGjC7OxKf08c6nMrib
	sGhN6zA4lGzTJC4M8DA9CmfCF2ZvZlltAuegNL0RRXOa3tla1XGAsazWWMxK46D08A86bHsmlez
	CX7IaJn27sUNwmOryRbCrUKUJ3BhUjhun+X7KWQ/SrmOzxacV870SLezM1T6n62/FLDNN0IRWtf
	ZiFzVRLAFKIaPrBZufIMp57FFVKgwKqot+d60AskUwa7sJlfCGA9Apo9G6Ste6logMKJ83Ge/9W
	6k6ILN4VnWrBe12g9LBPHVv4cQ3G4TmIuB4hKN+cCP/Iop/ZzIGkvx1Ov8cZw8I2pgS4zfvOi+G
	Ulf/ClHQCCLSps1bvyrfJr+6OwiKZvU+eD6vfiQ+VQ8zLaG/QekkqRJNSuefw0bJvK5jKL4iVR1
	jzPbNPeUCeMMX4DWBfu7MRR6pRalJlc47CnAp72Hs8QJMfpC/CnGZqecVNXKxmdO36UDxzY=
X-Received: by 2002:a17:902:e5c4:b0:2f7:6c4b:e07e with SMTP id d9443c01a7336-2f771d4e23amr297645535ad.1.1798547038314;
        Tue, 29 Dec 2026 04:23:58 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm206009705ad.59.2026.12.29.04.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:23:57 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Tyler Hicks <code@tyhicks.com>
Cc: ecryptfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] ecryptfs: three truncate paths never notify the lower file, set-user-ID survives truncate(2)
Date: Tue, 29 Dec 2026 12:23:54 +0000
Message-ID: <20261229202353.1038675525-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

truncate(2) to the current size of an eCryptfs file leaves the
set-user-ID bit set and mtime/ctime unchanged, on both the eCryptfs file
and the underlying lower file. Growing truncates and shrinks that stay
inside one lower extent are affected in the same way in the code, but
for those two the internal ecryptfs_write() masks it (see below).

Commit e836ec1819b0 ("ecryptfs: keep the lower iattr contained in
truncate_upper") split ecryptfs_setattr() into an ATTR_SIZE branch that
delegates to __ecryptfs_truncate() and an else branch that notifies the
lower file. __ecryptfs_truncate() only calls notify_change() under its
set_size: label, but three paths return before it:

  - size unchanged:  if (ia->ia_size == i_size) return 0;
  - growing:         rc = ecryptfs_write(...); goto out;
  - same-extent shrink: if (lower_size_after >= lower_size_before)
                          goto out;

truncate(2) arrives via do_truncate() with ATTR_SIZE and -- for a caller
that may not keep the bits -- ATTR_KILL_SUID/ATTR_KILL_SGID|ATTR_FORCE
(setattr_should_drop_suidgid() returns nothing for CAP_FSETID, so a
root truncate never clears the suid bit on any filesystem; the visible
case is an unprivileged owner). On those three paths nothing of that
reaches the lower inode, and the fsstack_copy_attr_all() at the end of
ecryptfs_setattr() copies the untouched lower attributes back over the
upper inode. stat() on a mode 04755 file owned by uid 1000 after
truncate(path, st_size):

  mode 04755 -> 04755, mtime/ctime bit-for-bit unchanged   (buggy)
  mode 0755, mtime/ctime moved                             (expected)

The lower file keeps the stale attributes too, since it is never
notified. Note the timestamps: truncate(2) does not even put
ATTR_MTIME|ATTR_CTIME in the iattr (vfs_truncate() passes time_attrs=0
to do_truncate(), only ftruncate/O_TRUNC pass them); a plain filesystem
moves the times in its own ATTR_SIZE handling, which eCryptfs emulates
only by mirroring the lower inode.

Only the size-unchanged path is fully user-visible: the growing and
same-extent-shrink paths also skip the notify, but the ecryptfs_write()
calls they perform go through kernel_write() on the lower file, and the
lower filesystem's write path (file_remove_privs() +
file_update_time()) incidentally clears the bit and moves the
timestamps there.

Reproducer
==========

Mount eCryptfs over an ext4 directory, create a set-user-ID file owned
by an unprivileged user, truncate(2) it to its current size, then
stat() it. My reproducer sets up the passphrase auth tok with
add_key(2) (no ecryptfs-utils needed), runs the truncates as uid 1000
and prints upper/lower stat() before and after each of the three
operations plus plain-ext4 controls; happy to post it.

Suggested fix
=============

Make every exit of __ecryptfs_truncate() notify the lower file, and
none of them with a size. lower_ia is prepared once, right after
ecryptfs_iattr_to_lower(): ATTR_SIZE cleared, ATTR_MTIME|ATTR_CTIME
added (truncate(2) does not carry the time bits, and a plain filesystem
moves them in its own ATTR_SIZE handling, which eCryptfs emulates only
by mirroring the lower inode). The three exits that change nothing on
the lower file call notify_change() themselves -- the size-unchanged one
returns before ecryptfs_get_lower_file() and so must not run the out:
block's put -- and the path that really changes the lower size keeps
setting ATTR_SIZE under set_size: as before.

With this applied, the same-size truncate produces the same mode bits
and timestamps on the lower file as the plain-ext4 control, and the
upper file follows through fsstack_copy_attr_all(); growing and
same-extent truncates leave the data and the lower file's size intact
(the reproducer checks both).

One pitfall for whoever writes the real patch: do not route the two
other early exits through set_size:. With ATTR_SIZE cleared before, it
is set again there, with the upper file's size, which truncates the
lower file and cuts the eCryptfs header off. My first attempt did
exactly that and looked right in stat(); only a data check caught it.

Tested on c44104f3642d (v7.4-rc3-803). The three early exits are the same
on master ec4bfec84a86 (2026-12-29); the freeze-protection series merged
as d3e6ab68a5c3 only wraps the existing notify calls in
ecryptfs_notify_change() and does not touch them, so the diff below
needs that call on master. It also overlaps with the growing and
same-extent bodies that "ecryptfs: remove the remaining struct page
usage" (v3, 2026-11-16) rewrites.

I can send the reproducer and the full log if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: e836ec1819b0 ("ecryptfs: keep the lower iattr contained in truncate_upper")
---
 fs/ecryptfs/inode.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)



diff --git a/fs/ecryptfs/inode.c b/fs/ecryptfs/inode.c
index 48e5209..6a36019 100644
--- a/fs/ecryptfs/inode.c
+++ b/fs/ecryptfs/inode.c
@@ -744,8 +744,18 @@ static int __ecryptfs_truncate(struct dentry *dentry, const struct iattr *ia)
 
 	ecryptfs_iattr_to_lower(&lower_ia, ia);
 
+	/*
+	 * truncate(2) comes down with ATTR_SIZE only, while a plain
+	 * filesystem still drops set-user-ID and moves mtime/ctime for it.
+	 * eCryptfs mirrors the lower inode, so the lower file has to be told
+	 * about the times explicitly. The lower size is handled separately,
+	 * on the paths that change it.
+	 */
+	lower_ia.ia_valid &= ~ATTR_SIZE;
+	lower_ia.ia_valid |= ATTR_MTIME | ATTR_CTIME;
+
 	if (unlikely((ia->ia_size == i_size)))
-		return 0;
+		goto notify_lower;
 
 	crypt_stat = &ecryptfs_inode_to_private(inode)->crypt_stat;
 	lower_size_before_truncate =
@@ -778,7 +788,9 @@ static int __ecryptfs_truncate(struct dentry *dentry, const struct iattr *ia)
 		 * new end of the file.
 		 */
 		rc = ecryptfs_write(inode, zero, ia->ia_size - 1, 1);
-		goto out;
+		if (rc)
+			goto out;
+		goto notify_lower_put;
 	}
 
 	if (!(crypt_stat->flags & ECRYPTFS_ENCRYPTED)) {
@@ -815,17 +827,25 @@ static int __ecryptfs_truncate(struct dentry *dentry, const struct iattr *ia)
 	 * need to reduce the size of the lower file.
 	 */
 	if (lower_size_after_truncate >= lower_size_before_truncate)
-		goto out;
+		goto notify_lower_put;
 
 	lower_ia.ia_size = lower_size_after_truncate;
 set_size:
 	lower_ia.ia_valid |= ATTR_SIZE;
+notify_lower_put:
 	inode_lock(d_inode(lower_dentry));
 	rc = notify_change(&nop_mnt_idmap, lower_dentry, &lower_ia, NULL);
 	inode_unlock(d_inode(lower_dentry));
 out:
 	ecryptfs_put_lower_file(inode);
 	return rc;
+
+notify_lower:
+	/* No lower file reference is held on this path. */
+	inode_lock(d_inode(lower_dentry));
+	rc = notify_change(&nop_mnt_idmap, lower_dentry, &lower_ia, NULL);
+	inode_unlock(d_inode(lower_dentry));
+	return rc;
 }
 
 /**
