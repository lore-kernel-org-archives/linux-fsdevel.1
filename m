Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911424;
	b=4ZA06EBlkshO95GTc6S9m64jNhbSkaaPbVVSH6Nbl8FCCY+wUUGfF/LysQxScoCZR2mI
	 S2ITZD/UVusrA6Wn4WGwCAxlo7J8BQgZER36yyLDEZuIQXrfFMwKUpaeFbVYmg30aSbve
	 OqU2HriizfYHv5/wRk2J54lADjAajVPR77KKW7c4AQicYUN4+vb4twfZjfS0seS6FiK8i
	 06M6JPY9ZcXvF/z+iqKPjWOIz0RfqKXS4xqYyv3Ohp/qabEsUVdH1FJcpeaugse4z2yZ8
	 JkBtUZ9f7qjcqN4HFsV8d0e6GvqUwmA7zpM8MsMsGh+O7zqHYogicgADNYnOMoAl5/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911424;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rnouFeODiTJTXy7YnONMPf2nAiI2+8RHTp1X6E097c0=;
	b=GSmNOn6R/s5/7fpzwcSdVJ06tpT01xkGuubl6Gz3PT2wMZNYJGlE1kZSoe5RGmUz2smR
	 yRFaT264ZBNMfxWbbi+tGT2FIbV6nIyErGk/lIIH48xlPO5YkqsnlvXckdcIJ8+8gxCgP
	 sVGoq0WUamGiWDeBtiKXuIuuSRKZXML+7cHpb5ysPmpOZVWxpHp6IIX5oMFS56xkEJH0I
	 L4I2WhjNe8ESrEa9KLOpzgG+5Yd2/X19M6oIkT48xUZGpknjhUv0LOBAfBMsIyQunLiK8
	 xbcXU078v1Sl7Gu/RwSC3q86CGVkpEBk+x4B67ZG41Rmv0SI8+4TFplOP7mKc9QTtkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XksVFiIa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAEB606A325
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XksVFiIa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 426231F00A12;
	Thu, 10 Dec 2026 14:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911424;
	bh=rnouFeODiTJTXy7YnONMPf2nAiI2+8RHTp1X6E097c0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XksVFiIaTBQU6aDiWKXHq/+AASerVWfU08wmSk2HlWTM9b1NYB9owAR6vV/+BNOZs
	 YcWev5wV3g2VL0kN+kbCG1UFPshx802oIcHIWztV1pNMUNMWQDPbCqF91BRApS3R33
	 3VVvIXnFr/ZgeJ71UTgygQsHtSLKiHGvJeV3r2T4NZFn6kfFr2GdcuSp1cdMfMNM+m
	 51dwtaBgojRXw9t80rIqnAvHhwB3CbY28P/foWjemyTCP2V31r+3nrTaKLtyqhlANu
	 0PXik4LIjE206PZA4WXJsm+0tw6vnh01SacrOljfr9BRIQEKnG8ZEPHN3fE1ti8kbl
	 RcQrkIMyE353g==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:44 +0100
Subject: [PATCH 30/32] ext2: mark a directory when it has ended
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-30-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1674; i=brauner@kernel.org;
 h=from:subject:message-id; bh=LT5srtMz9Pm5H//2eGDMcGnwGJkLeYKdcI59H3gJH2A=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGsasQCjl8knzHpgH7T6JPMv9HvGpYG6QXWh0Z6foE2DkAMci
 4kCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrGrEAAAoJEI6wVtU+7LEtQCMQANuP
 DuzdISYTvbS8u6PIHmGlfip7ibtlZZtTwWETGTw0zrsVHl7wCn3HoIL6ch8L6uBIHUxXto1Fgoo
 seeWX1ab0Ii5WeU/B+X0fJiZtaL4NK8+9ov5t/ttgZgerbxT9X9fG+M+DGRp56qntP5tcKmWYL7
 PufOC9de7raRfgzSXln0IRCFicQ4VuMZUgpvXF1Ex0PsY2GbAWnsIgTIEslHho80aiFHn9rlocY
 37MpbXtvDnm3CJDY94ZaseNr3rAbxS7KU2h+xvj2EmAamCqdgdNEUPa3G3BmT0nnUGM7JCpMvKh
 a097G0rXGCLTIqQs83jCMOkJ/3XyOs5hNl2ejZEfgTMODJVul873gGFVolT6f098xJlPMYdVEdJ
 y213k60upXdB06R/AAB/iOsZWqL1CqUP7aMTrLzPEvqJNvvp0vORjyDGtCL+njJsVeOv3r2WYB4
 g3H61dZs5xFCDO1juPep+tXgTrBtXZNWL6lOGsozjaaT76Lif+aXiPbLT1bfLG3KEhLN/E4duUx
 /6VYkQiU8mrxpy02pZ7qdGrv+owpMZZtrpjhqm+iGWXxTWSKnays9q4gy6Tw2tbU7NscmGg81O1
 aTSdqVRTaAgwOmXZY5ExpKwDJL0uicCtg4SjLM4TV3fn0/HW8JYv/JXmoXL4Pb48nVLf7UAbr1+
 VdqLo
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Set ctx->eof where ext2_readdir() runs out of entries or starts past
the end and opt in with FOP_DIR_EOF. Positions are byte offsets in
steps of four so none is INT_MAX, and generic_llseek_cookie() takes it
as s_maxbytes is above it. A directory of more than 2G keeps its size
as its end.

A caller now gets INT_MAX at the end instead of the size of the
directory.

The place at the end is from Linus' test patch (cf. [1]).

[1]: https://lore.kernel.org/gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ext2/dir.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 5de32c221a83..58a5f9553d16 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -267,8 +267,10 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 	bool need_revalidate = !inode_eq_iversion(inode, *(u64 *)file->private_data);
 	bool has_filetype;
 
-	if (pos > inode->i_size - EXT2_DIR_REC_LEN(1))
+	if (pos > inode->i_size - EXT2_DIR_REC_LEN(1)) {
+		ctx->eof = true;
 		return 0;
+	}
 
 	has_filetype =
 		EXT2_HAS_INCOMPAT_FEATURE(sb, EXT2_FEATURE_INCOMPAT_FILETYPE);
@@ -320,6 +322,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		}
 		folio_release_kmap(folio, kaddr);
 	}
+	ctx->eof = true;
 	return 0;
 }
 
@@ -728,6 +731,7 @@ static loff_t ext2_dir_llseek(struct file *file, loff_t offset, int whence)
 }
 
 const struct file_operations ext2_dir_operations = {
+	.fop_flags	= FOP_DIR_EOF,
 	.open		= ext2_dir_open,
 	.release	= ext2_dir_release,
 	.llseek		= ext2_dir_llseek,

-- 
2.53.0

