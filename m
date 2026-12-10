Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911417;
	b=i0F2LIwCDu1V0KTmtdm8k6MYpsdHZ02iZHwlSHU/r9cDQS1xZ6Qa/Y/vUsJbUqAiDDiw
	 AqKHKIRRmRo8RcFi2M0r0QjGyD65y7ZJA2GH2iiuxlyf37BD8xyd0AKkux5EXz9YunZfP
	 0IgiqZUn36n/9dQZRmRZIdgJLnnIvlPrrvLCRR89UvmOQ4PYPX4657J2WgTwacQcbiMSd
	 Xcqzfvzmq+3gF2GfmKXrlHZSHHpm8SsewH1z0GPnxZDgMuih2mGclOTJMzEf58UFD6bY3
	 Mk5Pa4GnJpP/9NVGg82URT071VPPGuXdrT3JwGnBr3ci2JSZmZmiv4qGjXSugkBZiSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911417;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aaeiN94LrF27HQGxl0NJyHCdPgow/j3/4XfB/ci46XU=;
	b=XEZ6Tdn87sSLf9GV6l3vdYOzY3Zk01BJX098+8pakzzC4qv0CB+EYyXz2rsMm3ZynLqc
	 h/ecH1gxjMXlQuSsrD2tRVCg6yZbf1SC6tQKRV2qp5xvuijMGnq6hH4m0fHyLuiAAQRhD
	 rmus+PcbPhwGeVPnkrAWsr7FPME54XdM4CoWG9qDE3gG9XPdVuoZouUzbFufMEbZAX2Zp
	 sGnd5ZoK8zDXbSANb7SRQ3iUMWdH8ZTMwq22haba3A3ncVCrMa6krz5CuvAI1hq5XwPLx
	 8sqnB0wMGPUEErQtmDL4k4DdsHL6DfDH/T54gIP85cRSqHVargXftuD7o25jaKpitkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giPgbmoS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82159606A33B
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giPgbmoS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18C501F00A07;
	Thu, 10 Dec 2026 14:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911417;
	bh=aaeiN94LrF27HQGxl0NJyHCdPgow/j3/4XfB/ci46XU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=giPgbmoSc/J8OKuSJbKLxsYHTB8ADfZeC+YPwYVPXv/1MdxOhw1veyYzhaHurDCLo
	 vrjLpqnSMl9m3cLyM37GzGyJfJPC6ZNH3y0QV1ocgT1McLW1vyT9ko8/dxSjaklMRO
	 M5mXBkDSqknmkpXLOqp8u/F8BE1SMMNcBhVX0x63Z9DkgFp8B3RE8LP5hzfCMVPmKl
	 EfhRRYwruqbY6xyB6n+plQxUfn5d0q3I72DyXUDGy1DaPYFr+htLaR5d3rvbgEtOCM
	 Qy9RvTjKkiZqG7/hNISnP2jibQvvVawO0sdoSh/UMXluNsT0TYzHC+zQ0tcHwO1G+U
	 1elhDulooYJ/w==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:40 +0100
Subject: [PATCH 26/32] btrfs: mark a directory when it has ended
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-26-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2042; i=brauner@kernel.org;
 h=from:subject:message-id; bh=oi9mR4myCMhT8aXo+o3n5kUAGleeCWRAD23aI+e6hRE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrD5rF1d2BEW4dpNRTucdDM1FzxaXPV1BhDYu
 UyG3YVadMmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw+QAKCRCOsFbVPuyx
 LaiJD/9jrN6pcRAN2GVExiA4I4BCkHlMsdic3VH5LuQ1RWOH9Kn+hZ3k9KASvulG71SOo6lQMFO
 ejHUW1YEYXyEy46AmdBjAcYRCwYih3kVgI/zPp3yjEoWmSzFK3641Xe+fts+YvzO6fYxtt/ngz9
 c8LQiBqh/SBhg+WaHag/uquqh2KrB30PntxxOuTMjFuz+oTusqxy/V/sY2BdwNEsAw60ZN7duSX
 T5/9jFD4WVYFU6VRizQYQrDC3J5KEZo3kcONXcC5kNuEPdCxBZalu8/iT8HmZl63vrrTWQhoU9l
 H82dJf4VOocKmTIM52zDUDKNndovbfrhnKl0IKtEsN8mCGtri5+vX1FahGTd5dy1Egmk3+loWqo
 o/AXb941MdUeV9lum9tZ1yyYAM7z8d1PtKno+VNoDMoMjygYs6+iUVW7Grfd6wG98bIVvg3Gn2u
 ufNGlk2if3YtXFmPY8v1n6DOri7/cXcoW6bzwfF1Qn9y7mqssdZWLJNGPqCLjT/ODd7ZHp/m7gq
 fcoE5JepAokJXidCLI6kG+egCSf/y5ZdoOtLsEkCw/njlkRo/so3Qsnv0MgTayvpJRoGCmZGXhh
 bOh3QmEXdgKhQTrRiAMZQFyTCW0C0ToNM6H79TMcb+xZ+99ndjNf+mFr5/hBQ67C4vV4EnrUnNz
 wdz6YemIXohhIwg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

btrfs_real_readdir() parks a directory that was read to its end at
INT_MAX, or at LLONG_MAX once its index went past INT_MAX. Set ctx->eof
there and opt in with FOP_DIR_EOF64.

The index is the position for every caller. So a directory that has had
2^31 entries can have one at INT_MAX and a 32-bit caller has no free
position to be parked at. It keeps getting what btrfs does today. A
64-bit caller is parked at LLONG_MAX and gets that at the end now
instead of INT_MAX.

nfsd's files are 64-bit callers even on a 32-bit kernel, where
s_maxbytes is below LLONG_MAX. Let btrfs_dir_llseek() go up to
dir_eof_pos().

The place is from Linus' test patch (cf. [1]).

[1]: https://lore.kernel.org/gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/btrfs/inode.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 2e6f4d84063d..214e16951a77 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -6216,7 +6216,11 @@ static loff_t btrfs_dir_llseek(struct file *file, loff_t offset, int whence)
 	if (ret)
 		return ret;
 
-	return generic_file_llseek(file, offset, whence);
+	/* nfsd's files are parked at LLONG_MAX, above s_maxbytes on 32-bit. */
+	return generic_file_llseek_size(file, offset, whence,
+					max(file_inode(file)->i_sb->s_maxbytes,
+					    dir_eof_pos(file)),
+					i_size_read(file_inode(file)));
 }
 
 struct dir_entry {
@@ -6375,6 +6379,7 @@ static int btrfs_real_readdir(struct file *file, struct dir_context *ctx)
 		ctx->pos = LLONG_MAX;
 	else
 		ctx->pos = INT_MAX;
+	ctx->eof = true;
 nopos:
 	ret = 0;
 err:
@@ -10713,6 +10718,7 @@ static const struct inode_operations btrfs_dir_inode_operations = {
 };
 
 static const struct file_operations btrfs_dir_file_operations = {
+	.fop_flags	= FOP_DIR_EOF64,
 	.llseek		= btrfs_dir_llseek,
 	.read		= generic_read_dir,
 	.iterate_shared	= btrfs_real_readdir,

-- 
2.53.0

