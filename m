Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798895922;
	b=qTZXNppsnjoKRTRHQdYiXj59HYNZDoBKTvyw63DmgLXTr3RCxNOFT2oyj4gTB9LjINq9
	 WMRLtB+6j7ITm2IDWDK9LXQ8/NqAa0qGJYgFkpe6qFhdObf8EaOlmiot5EvixZPrSNiWM
	 afS/YH73YAI/t3jUBPcMhxfaEDLqXpBUjMfrcvvpmMrxxL4TFcE+Z9qqSOFBXu1Qnp2Ro
	 EuCJDXYPte6BSt9GabAKDgmCg0raTkSGCPMYVH3N2hgr7xI2uSCOTJZrDPLS+8OUz4QBz
	 FCbr2NNqCVxqZm/uvwKhMGOAXG4/iUuoOUldJF+vyq80LXkdXbIo9m0oP4bodj4Ex+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895922;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UWBFb8lupsuJgLYBpvssXcNFQiCUqjQkKPO3/5ZkpYY=;
	b=1r9xLvZyCBMtKybG9oi1sX4a5RJTWXXJn/+Ckk04+tABRaZaOxvFzMH6FWNQaSvy6CLk
	 76hvxnLDfce0F4m/xfXiHjx8xb/4piS+8lHTHdhxc9mHrK7yjB3ItnfhqZH1e9Q6Rte8p
	 NwHPWoss102eSMGZhjHnVwlfCbK8K2U+Fhntxci540R3Ep01RCLZd1us+WGlTcRcIyUvV
	 RY0ISn7XK/5GP80YpXkq42QOBeVysguJdj04ZtrwcraGpgzwJEdIWTcbPKYnoJQvtn8Le
	 4NfHwkRRMM+ioYBMSJJux2/1tYChrvNZVRjgJeZSNKN8saaISXk+X/SaNd5yTjTpu0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZNyCbPt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E324B606A68A;
	Sat,  2 Jan 2027 13:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZNyCbPt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798895921;
	b=ItL01luAs2J8piZr41yay7iENJaAl1SIZUbcJJ25ZhGKEeUoG4alXtZIgWodp8D0DEes
	 MFSCgJDJgUz90QXoWJlIZaM1axddbvnu3fAHP3ZV+i5Dh9i+jMuHb0rxqHFWn7vmR76eK
	 VTkltfcHJaWy28XYtC+FX3tzwRIpiSG2SW3NDtHIYGQqCYgWqHJmBS0iTE9wE6yE/1Ckl
	 ShFL4gfOfOFVv3BoNaKeazGqSareJjWQb+sPnMONNgIxVZPyhRy7K7gPZYXkOnPf8uo6C
	 OufMBIDcjeXHjtLTo6sv1+XZbchmfMYgbllPqjA8ghhp54QfhOr/F6DL4l+Mn0N6QwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798895921;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UWBFb8lupsuJgLYBpvssXcNFQiCUqjQkKPO3/5ZkpYY=;
	b=Ivy1hvDM31YCwqvj0CPLSItkTc2BHCHA0TxrzkWb5cQkqgXGr27/uAlK0Npl/8uLDtUV
	 xgNoCKy6L2l0DQPsxa1UTvxSeJi0UaTMc9CB+byYOYsa+9350JJ2B9dWp1Q70CS4LiL/o
	 o/F7a3Ek/HDkEs6vOneVAPPvXJlnvPHlkPDyLe2A4NXlZXpOckaj0b3KTgD7rwJCIbRJ7
	 q2FesHhJQzLfNFa62v5zUcGMASPButnSpiQ5eNypYF8ncb46sLk7uVWlJ7Ff+Jqo7Dy1e
	 D/D/R++2nP6QNGgjLCxtbM3jfXTitXqe1vdvGNWpqpknrJzNXaaTx2+JMEtOrGbQC2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 175601F000C4;
	Sat,  2 Jan 2027 13:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895921;
	bh=UWBFb8lupsuJgLYBpvssXcNFQiCUqjQkKPO3/5ZkpYY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AZNyCbPtXGLcJSGxd3pGihRPILdUNsMVyvz6mECUQ+kNc0ztICoQZpkGx8Z1QwDUM
	 wPyQ4850WEqlUP4baQCvXTnxx/+h/63O3bqY7Zc2MIgOYMssBVMPoZPTvw0l7QW89J
	 ylhkxvvn8jY8ma4bCioSyMhPvBkFBgeB3C3Gdc6Q68kAN6vRAGcpts6KzRfSXIEJxj
	 0byOBTR9nFJh7LlIwcDsYEFVRpFIq+3JA0Yj9VJ0w+5UO7qwy1oNf0jdakn1nd4B/a
	 NhzYMPFwdyZXuvmN2cdwecUkI20EtBF9gUbldUBUyKJKZTy6xcO7c1MhylndZdJ1++
	 YOMH0nLFnVRkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D8E9595AC;
	Sat,  2 Jan 2027 13:18:40 +0000 (UTC)
