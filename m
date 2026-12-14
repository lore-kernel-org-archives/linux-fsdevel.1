Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258407;
	b=PzRUABqCDBVH2d11R2hUe191EqaBkSbArzbQoMAwQ2Y6ksjNm19n2/MmF+XaKsEIhSqy
	 mOd2OIfw8kNv7bOiY4WwJJsNZRjqZMAD64XUUFC1f2OBbbAow0WnZs12oppXbmm1iRwO8
	 DWwRxoSm4tsWukR0eSHm8pFGV4J3k8qzFGeyP1fTvki36baQmpyGbEnEg8ak3eE7lEeJV
	 reM4DxcEU6c14J0ZUkcz6rteReisdP0n8L2OZSlWiH7uqYlD8k06ewHgtxU7OwLMcIuek
	 oIpAOC0Yl7DGQ5UagUZzBtpjnNvbec3WJWyLulbJBxK6btJJpM79YhOC6O71T/nRG7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258407;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=k8gv1l5AnKzshOkvckwf7NdgblG/1ZwgTULKLjqx0mc=;
	b=Ek2NhJA7r+nSSnCh7dYzzpTFSSUhtAyNy/XuCHTryPY9pA4pEl2Bc3tqrQMfbyPpEHJJ
	 Qrz1N4V8T+PPTkTALKmDF6dRCtWcobxoum34Djf0ogsTx9p95cQ9B1Kla40dlUznteCgX
	 nB0iQynCE+zctYfVN8m2YYr+yLRD5M823cmQLr1/NBBMrbTTjCZKA29FBiPLlYnRwIiIO
	 q4BS4L4OwDcSe+v+BF2BksNFuy6qHPSAC/0ZLwtJI37GgJgNKU6csndWpN7qVy7n3IyCu
	 gm0C2pNk5inV9vT6mSrcWuXt2/aKh4MuMObrPt6OEhRYHpegyp2yzKLXSpfF8MoHfFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1qDb2tm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B2C606A339
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 14:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1qDb2tm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8211F01563;
	Mon, 14 Dec 2026 14:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258407;
	bh=k8gv1l5AnKzshOkvckwf7NdgblG/1ZwgTULKLjqx0mc=;
	h=Date:From:To:Cc:Subject;
	b=h1qDb2tmLuGv0osHDNjZjLmC7VpuYZ8Alk+T9Q5K+7yvP4A14s6nChn6sXOMY8I0T
	 7fJGXfgcy0l4jIcN7ZWvu5PrXt9Q3MbTcjjAQoWRCLuKgnWlniz3sb17Id5rnMB426
	 jVLzTbMWsA/ntI0LlYDvv8e8uDkay/pQcJMDI1oeTkW4Mt9E8ZClGuDtEE/5aav3yv
	 dXKH5lgirMzDbXXC0ecto/Y7KMXwRI5WLe7fy8depEFZRTi28DqHf7UCjnsv77kmpW
	 LSEN1M7ASIxZU4fZ9R4nBeY77dPLfXhKACffdmQx6k0n7YYhv05cT5v+BuK4mhqjDB
	 4DiAjyNXaq9ew==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 8C61D780043;
	Mon, 14 Dec 2026 09:26:46 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:26:46 -0500
X-ME-Sender: <xms:pvwfa5Pt5ZR8Txuu5I_cdfRBQxzZLTLCSdy26yNGaot0_t7VD2VHqg>
    <xme:pvwfa2wNa1LgQr5Sk9cxUxl2OhM2JEe-N8T0iu5BbcI6g41GiGhFzFY-6WEjGeUX5
    5VFXaG7fw0e1kzWe5uhW5f3QWDuV-_qgVhYbRsj_G5RGzmxfJKfxfQ>
