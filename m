Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348840;
	b=fTcToNM8l8IK+sh3vYoG9z3AmhgJxEnBbVWjdFCY2Lai19lc1yUbQ4XHsW096xkTpom1
	 jsxAIUhrK88RjKrYlMYKqFydyLkjUzRuVayrkTJ+8YSr/dSoq7JQc3Bs197wS2oLLNrqR
	 81oh0ZpidovqqcdhPs2rnbK1pW8N3GN646YiPCQJ3lv9QF5gk5wPFPEWbj4yY9eyZRqd5
	 9lTgRbWsS2xMlhJcyA1hWMvxAaQ7ryMWLlCz1oZ5sCjZ6I44G6M2Iw5+5jrpzSPopIwvZ
	 GzB3hG++3+4kxZ1fH1witUjNKhp9ZvTI7Abq8CxTk8UhiWoUuhHbSjt8X5OBNagwolQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348840;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+uRFx7bEowjgCPoeGepelz2SJsfRB6PPkjlUnsKQ6jM=;
	b=nt1rFy+EucoFnyqmK1+fhV3x4MfRo9n6FYvJK8d4SfJvqAUj1+V3Sx25knXgpUoi+ikl
	 0cxdUk36E8cLWVGVRMjOb7lEb539eNDsGecxHBZh1ub8ZMuOKnmlRHixsdxl/1uRjmhfP
	 j/OvrOIPkToR+OUkoLUuU37CLG2cimq0kyy52jk6YsUX0qSi79AwNrnV41JAhxntl8Gzk
	 NUaFVpm7RwzGqRtasZMRUmYHiY1kbs61QrrONWM+AcL5exqpzLGEdWnNF3s0VrF+LhuXL
	 o5DeQG4NW/DeJGf2W0eViTxmYTD7f302AIVsd2DwoSDgX2bsBdtKZmhv2BFuoMxAWZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=GzXWKJaW;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFB0C606A6AF;
	Sun, 27 Dec 2026 05:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB0C606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=GzXWKJaW
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id EFD9FC9358; Sun, 27 Dec 2026 14:20:38 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798348838;
	bh=Syb2D51sBn181ffolot1HqR2DyGuCsNxkqXCedORaQU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GzXWKJaW7SVVOfpkxOtu52bAjMOBgFyCxIqIWVbp0yJS9LFggt9h7hT/WNG7unflH
	 rjW6HeTMLqIMmkpVPjJfsezj4BvgRvvr66pE6lgZxvXb2dKUexgYhBJ3YbdOiwvpSV
	 uFFk994l6k2rgykWhqI/K3frQ1mtiXcDO1wqTSQyV0Wurjp4hmRP1JnRUe6SpIn811
	 Ac7onYo3uOggn6p52BD3gZ5Bjt7VOsr4rWVFuLJSYjz+cNS0/NQdE9iH1pQPlRTd1p
	 IXh28tUox3QSFP3vfmes3QGU1G3njoR9JaATvCOwTnU7kt6Wm/uLNUZ9148QS43BYO
	 k8Opl4LUaNuLQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 05/11] fs/ntfs3: do not make a hard link to a stream
Message-ID: <20261227-ntfs3-stream-names-5@snowrabbit.org>
Date: Sun, 27 Dec 2026 14:20:31 +0900
In-Reply-To: <20261227-ntfs3-stream-names-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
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
 fs/ntfs3/namei.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index 09fda933c14..d9c54bde6e9 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -147,6 +147,11 @@ static int ntfs_link(struct dentry *ode, struct inode *dir, struct dentry *de)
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

