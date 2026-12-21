Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892217;
	b=mSMtYRp2vNXm0B4GP+UkccGGpAnlPfqWP8ZCyJlRWwMKXMKAedMME/+2PxETARRd6Z/F
	 RM/QTLLZxERhlDxwXRegcpHxedGWXXn4gSFma86tJC4QkuSOoH07gp9vah9QNXyzj0bJt
	 JXqXjwdKBtLFwELyipMJSchO5hYTNNI5NLfwNSM10ziffvV8+uQV51qRECWwIN/Yy/K0o
	 Dntm0MfrOpFKed9P9m7GDf4OGxdy4knNW1jdcYdXg+7AAxfG5ea0wM9yvLteuBLJtx3mP
	 J7VWIA6wtBEW5HHfpq+l3nm564Kw+hgJkSIWcvXE2InZKLM1K5JaJ7qrD64gSAxKcYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892217;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xzNKV46XPhic9lVdvZDPFxzh1g0CC/gO1AIxAKBiYzg=;
	b=AwcAaQLtOUyIuiOudHz2Oxja7cGeobAxA2zU0s/hbZ2E+bgYW6inO387ImOR0fih38Q/
	 kaY/jNwjmCTZlTxL9SZNq8PTQifhMOhhET8joPpn9c6TVMmt8Eg1yLYn+Us9/AWUHJ3Xu
	 CMDEZV/XR8r2FdB0CJIshhLNpABnSFmTbppRDc/7PmDy+oR/xW1D+qz+jlQlbhtPKT5zm
	 b/sgNgIN32xpHc5j+7EDclJnUgbvJtPXDaf2I8gp3FA4+j9YTeFC9Ra+OUyt3hgs6Xl1g
	 wsPtoVwYnAMBZTHLxlQCIpYT6yAwUtSaS0FsU9ICklpIq3EDpRYPovPElbuirStS/SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGLtLxrp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2D1606A336
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGLtLxrp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66D3E1F000DA;
	Mon, 21 Dec 2026 22:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892217;
	bh=xzNKV46XPhic9lVdvZDPFxzh1g0CC/gO1AIxAKBiYzg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZGLtLxrp8pqia4ZAHs0Z8DaDMLE7YYaDBapVWE1bb/seVnQjZbFkHM/tEXBJjHCrF
	 prQbr0NL9GxGHGmsU6KaaJxlG+4puN9GlaQQ5ZxnMzvHsb0nUpMbpUWleZzX724Lrm
	 Q+IEuiZOemg0sQg5MJL10Lfi6n+jWQilsdiyIlMU7W3MpSimbPKLdIUkUzpikjbl4u
	 LdyXDbRFgxkpDzRhwHWne9tEot9e7S3mA1SsXIUsPOH2O5v/aia3IOWn+5afyVsmzd
	 Ie1HRvFpA+XXhiPrBIZi0qK73t+OhCkm70f/36hMwyxA2agaiM6ACCVwej6Ciapr0p
	 25wzdTNNbNnqQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:46 +0100
Subject: [PATCH RFC 27/30] erofs: add missing lockref include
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
Message-Id: <20261221-work-dentry-atomic-v1-27-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=644; i=brauner@kernel.org;
 h=from:subject:message-id; bh=JwBtrf1PsXFjRij8mMf3q8YPwlCR64JbVsXbAUIQGeI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagVHLt78dARjqCyF9xLm6UlUU4D9lW0dmkKE
 kh9F7zJUrWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoFQAKCRCOsFbVPuyx
 LQRnD/9qVvs+weD30Mh8xV9muEf1UmKE6ASyPeWlsukLbySJaiHYcKaulkWMt2ahwOZkvoSG4pW
 Lae/12pjl07OHbOpFQEo/quMMX1ForiuE3ULRpIzCRWkUHjiW/Ct2leLO8GvVLRIl5ZGZBA+btX
 90+pmUqFqpY4GATepNnZpQYjT1v+DdUuj/Cud3qSr6gvqak2XurNFLaNZPzfXRv3U0yboQZDz+F
 LluljNOAxOuadAcctgHgPgPP3zuxTnoCd3YRQ7R1pt+W+U+tlPcYFKv9Ra/z7MoVnsoEjGXpWdz
 tXFHoEu6+EMlGsajqa9PmT4FdzOOtS0KY1ExkvQfn/ZhwvP5kTbTjtETHRK/oSuU96JrZ1P9gsb
 V3vTzXflVDpp3XJw21klNZadSRCPL+XHCE6v2v+GumpiKICnDSHm5DxLJD6+7hOsXei7amocXpE
 i4aAZKAMSr2NEEyQQhiW4Kn2LwdYLcmDOp955pUHH1b17ktaiIJGJoOsTZK0jmnzjUIRCFA5SnE
 aNfepLSGdhTen16ruqoG0wcChURU/OT6QyWPdiQNWnumIAKWazy4hHItjZ6XQ/b6P5wruTZaXqL
 /HeMCMLhPAXES0VS3A9BzwX+Wdn0ilrEoS5oGWUR9oObHL4CphDqXcySjlW39PTFm7qBAFggbW9
 LIt5yYJ8w+9L1pQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

zdata.c uses a lockref and only gets the header through dcache.h which
is going to stop including it. Add the missing include of the lockref
header.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/erofs/zdata.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/erofs/zdata.c b/fs/erofs/zdata.c
index 02a5342cec9d..1b3efc10f26e 100644
--- a/fs/erofs/zdata.c
+++ b/fs/erofs/zdata.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2022 Alibaba Cloud
  */
 #include "compress.h"
+#include <linux/lockref.h>
 #include <linux/psi.h>
 #include <linux/cpuhotplug.h>
 #include <trace/events/erofs.h>

-- 
2.53.0

