Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687667;
	b=Hgx7RsPx4dHkvWeu7Dr2tN6kT2uK6lJjatefQvxRIS738neoA4KKn5sLzOMEURrfeXo/
	 tJi20PEet0cfe4nfgVs0CeaEPmpnDPdl0qN+rLBtL6+Hv1JDiqP/D5ezxyAU3SrpMft8i
	 5xExPYkV7mXvm+09ESKUkbSlTcGUj7od2Nzoelx7ul/RYvlUP/l6mV6XquAutTi0Y6PE9
	 vHayOBVzJHLQsJKV1vM0M1KXzw8KleGYB+lxoUomgB82iJiNGL1olDHP7K/OB8sSHjkbe
	 D3yaRT24QdV2lPDWszubzn79PWmqZcmB/AqD9BARGLRUxTF6Vyudkgtra+JnzFe0N1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QXQRsv8/0ZpEsktZp/bpWr/AG+HDwkXuDXow/nvE1HU=;
	b=ZnLt0nWcnlFwrTFzMpohpSPHW8jrBv4WXXvwQ81xRCYm4iUgyLqaWOEKAdHyGtgGnUdU
	 Gd7nuTioYUaZ7QZ9YvvkAUgaJLO+ntqnp9IkiwsNQaSH2n/Tvhhm9kEOlyzGBNPqo5aUE
	 rHS4cn44Eh+SPIkjCyGpd0kYBm2pelEqy+Qfh8+8ZMWrpBTB02Kp5RAtQJHqXaNHJZqDs
	 50Lkf+rXSfoBJnukPVR6YxQG2wf/p6he3vtuu/Jvwu/9Vfb25/pa4bupnF54nXqc1xiNd
	 QKfd74nc1M49Gw3tKBzDMbAjDcaiGH9smj5I4DpleS6frjCiul8BuziKfaLfUEllzpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZiiS03kQ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEAA606A32F
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 13:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDEAA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZiiS03kQ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f59c999af7so1513715ad.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 05:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687666; x=1798292466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QXQRsv8/0ZpEsktZp/bpWr/AG+HDwkXuDXow/nvE1HU=;
        b=ZiiS03kQ3Ay7T+8c0kJ6iA2EFheGT9bekrvNmba7kO46r5PZXk1fVvKkcRCX3IhVmf
         7COc37Bv0+jrf9qKpuZRiK+oYpYQB+tyaeXYv1CEceTcTqWbw4Ak9myPrUR6EW9SRajS
         +sHVo9ZWjX7XOu3Qq0Dy+pE2+f5ypR6eIPo7cnPe2I9SgcotM32k7gpQuk92af+mIN8q
         H9lNZn8zxjIby+zmUeid9iyqxwk1gHIAf12tBqLUtGDJjD5ai2ZWgetnNVvhY58J0kPR
         M+kWdPVb5xNgs0SjDIMN5srVqJUM1qLQ6RgJwakO5dZLg9UtbPGQIc3uiVcRAAdTfOqW
         ZzEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687666; x=1798292466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QXQRsv8/0ZpEsktZp/bpWr/AG+HDwkXuDXow/nvE1HU=;
        b=D0vO3PYaJRzwKObZ/H9eh3zCtJtLjTP1gygN39oejGBDvoJAQANra5paWZ4n2/LsgG
         cuAJDVk08JM38MA6/PRfko+20I0oAd4Z8ckG5zu8SO3OMjzAt/DvJo3JG5+WSAsp6d6H
         3ZvHUIPyyKwkgzJA+wvRPcn/vEiJSXvOfQNSHwXwl0cd/2vGvYPQwiHCLTcRcbsRnmkM
         DxQPjv6/0zde/GKryST+sxfiDHxRlVZv9gTTufVQcmZeK3UdTWqTcgQTwh/heAWfIP41
         xUX0CVsxjF0pL4eAos1KPlr+QtggWbONvMH1tB5UEAyPXZwTLkE/SU1RdzrYQr5vUNFH
         1rJg==
X-Forwarded-Encrypted: i=1; AL+hErH6R6DyGtiVcars5H6shN+S+c0s7iEaxffiOymFK5DS3WmwsuQ/iiwjEiLNcof690BCYKZg48ERtNHyI8oq@vger.kernel.org
X-Gm-Message-State: AB4q+uEyPWynNJidDyUiH3XKU2wki5ujRUsFJX6RHCKIBbaB2CKIyHpb
	nJW5sCAEyGqTHKfOs+TiwxEFMzA6GyiXsugdYotQkw3e2utz+//l8Mw0
