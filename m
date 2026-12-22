Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932837;
	b=4qcHYxeNVD7aYJrLYp6CSDfHBQKlfevBfyftRwBWo4Vwdeig9hkQ2FbvITQZGiVWsFzO
	 Vc4i9dgAoaY/6AMbNahKYV8/t9aSjT72qDZqLdjEMSXNtlECkSXYW/o3H+muHi4omKyRu
	 Jnrn/oATlP1oQHY7/Ji3U5fIwR6qQIC9LnfGMBlqc9G4sMLEDpibcXp+tMtWYlsJEyHI6
	 jqMF8DX7gmdGmzP/bCfwRxsqqm3zT/MJTQx0bf80LPPn5+vrA7TDmNX/jZGbFgLvzu+Ag
	 cF02Fsi8mbRTaPdQ44MOnL+q/u1FXb3MpUd0qs0WzmvXIJ7Xmq7loFxahqvpd3RcmBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ta1rc8Etu5rqHGZ7PA6qvY5qN7SAaVSAoEC5/yJjSuE=;
	b=EYSf9GTPL0CEbgY3anRPfOntyZvoOoKmvEduVsQ4nCojBdd/+YyPqxxAUWhHgwpzbgfy
	 EzT2Bbaqf1YhGA1C1TTufPHKxnp52pc3q3VzyOIL32McBMM2zgcFoeCH261BVmWSesVAQ
	 TdIA5qSkJ9IcuRZ0ofYsAyU+7zNw8rVggFzBMqI/KCYnaYOE3vDgVpA5LV6SkDrv95Lpi
	 9NeQXldrEG2vV6Elbax83LoB3rzqaj9Tp3kXOAh39mnSLF68+BfpXJJIq+3zS1YEv3xbN
	 9VIMHKrhqNKyWbV4XS6vWYz8Rp34NQhQSXQYeEE3XCoRiSt5WCH6k/3nkjwXfVgzqtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mK23YLUP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B19F606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 09:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mK23YLUP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF7771F000D9;
	Tue, 22 Dec 2026 09:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932837;
	bh=ta1rc8Etu5rqHGZ7PA6qvY5qN7SAaVSAoEC5/yJjSuE=;
	h=From:To:Cc:Subject:Date;
	b=mK23YLUP7L8B0IUPShPwRhNhsfdQoEyK71pRDbuJ2hMzgvv9IV76Mw3Xe38Kk2EeM
	 Yx6ecgWoY9VrPZfRNpqrRTWbIy+l+JLTwu+Tr45HhVHfP4de4ovlQZnu0NDUzprsgY
	 MXEUyMayoaEy6y5yXf3QrUBlf72ZQtUC5jeHvMPh+xw0KXOF3CW/CnQoRvQI4LclmY
	 azxcpD99u4uf+bvXwGSJWu/74N40YSlMUdpzrNwP6dRi7Mz403qK0MnMLr/i7DPI5M
	 e10rYAN9dG12cO8AZu9k/ikAzXsz5D9mgxQ7bWXMbNXZOHgqpQp78ohAHOQmqBEIp7
	 ebw97tCV4m9Xw==
From: Andrey Albershteyn <aalbersh@kernel.org>
To: "Christoph Hellwig" <hch@lst.de>,
	"Christian Brauner" <brauner@kernel.org>,
	"fsdevel" <linux-fsdevel@vger.kernel.org>
Cc: jack@suse.cz,
	Andrey Albershteyn <aalbersh@kernel.org>
Subject: [PATCH] fs: constify inode argument of inode_state_read_once()
Date: Tue, 22 Dec 2026 10:46:37 +0100
Message-ID: <20261222094639.461719-2-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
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

Constify inode parameter so that callers can pass const inode. Callers
do not need a change.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 include/linux/fs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5b..75626802bae9 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -880,7 +880,7 @@ struct inode {
  *
  * We hide all of it behind helpers so that we can validate consumers.
  */
-static inline enum inode_state_flags_enum inode_state_read_once(struct inode *inode)
+static inline enum inode_state_flags_enum inode_state_read_once(const struct inode *inode)
 {
 	return READ_ONCE(inode->i_state.__state);
 }
-- 
2.54.0

