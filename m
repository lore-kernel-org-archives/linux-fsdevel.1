Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836783;
	b=paVMGbcKS7mpQWcA+aye4A/7DxduV1crt5FQfOTVOdoJzICyLQ/CiJB2630KXjkWyImg
	 n2KeXeqQ1jTbx6aWgGox3u+mtPE3RUPoLwNkaFXNcht8hnir3lVlU5PC6D7/0V4AOlZGo
	 BMWto6mL17wUIAngIi01eipc9x7WUMsUlCLEqbWXrBjxbscN/Xp7OpnqlFdLNtyynvUap
	 J3uD+pppyUMnzPa06IP8F9kgzy7rqxJrb++xU0iGBmL2klkFmUnSDEw8YLRYBgl5EZTvE
	 4+7F04y+t5WCjrXRNbJxWmxJw+gvv3r5vU7Try10qAu5ImS83dV05i2bZGZqSYXG6vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836783;
	h=DMARC-Filter:Received:From:Date:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xbFukSmIqr8JBgfIXHaxbOS/H2a1RjjuBH1RjvytKuM=;
	b=wXRPjwOQbG2crC4m5bafCg+UwBabty67KRtLEES/J6IROgNzA97WfYRcR1+39ZkmGV8l
	 cK+WFO4pknIRYt/2jNrpxksvgAWqwzO9UyJHYoiKYfIfYrfu7d7fOnYFIkydS/scbvTF+
	 1x1bUcC9iVuASAXztrJotS4CHzOX2ssnqIltUI3XqwshFAk+l4ocD58HcXFgPfH+EqfRS
	 VpgUN2Dd8Il142Fj3oial+P8h1T+yMC5UH8TwHV4rd2LHDhbp8IkW4w7UoeYlUHGWNGF6
	 AlazMgX2Z4EihlnXL/SebX2yXzz2Iu6Cj7KKMmNPbjQLKvQ8371Fgl7O3H6Sao/6V2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1734606A69C;
	Wed,  9 Dec 2026 17:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1734606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 56347C92FE; Thu, 10 Dec 2026 02:19:42 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Thu, 10 Dec 2026 12:00:03 +0900
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 3/3] fs/ntfs3: clear the old label when caching a new one
Message-ID: <20261210-ntfs3-label-3@snowrabbit.org>
In-Reply-To: <20261210-ntfs3-label-0@snowrabbit.org>
References: <20261210-ntfs3-label-0@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FS_IOC_GETFSLABEL copies all FSLABEL_MAX bytes of sbi->volume.label,
but ntfs_set_label() only writes the new label and one NUL into it.
After a shorter label is set, the tail of the previous one is still in
the buffer after the NUL and is handed to user space.

Pad the cached label with zeroes.

Fixes: e4dff9700911 ("ntfs3: add FS_IOC_GETFSLABEL ioctl")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/fsntfs.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index 6b38a57c7..2fa1b75ce 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -2708,8 +2708,9 @@ int ntfs_set_label(struct ntfs_sb_info *sbi, u8 *label, int len)
 	/* update cached value of current label. */
 	if (len >= ARRAY_SIZE(sbi->volume.label))
 		len = ARRAY_SIZE(sbi->volume.label) - 1;
-	memcpy(sbi->volume.label, label, len);
-	sbi->volume.label[len] = 0;
+	/* FS_IOC_GETFSLABEL copies the whole array, so clear the old tail. */
+	memcpy_and_pad(sbi->volume.label, sizeof(sbi->volume.label), label,
+		       len, 0);
 	mark_inode_dirty_sync(&ni->vfs_inode);
 
 unlock_out:
-- 
2.54.0 (Apple Git-157)