X-ME-Proxy-Cause: dmFkZTGwrhuv7usGRHTaPLNKNu++xefhDGLGE1ZW4HjruDgCABQ7GIygIo/FtRgNlCQWvU
    v5wnFBDGeILhdT+cWgfmidOKHenlJ/r6QCjgmqsa7QXIq1wGBbbYpxaex7fMptvq1LX5no
    Qh6YZTYR/N/qo/3+oCGvRwu1gIfPiLaG42PHHCIc/hQYn6ihrGXIb4ZB6OadNpDa9xWCRq
    qGpo3xKgRJQ1rcu5gkeEBrVMRQDruOA0QiLxS80em/PPkpfZ8jgqI/ewmda8vnsB9iPZ6g
    LWNbsCzq3jCRPurlwZstoL5cSPg4A4MLQ/b3JK47lmpR30z1plkXLPOtkOSTDqT6VvDDFE
    qQToe9Q+zjnMExzRuSTBr0llnOCNKvunpZw4JzjE8PTxwJOqFsHNSS0IXkk56QjH+kBveB
    lJETDnaba3uCBGtrLdznw+XzEeb5seT2tBOVJnAoFSNIMSBC0ZMBjlbJ0845T64eK+owkE
    PaIgJFJ2H0e9MZ5H9Qo+mL83pVi/ZdbdCqbNPl+YOe4+x1ZgN18h94HEkok2OFIgHwAnNv
    BFtNfpqwEz0p9RwovjLfCZoRk/6meRJM7Cqehi4t5JNqCYtyDzw2d0Qocd/5HO6qJ70ihJ
    dFttLJskX5FQQ1iXd5WhFK43TYDAYaw0xMWc9tL+2iIe3stGHzFbpSSUS9Kg
X-ME-Proxy: <xmx:pvwfawtXFPtdaL8KilzxQ27CBr7RxudwszBxYuEMcA6_2CIWLUdeug>
    <xmx:pvwfa5fvuNZqbAlDdSiWmt3KcmCLBnBfNWW5Wt2M-SGMHdPzg_0MCA>
    <xmx:pvwfa9_99ue0S-qDZ1-1jC-iOFJGjQeUzyytImiJuAoyNTzKa7IFCQ>
    <xmx:pvwfa0RSiErDhXASUHkjOiFy5TMPk20oW_evl9kQHM7xD1sfMTSheg>
    <xmx:pvwfa-rzwYsjpuGn6KBNuEyPyJZLxYQ5ROopplGZObMejYoTSyuCjjjR>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 2A2A8F6008B; Mon, 14 Dec 2026 09:26:46 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ADLMOyl7ugJR
Date: Mon, 14 Dec 2026 09:26:25 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Christian Brauner" <brauner@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Carlos Maiolino" <cem@kernel.org>,
 "John Hubbard" <jhubbard@nvidia.com>, "David Hildenbrand" <david@kernel.org>
Message-Id: <20261214091555.2643-1-mason@kernel.org>
Subject: [PATCH] iomap: don't report -EINTR from direct I/O to fserror
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

iomap reports a false I/O error to fanotify if a task is killed during
direct I/O.

GUP returns -EINTR instead of faulting in a killed task's buffer, and
iomap_dio_complete() reports that like a real failure.

The fix used here is to add -EINTR to the errors that direct I/O doesn't
report.

Fixes: a9d573ee88af ("iomap: report file I/O errors to the VFS")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of v7.4-rc7.  Christoph asked for it
as a separate patch:
https://lore.kernel.org/all/20261214065427.GB7743@lst.de/

 fs/iomap/direct-io.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 1326cb0af0d32..073b599e20937 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -103,8 +103,9 @@ static inline bool should_report_dio_fserror(int error)
 	switch (error) {
 	case 0:
 	case -EAGAIN:
+	case -EINTR:
 	case -ENOTBLK:
-		/* don't send fsnotify for success or magic retry codes */
+		/* don't send fsnotify for success, signals or retry codes */
 		return false;
 	default:
 		return true;

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
