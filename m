Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475491;
	b=ClnNFPfiwzqIa8jewQXajS4+gONqx/6hZvW4aBUJCk7pdNa+EoDQCLAxe6bedDOdlXsj
	 tWZ9hk8EzPuWAyvFnj22Q0ffgVicBlGsmFdDH4zpvswvstdh2tLjKdWt+Q7DtqMEEEe3N
	 4zoQMbSKwuadhhD+Hu1jyZZmZ3+nXvSj9+nZoW20y3F8aaHqVUd/6L7nsPhzFNJczpm0/
	 i2mN8pfF4IfF8OpgIgVKKFhTuuO7k4tiBVtRAmwtYT3fHSZknuo55s03uW1i8zxAS9E1Y
	 79hefmg5aq7OcAJrEUegZONlceub4Lmi1RS2BU/MrFO05UVli5zoSR7T+mzhzhxX3iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475491;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wyeLZ4grPUzuWFVugjElG3eGfM8ZrMLeKUWrz95zwCM=;
	b=DuaQ8Njvb27GcKmGd92NUJqGwKGS3CKq9ywQGi20eju/qXN9R0MFTGYhaEx7Men3dpsW
	 OjAzPeTdIWml9zEW/GMt/enaMUG+h9TEaLxRBtNgl9VtT52x/qNRUTDNkbF4LPo2fD4dt
	 sRA/G/vuLN+j+MufsdnIbVa2tl5VaA2huZUB/vlHYBsRbzsWGyak+23P3/CAoL7wn97Si
	 fKV/32o94ta3DCrpDPEiCm5LeRrqYPbnne/FiW5YGhPGJwfAmQ0wl8LVCkv8k936o/c89
	 xDXENJFS0w4uhKSG0akh8oY3vpUlZ2x/lZOl2FRHJppbfJc8P99BYwWxIZUGw2h4RUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="TT/alqUK";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BCE3606A689;
	Mon, 28 Dec 2026 16:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BCE3606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=TT/alqUK
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id D2952C9358; Tue, 29 Dec 2026 01:31:29 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475489;
	bh=051YZK0cGV7+092gXw2wYk/2hJ5CqkHDxwT4z3m7hKY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TT/alqUKkc5nMPLiilEel4E3Hv48FEzDYIunIAzmsQl7jBSQcq4oBQcB9DwcY0zhG
	 1zZ+zL1PRvnUvXIyspxAHbHeW765hjQhn33Em2bcBErOrgDMtJe8RiTyq/lgs0FODW
	 jLxcsH+qJfBjlg4U8DQtYvchvbF5V0NL7TTed+gVBroru5Eatu1s93sBYGhXroi5eW
	 1nZ9uDT2tkhWUauxh5/U1JbyEq8vYrdbpY2lAWAjIUpmK9CCSHqRhdFKEVXm2bMJIw
	 7epkDt6QfZHYV/mq2UFBW6OAdY6L8kIY4ONMZ0cyqYP7I8lkH4EOblu/coQ5XajhnF
	 DvOS+bCzEAiQQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 10/13] fs/ntfs3: read ACLs of more than PATH_MAX bytes
Date: Tue, 29 Dec 2026 01:30:58 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-10@snowrabbit.org>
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

ntfs_get_acl() reads the ACL into a buffer of PATH_MAX bytes. An ACL of
520 users can be set, but after a new mount getfacl fails with ERANGE.

Try again with a buffer of the size that ntfs_get_ea() asks for. The next
patch reads the ACL in permission checks too, where the same error would
keep everybody except the owner from opening the file.

Fixes: be71b5cba2e6 ("fs/ntfs3: Add attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: before the patch that reads ACLs in permission checks, not after it.
Start with the PATH_MAX buffer and allocate more only when it is
needed.

 fs/ntfs3/xattr.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
index f5e18ddf..cc14e24b 100644
--- a/fs/ntfs3/xattr.c
+++ b/fs/ntfs3/xattr.c
@@ -578,6 +578,13 @@ struct posix_acl *ntfs_get_acl(const struct mnt_idmap *idmap,
 	ni_lock(ni);
 
 	err = ntfs_get_ea(inode, name, name_len, buf, PATH_MAX, &req);
+	if (err == -ERANGE) {
+		/* One of more than 500 entries. */
+		kfree(buf);
+		buf = kvmalloc(req, GFP_NOFS);
+		err = buf ? ntfs_get_ea(inode, name, name_len, buf, req, &req) :
+			    -ENOMEM;
+	}
 
 	ni_unlock(ni);
 
@@ -593,7 +600,7 @@ struct posix_acl *ntfs_get_acl(const struct mnt_idmap *idmap,
 	if (!IS_ERR(acl))
 		set_cached_acl(inode, type, acl);
 
-	kfree(buf);
+	kvfree(buf);
 
 	return acl;
 }
-- 
2.54.0 (Apple Git-157)

