Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314396;
	b=wxrKE0+C5DkrLhglUQUUieZWXIGXsCyl27JVYzn0lIsj8jlQcV7X4r9RfaA193AcEXMa
	 TgDWKJhn7n/YG3iyvkYmxnei0wV0fiwbSupZ4qDMyS4FPT8B4gnA8L+e+wyJOSgsadkR/
	 CQylgAuhwFx7UF3PS9NLg8sEUsqHe5kIvl4vrmQAP3gu10ib160apGqaQhW1JFgb/DUwU
	 frGXVvn7KaQaX8wTKzd07wJoXn+tph7bglkBtnRK2tC9iriIU/7V/anIRtjsVnLHUJ476
	 6Mrp1RvrzlgkXa5SuipGEzOGyaIMbYbuMFCqlIhxOfMbrQ4s/aPfhTdKcmj20R9Fnmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gE6Wfe5tRnu2uZl0NZGpuqeu1GJq/eWD7gxhOiDbKMo=;
	b=CLmZaquresCCWzcAn47UpOOd033O/7F9TDiXDDcNthjameg5C6p521n3lxhiyx0o2Xv9
	 arzXTMcYXSDAJrfH1bjTcVtTp4R6T4qodKiJR1L2+BCAbJUNL73z9cB9t+hhXOWIySlqp
	 SpZUP6hyai2fq39laWouKURNtjq2K8bRUnj6pM+lcJxHhhU2i8WxH9KumdrnJxlP8pLPA
	 hMoEbc7PxaTMErJk7h3RsEmDMQPX43P0VlPmUcJ9kbaVY4MhP8aOo6cWnQh/Oqa2asf/4
	 oROLZGqkzK//omhiVOBEXrZQjJ6teBab5Tf/hs/mWZF2df0cGbO7z8S7UVR2kGuJPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwlsnuiR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2D6606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 05:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwlsnuiR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAF011F00936;
	Tue, 15 Dec 2026 05:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797314396;
	bh=gE6Wfe5tRnu2uZl0NZGpuqeu1GJq/eWD7gxhOiDbKMo=;
	h=From:To:Cc:Subject:Date;
	b=mwlsnuiRqu+noaVtEC1tQ0te4kuqz7IGTACi719ymIggpJKaCPTXltUe4TlUSH2nd
	 NgY6ZBQ14VS3IKYMe9lbZYFbEWg4MiBoGaShblgXpv0+zqkdtu+t8UG34QxM+LUNS4
	 MsS+KbkGyU9XXt63vSeDJ8jBbbOEwzFAmwfSbHKSGzvGRhLl2oZjLUzcNovMTCRej+
	 ipmKo+iSs5kLFUE7/UpwG/0qO7Tk1sjWf64rRB78RupYa2N3LMf3BV1bQZ9NcG2SSV
	 8yva2sqT0u4haYd3p52NLQ4N18G+uq7jpo73RIvF1twMW7rCsbyVh1Rsy9TIwWzYIC
	 i71IpfQANe7Dg==
From: Damien Le Moal <dlemoal@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH] zonefs: show explicit-open option in zonefs_show_options()
Date: Tue, 15 Dec 2026 14:59:53 +0900
Message-ID: <20261215055953.218215-1-dlemoal@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Checking for the explicit-open option is missing in zonefs_show_options().
Add this option handling so that it is shown when in use.

Fixes: b5c00e975779 ("zonefs: open/close zone on file open/close")
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 fs/zonefs/super.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/zonefs/super.c b/fs/zonefs/super.c
index 754f74af089a..d5fd04741bbd 100644
--- a/fs/zonefs/super.c
+++ b/fs/zonefs/super.c
@@ -529,6 +529,8 @@ static int zonefs_show_options(struct seq_file *seq, struct dentry *root)
 		seq_puts(seq, ",errors=zone-offline");
 	if (sbi->s_mount_opts & ZONEFS_MNTOPT_ERRORS_REPAIR)
 		seq_puts(seq, ",errors=repair");
+	if (sbi->s_mount_opts & ZONEFS_MNTOPT_EXPLICIT_OPEN)
+		seq_puts(seq, ",explicit-open");
 
 	return 0;
 }
-- 
2.56.1

