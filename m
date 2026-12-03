Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307891;
	b=pEmmkcoYQqSkmjfUevuuXg2UjTgoXnw8pirwlbCiatrHV+cstIzp5KBPNKrm6EM0Nhg0
	 L84BEseJdmz+RAl632hRRkgP1+b3CF2AqUV2NhabULuJf8r+bR0JBoCRMDm8NRJ0solXt
	 LKL5mtpW3goLZiGMgGrnpFlN2SVrEb8fHi+Jr0lNGa0X9SbUxVWRcygdBBic2+shEmtQ7
	 rElAIN2ULnFkT8xkH8rzo9/BZjgWqiaQ8FCj/tHgr3Dorp+X/7FgHSut5YyWHGQ9mlLa8
	 ZyDheK1DvZLtKvMFU8GFLPIIus9zJWLvN5jl3MijHr+ISuq67peHVXaNilvJX5Zr4Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iSRWeBMLVpUNgYNvoDrMt9m3LD++dW0hKnZu3hasNx0=;
	b=If7TkC77KUsTiqVxqeFdYn4nc0DTPm2f16rxaVXI2KNNL1DmRjz05VOhLnnvoSiDnCBb
	 OQMSq0gPx9OjOPz9F6q1LWOQ8SmlIfFR8wr+Iqs3zSz8RWnZew1GiFmR8bjHDFNMzHVnU
	 yRp6pfgyN1Sc2I0xWZbG5bP9x+M95t1/xIo2CjdbKadFhhD6D9C3oil/cbICJ7kNw9p5X
	 WLuYFhFu1dCZkMDgMpRBV6Kk+3cDgHgABFmk1ex2O7zhl+Cx477EKYdYhWvyWVkjZoo1Z
	 W2nH8CU7kq+DhYUDaQ2iZvyFtTNEDnfYwltfjlvgzM8XKPORCsX7SHdndBNtJL0VaYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhkBynlx;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F08ED606A32C
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 14:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F08ED606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhkBynlx
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so73931225e9.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 06:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307889; x=1796912689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iSRWeBMLVpUNgYNvoDrMt9m3LD++dW0hKnZu3hasNx0=;
        b=IhkBynlxd9l+tad4hHZIQwWpSr3Z+L8/a9mBaAUwVyjRGFR+gSkfdVcBeXHlgzC1ua
         wXVaaSSABO2clqhQO0AqHlC2KYpl+jkna4dY7alNTeW3cZ4q8c1dec14HTXcFbk74sex
         M3OKXRrBFbE+2ImS6JNOI5GhpiyuuRc7jTtvdR+ApwTPimkGq/X7gjbaookFjaTGucUp
         OFJis1BFauCE9AhdlnZ1Dw6MqId4+cDl8cMwYEjzQhU8KmPnrxpbU8t/bygWwJUJAyPo
         rUQZc4kAj2CUh64zJ5l3//DCS8vpNkk/Kzfh6QV64qwrgFeQHY7FaILaNAt4HepK2RvI
         2/9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307889; x=1796912689;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSRWeBMLVpUNgYNvoDrMt9m3LD++dW0hKnZu3hasNx0=;
        b=JRpzt+wOpm1ADtFqnldSrzZTlgfWGdReq5ZTCqkBGCRVw1SXUsSgfw9UbyKPKBfUYW
         KaZJndK/NnMFeww/KhP+J1VNcYJtLpYAPY1bylp1P6ykc8JIIMqQM5FlJaN8LAcQY+qB
         eVDASee+8HmB3ZHmtgF4cemIv9ouRRu9rGJR5im3RMlEJzpnwkT8urYyhibcZ95oa8pb
         4TzPZrAyMyveP5PR5stfHaZf84y7KrnIOXj4y047QUV3vFKnHobc3ERryaw0t6rLmoxG
         /brsXCl/GBx0oMuAREcxD1SLLsIQN+tWk2RQnyy9Sc0Wgm65ZpGjWjaVfum1fKblvyWC
         kxBg==