X-Gm-Gg: AZFdTZd7xq6e+F8ynsPKHDE4xCVrgM6QY3U/BXNx5FayfV/T1WzqFP0VKJIEQDeN+el
	3UgbE9uDS2LXwVCeFTvLOU3x91EFQjw45ZUBwL5T8P+KfSCpCZH2kdXEHcjFdaJXBwKm7lgMjv+
	ik8rW5xzyI0zk2/f73OytRS+mn1gy509rK9L4fvu+12pbrmWAt52j2ePFVQ7jO84aZoEi6IuKGQ
	2GCRKauFtnKWL8XKrCiSWI6DDLr/bAm8cQf2lXFoEsOtk1xXuRlsJcUL2WO4TnL5Ph17sg3pNDd
	A5nPxVT66e3PSvNSfnm2oQxD9uNpDdL3Vx0fpesUJ/Xp7HJeGVEeURm/LmOBTcrKDnqzKLDP0VG
	aAtAnIFOeXpjyEWQFFXemnOKOiiUneb7zy2L0kCf0u3JnJJ6qgYGmBUevLvP0ABNn8bkHmTB0Jv
	MMQfGEDfgaaifYt7YQP+thUtW3j9Psfsqc8Cd/nWeW/bYc46E+6TI8wXLKCQ0uq1ejYz1eovhWp
	aCs0Itd4flpHA14DCvGW2EXBvbJ9K/gNjrBc58uBfXJSzfxLJTxh5Rqbe+TMXHgcaqnmpr7Tpgf
	sU6uuaMNdyXGHQpqVEzOa2zpzmvH4OA4oGXCSfAMO2XvBaMGLuAuu07Gtl6KV4XVdoP0jPr+JW4
	=
X-Received: by 2002:a17:903:41c8:b0:2ed:38c0:3328 with SMTP id d9443c01a7336-2f58ccada71mr15751205ad.28.1797687665981;
        Sat, 19 Dec 2026 05:41:05 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19de81sm11969845ad.5.2026.12.19.05.41.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:41:05 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 5/5] orangefs: do not call make_bad_inode() on live inodes
Date: Sat, 19 Dec 2026 21:40:51 +0800
Message-ID: <20261219134051.3863686-6-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261219134051.3863686-1-zong.carry@gmail.com>
References: <20261219134051.3863686-1-zong.carry@gmail.com>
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

orangefs_make_bad_inode() calls make_bad_inode() on any non-root inode,
including live inodes that have already been published and opened by
userspace (from orangefs_inode_setattr(), orangefs_inode_getattr(), and
orangefs_inode_check_changed()).

make_bad_inode() sets i_mode to S_IFREG and replaces i_op and i_fop.
That is fine for an inode nobody has seen yet, but these callers can
run on a directory that is open and has a dnotify watch attached via
fcntl(F_NOTIFY).  When orangefs_inode_setattr() fails on such a
directory, converting i_mode to S_IFREG causes dnotify_flush() to
return early on close():

  if (!S_ISDIR(inode->i_mode))
      return;

leaving dn_mark->dn populated.  When the inode is later evicted and its
fsnotify marks are destroyed, dnotify_free_mark() hits
BUG_ON(dn_mark->dn).  FUSE hit the same problem and stopped calling
make_bad_inode() on live inodes in commit 5d069dbe8aaf ("fuse: fix bad
inode").

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, KASAN) with a
mock client-core that fails SETATTR with -EIO on a directory that has
an F_NOTIFY watch:

  kernel BUG at fs/notify/dnotify/dnotify.c:134!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  Workqueue: events_unbound fsnotify_mark_destroy_workfn
  RIP: 0010:dnotify_free_mark+0x50/0x60
  Call Trace:
   fsnotify_final_mark_destroy+0x79/0xc0
   fsnotify_mark_destroy_workfn+0x203/0x350

Only call make_bad_inode() when I_NEW is set on the inode.  For live
inodes, unhash the inode with remove_inode_hash() so future lookups
instantiate a fresh inode without mutating i_mode, i_op, or i_fop under
active VFS and fsnotify users; subsequent operations on the stale
handle still go to the server and fail there.

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1).

An AI assistant was used to help draft this patch and changelog.

Fixes: f7be4ee07fb7 ("Orangefs: kernel client part 4")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Note: stable backports should also take 45fdbd0f3e41 ("orangefs: avoid
recursive i_lock deadlock in orangefs_inode_getattr()"); before v6.19
use inode->i_state & I_NEW.

 fs/orangefs/orangefs-utils.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/orangefs/orangefs-utils.c b/fs/orangefs/orangefs-utils.c
index 6b2fe43d612b..4d27924c7ccc 100644
--- a/fs/orangefs/orangefs-utils.c
+++ b/fs/orangefs/orangefs-utils.c
@@ -204,11 +204,16 @@ static void orangefs_make_bad_inode(struct inode *inode)
 		gossip_debug(GOSSIP_UTILS_DEBUG,
 			     "*** NOT making bad root inode %pU\n",
 			     get_khandle_from_ino(inode));
-	} else {
+	} else if (inode_state_read_once(inode) & I_NEW) {
 		gossip_debug(GOSSIP_UTILS_DEBUG,
 			     "*** making bad inode %pU\n",
 			     get_khandle_from_ino(inode));
 		make_bad_inode(inode);
+	} else {
+		gossip_debug(GOSSIP_UTILS_DEBUG,
+			     "*** unhashing stale live inode %pU\n",
+			     get_khandle_from_ino(inode));
+		remove_inode_hash(inode);
 	}
 }
 
-- 
2.49.0