From: Thomas Meng via B4 Relay <devnull+txm20.cantab.ac.uk@kernel.org>
Date: Sat, 02 Jan 2027 13:18:34 +0000
Subject: [PATCH 2/9] xfs: don't write over CoW fork extents in place beyond
 EOF
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-xfs-cow-freed-blocks-v1-2-19cd3a306c5c@cantab.ac.uk>
References: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
In-Reply-To: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 John Garry <john.garry@linux.dev>, Eddie Susalla <ejsusalla@gmail.com>, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Willy Tarreau <w@1wt.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798895917; l=1747;
 i=txm20@cantab.ac.uk; s=xfs-series; h=from:subject:message-id;
 bh=vNDmloHSKBMbnvWTd4+RWWTfWdW0WtyXF+pgbKhHGlA=;
 b=A1+1tTSwu4q/P9OphFXztNINoATktQLTSJUgIyO6p5RdyCKfeeUQD7M/+ouUvV8X1qNmt5y6B
 RD8L8Cf+S3IBumwrj3D2L3/KeTBQJbOQR/ImTLeBneXCZv5gEULy6v/
X-Developer-Key: i=txm20@cantab.ac.uk; a=ed25519;
 pk=o3aPPy28tuG4WyITSANXyCc/wwDcWQ5hSlgPJwdntVk=
X-Endpoint-Received: by B4 Relay for txm20@cantab.ac.uk/xfs-series with
 auth_id=2094
X-Original-From: Thomas Meng <txm20@cantab.ac.uk>
Reply-To: txm20@cantab.ac.uk
Content-Transfer-Encoding: 7bit

From: Thomas Meng <txm20@cantab.ac.uk>

If a direct write finds a hole in the data fork and an extent in the CoW
fork behind it, xfs_direct_write_iomap_begin() only allocates blocks up to
that extent. The rest of the write is supposed to go to the CoW fork.

But beyond EOF, the allocation is rounded up to the stripe unit or the
extent size hint. That only looks at the data fork, so the new blocks can
reach into the range of the CoW fork extent, and the write uses all of
them in place. If another direct write uses the CoW fork extent at the
same time, the end of the CoW frees these blocks while the first one is
still writing to them.

So trim the mapping to what the write has asked for. It still allocates
the same blocks, but looks up the rest of its range again and finds the
CoW fork extent.

Fixes: 43caeb187deb ("xfs: move mappings from cow fork to data fork after copy-write")
Cc: <stable@vger.kernel.org> # v4.9
Signed-off-by: Thomas Meng <txm20@cantab.ac.uk>
---
 fs/xfs/xfs_iomap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
index 018f6956c..07f8ff0ba 100644
--- a/fs/xfs/xfs_iomap.c
+++ b/fs/xfs/xfs_iomap.c
@@ -1054,6 +1054,14 @@ xfs_direct_write_iomap_begin(
 	if (error)
 		return error;
 
+	/*
+	 * Allocations beyond EOF are rounded up.  Don't let the write use more
+	 * than we have looked at: if there is an extent in the COW fork behind
+	 * that, the rest of the write has to go there.
+	 */
+	xfs_trim_extent(&imap, offset_fsb,
+			xfs_iomap_end_fsb(mp, offset, length) - offset_fsb);
+
 	trace_xfs_iomap_alloc(ip, offset, length, XFS_DATA_FORK, &imap);
 	return xfs_bmbt_to_iomap(ip, iomap, &imap, flags,
 				 iomap_flags | IOMAP_F_NEW, seq);

-- 
2.51.0


