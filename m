Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240469;
	b=BQDLhihlH9GLMiHI968DIah1/gwg0MSsQKMs0JLJNN+jjKM2xSeSuMXNmAv416vDpnDe
	 tEkPSr9X9+vXDXZPyVoX1K5qi+D7CQBM2nhgRJ/swb3vtndSNZWBUlNN12et2+nRSn9NE
	 Bm2wGHjEDc32qCDP+DfQ+YEHe3cLvjWvl6aETG2edJoESF1vZHrQEIjVoAOnX4WqEG2z2
	 CYyIF6zDjcdOEfX0f0JeFLGJi6gRosj2RxSRC5JqOCevIOjwSMfhPzuX1sq0JXd3scAG2
	 C3J+2nzY8pcm5JC2sh22kzojzZBbWpxc9JnDO+51U6O2IgDVMOtWbdo6h13BVI4jGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240469;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=aqHny3hNS3Twe6iThQ1AGrdXgv/cN4JJAR8ilxLKQkA=;
	b=eSed6N65U4whH4Q8QBn9vTszg7w4v0oXG7zatLCgv0TIfq8U8YzamVUHKsZPd7RnXmBa
	 /UAM4JGeL/EYnSSSF7yXkJw4TiG5MKdarjO4/ECeiSjliIPEbi06lNcUoIIeADa7QVNwz
	 mqhxrHYFgf1d7VBfZnJhM3qQOs+1B7vxfl4SpJyj57ipxvsmWjsnEgSE3waKPAhupG8ci
	 ZWaz+q5Yzv4jG8wPzQ3jwxBWWYMmZ1o8eygncjFMgd76tqL2FTUG5CmwMBagqYRa2/SaZ
	 8DqBapGPPCWmysZYx2mDb0wPTU+p70co6C3hYn5aFrm1ij3yEb6/x40EFjYZb8lyRoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=lGQw6aFN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QxKm3LBg;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D126606A32C
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 19:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D126606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=lGQw6aFN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QxKm3LBg
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id F2D5813003F4
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 14:41:07 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 14:41:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796240467; x=1796244067; bh=aq
	Hny3hNS3Twe6iThQ1AGrdXgv/cN4JJAR8ilxLKQkA=; b=lGQw6aFNCIL00vTqjX
	cYJMR+tcAmrkH8ZLBE/eFoqakOgHxD1mVsGO5DDryVXmrgiQVEHSlV/GX5qixKlZ
	DeGWhxB7M6adAviiOFjTEbM/9NbD2ERfOuYHCA2WJSNWhVk+Xwx2ni6TFG/saOUa
	Pr4n734KtG5JkQghoiCjDbBvTPVazLtLukFpPLImRwM6iA54RaRbjMHsYp5zBnPR
	42NFFSx7t3WpAFkfdc/mUbHl78JgXiC/1rAdzxTllexYqTvWpkdMq7rwrvOKX2+4
	9WnrFUv8KfscPlDkmEIDgDvOHlCayVjuEQxS//o9lx86NDzxjHe00A3NfG606zTH
	YlPw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796240467; x=1796244067; bh=aqHny3hNS3Twe6iThQ1AGrdXgv/c
	N4JJAR8ilxLKQkA=; b=QxKm3LBg/OT//jQHZaJvVZctrjqF9XvbTfEXZNg451n9
	WHi1evb1WZgpIW/wau+eRe4jv2c7vU1Dy1Ja4ksvzbkeAXGssuvcY09IbOIlrpbc
	gyDKaPGxhqDYMMUdr5VsyL0gannvKVDgOdpBPYEHWNgTHiS2vAH4mGZeAHRKpIHz
	tdLl3I/Qr0lS1bvg5yEQNc77kJzpSAPS2BO8veeG+cikx8B5xV4G/Wp+1k/u6Ca3
	FCINQCVo2kz/5rCZ582QeC0WlZ64DwlJt1NUDW+kNWp33WZk2EDJbRn6t+ioaFzZ
	XNRQY7VPO2+KS9mXawuQHyyEFYL73Isws/WozTt2ow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796240467; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Th5wgktoHq2J1fgQrMcsuWHUkcZLQle1L1g2iV7k1+yww46
	yZqj+0BDX/0DXB3L0zlczPer8ShbAiS4mrGz9nP7Ou2pv+G0zEyJR+5foto8BXMo
	SLS1yM0lRteiYvlxBhKJvCgluKujc8z2WNLftFpOnXSfw36T0TFP853lMIsSBTfe
	JAEY8b5Z91aeSP5+VDgO7PONU0ZckArXYDH5e0fTM1R/fHlxuMYntqlgZlgShiXH
	pCn399hKbRk0uf19CUfX5equSWzadFt8o5XbfBMNTE9hHNkskQvHnAjbsTdIOaT+
	Z45lQ9i7BwnMyBAmA7+PSk359r2mT4ya7XLbMgQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:ygsPzZHtaesbxftmHcfZy2FYGFpXbwy59jKl2ilrM0I=:Co/tmbuxkRRxQv5bAhDqvsGZ05hAdgcTOIYZeSKTdQQ=;