X-Forwarded-Encrypted: i=1; AL+hErFLPyHFj1NhIS57ecj/CJPae/6TsskY7HL0IG/u7Ijljo89nJzRtGmNzmkO8SFDJo+KoqvFJoWoJPYj0FsA@vger.kernel.org
X-Gm-Message-State: APuU4Z/EhIbINrrVrr/XjCVZm5mPS50KCqK4HTpgHxlnj3YEcFb+N2Dm
	hPLe4rr+xZqHoI+xmALuI6CuXH1qQXulEyfhu77hVhfRFlIfgv/gz9PY
X-Gm-Gg: AZFdTZfJuy9/9Vo+qIusTDg0rLAQGAMsiV3nk5mY1glR559+nPY6/VJpprQ+UpRudRh
	p55oHeFC9UxyaWuHSpnFeJPLRA7vlepl/K4T+2xuTthvM0Ix3ONRvBn9coVidEHY/dE9Ziqtk1v
	PkrLkXQz7tEG504OqZn2GvWx4K3FYg6AcTWPmOU5WP3LHhHHs3RhekGiTZMQqtmbzW8bGEYtq+7
	Krct9Go5HI4R0Lp5GHm1I/cswGsp2KfYJEEOZKu2SkCmGar6Lafvjw2cgA5oZOuQb4Fv66Z1sxx
	ocHgy3sSvcfgqiJdrppaZHZl8A28+pZ0eH8au7C4ui/mGLhZOdyzoFO4WJw1Lq7mKF+mnRvHjv2
	QHLlu3I5pftyXRe6iTvGgEJnnrfTVGx3oXEW9WMl103MtrYVv38nEHBkoHlIHgS8vxyjBjByarS
	89JtGTg+KwUNIhCFn7H44YxIrLwhtukC2MrfXHlY2ytIulsskQKQ45RPFt7IAeECNViplAh+EoH
	zO+i72sUVkNf7iH5Aq3/a8fp3C/knVyLqMzWhdBSiSn6ye+7ue2Q2An4fpNDFoi61F0uJMeSEpb
	H/zJ/C8QLawKMJ5Cq4MtoqCHsjoqOsWC0cqSLw==
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr855087885e9.31.1796307889204;
        Thu, 03 Dec 2026 06:24:49 -0800 (PST)
Received: from astra.termidesk.ru ([38.74.72.197])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm82302335e9.8.2026.12.03.06.24.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:24:48 -0800 (PST)
From: Timofei Novikov <tictacnumt@gmail.com>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] udf: Fix endless loop in udf_readdir() on iterator error
Date: Thu,  3 Dec 2026 17:22:01 +0300
Message-ID: <20261203142201.321453-1-tictacnumt@gmail.com>
X-Mailer: git-send-email 2.43.0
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

udf_fiiter_advance() advances iter.pos to the next entry before loading
it. If loading or verification then fails, udf_readdir() returns the
error but leaves ctx->pos at the last successfully processed entry,
because the post-loop position update only runs when ret == 0.

This would be harmless if the error reached userspace, but getdents64()
treats an already produced partial result as success: when
buf.prev_reclen is non-zero, it overwrites the error with the number of
bytes copied and stores ctx->pos as the next f_pos. Userspace therefore
calls getdents64() again from the same position, reads the same entries,
and hits the same error forever.

Update ctx->pos on error as well, but only if iteration has already
reached emit_pos. During a rescan after lseek or a directory change, an
error before the requested position must not move f_pos backwards.

Fixes: 7cd7a36ab44d ("udf: Convert udf_readdir() to new directory iteration")
Signed-off-by: Timofei Novikov <tictacnumt@gmail.com>
---
 fs/udf/dir.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/udf/dir.c b/fs/udf/dir.c
index 425e3c162935..2cbdc0f03953 100644
--- a/fs/udf/dir.c
+++ b/fs/udf/dir.c
@@ -115,7 +115,7 @@ static int udf_readdir(struct file *file, struct dir_context *ctx)
 			goto out_iter;
 	}
 
-	if (!ret) {
+	if (!ret || iter.pos >= emit_pos) {
 		ctx->pos = (iter.pos >> 2) + 1;
 		pos_valid = true;
 	}
-- 
2.43.0

