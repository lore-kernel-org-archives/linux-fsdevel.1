Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475480;
	b=leoqHXadcnPB58LI/xTme3mPvr2RpB6y7jDsLLekRNV2XlPl9CSBJXBIaH0jd+4di8rx
	 Dhu69ZKkX24y/dig0OPGgzG4ETLm/QgDO4DgoN/WWngOTEF0byiq5deiin8YE3s8IaQZZ
	 2Kf9SYOIwYmJIU+pY1eLnR7qN1NwvhfpRs2qw+EoJGvgkeiaPJdzQdDPDDtstKIfET3ti
	 Qq1GxlB0pDR9Cy+ld0oNU7BkYWsAJVmAWK8OLdj5akZLrUo6jPPyIxQ3KcfwNS/Ubgw7p
	 XGDETdXSf+yDK7ulY1xRD/EJUIB83e8C+5vmY60fD2ySCl/nIRnB+DH2WpcjeNhGqjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475480;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ehx22JtTI3R6E9DyRyX8dcaLjC4Cq6w98gQbhQFd89I=;
	b=X+wckG/BrvYsq2wBSdN76eEzBHcatw/cMt9M0UuhX71b7Lr2frYsBF/orPu+aY62LPJ4
	 r7JxtrEqwHUTHilTR3acdgXDY5j0ZqN4up02qLtd1PgRaLJ6luf58LV7cDQOIwlozzlNr
	 O90xLYqBuTrnm/yCNFPFwWGtSJT3QCiUh6Td7BeLEUwHtaNKHQayVLj3wV6evqAhYNsaj
	 e2fedRTvjdItmH+aD4OGqRwV/6YgSXKa6fg+5clPnCDgrza6wPkaC19fj4J4wqk7CJ+Mz
	 rgrVRjBSslZ1SIF0ppnBEgexiWDQqBfdUD2MtqOqcQ2jNIUROymjClxSKNrhdTUJTaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=QZePFtfM;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09B4B606A686;
	Mon, 28 Dec 2026 16:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B4B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=QZePFtfM
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 4FB71C935A; Tue, 29 Dec 2026 01:31:19 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475479;
	bh=tCyeNIjVxQkmmBmug2iyxEawr9YtEYKX4o5zWxq9XiQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QZePFtfMNTM/yGR4OA4xwpdZBuZqKJmmaMSadr+EGuoq3qZH9OjgKC3CiMuRJeufI
	 PDaMNPkgNNCDkTSioY77MCZLQu+zyDsSxGcfHMOVsIY/jcsrt1viFzhopD5ZqZN+9V
	 NLzAAZi16epkPfh4pujRqzZwB9FLcz7RP9YPaEoQwGKHaQohh0+M0i5lYKNYKBD5GQ
	 /VVvWzbiyqiTUgmnZ03QC/fqxcQT4K66C+lK/1HQBUt2K5RwfQ5JrBrybunhwlTWJF
	 sdDtZJZWbqXihWHgGq6+b+Bi9YRRMDgAsO5nNG8UfN7gk++aLtGYKnACleWHfBgnkV
	 XbGlNT47nTFTg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 05/13] fs/ntfs3: do not make a hard link to a stream
Date: Tue, 29 Dec 2026 01:30:53 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-5@snowrabbit.org>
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

"ln f:s g" succeeded. ntfs_link_inode() added the name "g" to the record
of the file, so on the disk "g" was a link to "f", but the link count of
"f" was not raised. In memory "g" stood for the stream.

After that, "rm g" removed the stream and left the name. Once the caches
were dropped, "g" could be neither opened nor removed, and the volume was
marked dirty.

Return -EOPNOTSUPP, as ntfs_rename() does for a stream.

shaos has reported this ("hard-linking an ADS leaves stale directory
entries").

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Reported-by: shaos <shawnq1@163.com>
Closes: https://lore.kernel.org/r/20261020003556.1011183-1-shawnq1@163.com
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: no change.

 fs/ntfs3/namei.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index 032796dd..6d30cc22 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -155,6 +155,11 @@ static int ntfs_link(struct dentry *ode, struct inode *dir, struct dentry *de)
 	if (S_ISDIR(inode->i_mode))
 		return -EPERM;
 
+	if (!is_ni_base(ni)) {
+		/* No link for ADS. */
+		return -EOPNOTSUPP;
+	}
+
 	if (inode->i_nlink >= NTFS_LINK_MAX)
 		return -EMLINK;
 
-- 
2.54.0 (Apple Git-157)