X-ME-Sender: <xms:UnQQa6Mf9OEDE6P_uYHShCu4fnDJpOi9UqGAaMFnUVFZPbCOZ94LyA>
    <xme:UnQQazy-MOmFp08DoV75cv5H7m8ZAchvBNVa3cLUv2tWSXYpGE9Xc6SkzvwodFzpX
    _ijhXzdldIAXrh5abNB1_BR-yzMhVMtx0HDAhQiTiZBWIuxYY784-qh>
X-ME-Proxy-Cause: dmFkZTFaLuNHKCmDhD2BA8L1mgcoMmy6BvPUUgkfoOIBomTaegByOv+KuwcI3IKxMKRmXq
    XS+C9XnrDkhh81Y7fe4upMCVO6WpcGJrLOdqKm0bAMGiOOFmm1+t4BPhH2v8wbOyudQlxK
    2khxDg1MQtPe6/RPKJNHjEmnbGAoE5SSL2F1B/FSmWSKvbbpuYHJ8OS4iEk52T8hBTIOLl
    T8eQMgRvObZ1kZu14KgEUEW+6gf/6h+Eq0wqTIKmjQCnOOHtXLNYZnDp1L6iQDKuklqHT0
    gYUp8D6ZHrRBR0vZHyjLhT5PrvQi5wHN11TR0pW3OvUqeP+UyY3wSf4B6HR1CoasJLqGY6
    +cEFh1GypM6NaBB3OofVLLQMteISPN+SCwYJuv+LoXcgXnURXRrENDVMfk17xPHlTX34iK
    tcjkyNrqGTCeKc3mCyOBIZTrGF/9b+n71a/Nn/0in8pQsCT4bXjOZVkG8SHF8B6vnYFfzo
    3Bh4jSb2xtyb2uKWoi/AnPE+AkeUUx51Wj6H4BRFDMoAjOtKTu2A5t93gmFF/bOaxTHsRN
    1qf4vQaC8EeaJlyNJdl+pn6eQyPt/HQ6J6Zt26KAfPYWZPu0qnb1G9KnUcj9S6HKGVTKhz
    taXCq223tms3xtjYYF/SIPNtBMlrTy+tAKI580CEBRZ4CYFpzfCOI5XC4Tkw
X-ME-Proxy: <xmx:UnQQazxkqxoIVQFD0Yfw38L7f9cSMsHm8BjOq525SKOGjoslTP-BOg>
    <xmx:UnQQa9iZJcXqh0XsLxDSKK0Cd8hBZbC5_KrFsXVgp5kdqYlC_CSVmw>
    <xmx:UnQQa_lsnsciVw0rTkosQiWSApFJaGyDbt2TXjfbuIAgwKSvJ_IiAQ>
    <xmx:UnQQaziKl0ZP-uVbX_mhNcJwpLgajvRfTeag9F_VGu7Yq9vLZy9zYw>
    <xmx:U3QQazK75oKaNxz0MeoELKN6WqWijWnOTEpF8gtRCk0jXTwua9tWLDuO>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id C460DB6006E; Wed,  2 Dec 2026 14:41:06 -0500 (EST)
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
X-ThreadId: AdewOW5Vc26R
Date: Wed, 02 Dec 2026 14:40:46 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Tejun Heo" <tj@kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>, driver-core@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261202-b4-kernfs-id-wrap-v1-1-99d9a77c1300@bacik.io>
Subject: [PATCH] kernfs: don't take a failed id allocation for a wrap
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

After one failed id allocation every new node of that kernfs root gets an
inode number above 32 bits on a 64 bit kernel, and the 32 bit stat() and
getdents() fail on it with EOVERFLOW until the root goes away.

__kernfs_new_node() stores the result of idr_alloc_cyclic() in the u32
last_id_lowbits even when it is an errno. The next id is below that
value, so id_highbits is incremented as if the low bits had wrapped.

Reproduced with failslab on radix_tree_node while making cgroups, the
inode number of the first cgroup made after the ENOMEM:

    before: 0x1000002c0
    after:  0x2c0

Getting the last id once more is a wrap as well, and the stored errno
covered for that after an ENOSPC.

Fix by only recording ids that were allocated, and by counting an id
equal to the last one as a wrap.

Fixes: e23f568aa63f ("kernfs: fix ino wrap-around detection")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/kernfs/dir.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 800af10d9511e..95563c73aed78 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -671,10 +671,12 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
 	idr_preload(GFP_KERNEL);
 	spin_lock(&root->kernfs_idr_lock);
 	ret = idr_alloc_cyclic(&root->ino_idr, kn, 1, 0, GFP_ATOMIC);
-	if (ret >= 0 && ret < root->last_id_lowbits)
-		root->id_highbits++;
+	if (ret >= 0) {
+		if (ret <= root->last_id_lowbits)
+			root->id_highbits++;
+		root->last_id_lowbits = ret;
+	}
 	id_highbits = root->id_highbits;
-	root->last_id_lowbits = ret;
 	spin_unlock(&root->kernfs_idr_lock);
 	idr_preload_end();
 	if (ret < 0)
---
base-commit: b8e026b973764a52b92c0cdc1d3cf96f2abc1058
change-id: 20261202-b4-kernfs-id-wrap-99d9a77c1300
