Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847619;
	b=CYtBso3bpB6/5rM/4N2rbadwFC9W9LK0OO+s/wsaGoEZFuNrikW2dxdWCIj5ABAeJdHC
	 6FyCgvxWIwiku7Ez57PKr8+tSzovn4a/1zLJuV4a77vNj9Ti/iWeR+Tl2+i/q7YEQJfQt
	 ufgl9ob9mUM9iIb69KVS/k31gENdS+aJ0TVjSjpzEpi6hdlGBcC0PXv3at1GByGjUMoEE
	 kmrO21qIib8jU0xgAMLCRA7fea3FLA58aK+XtZtBimTEWtTYujBP9PMRagd181yGwg7JA
	 URncC3VKZjswdU3IetatPXndeKPJTkM6Ke6wS8Jf54lkYn+bJQ6TNYLqwyZs7EX5HOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=cGLxHYFrzHhbY15c01da7G7FElrt67gEOpvOoADLsAM=;
	b=wqOCLS5y1IxNZJISWTRy1oeF0Df8msTe8M949SB+OEaeMprlQ6fFn9dsHYRJQYs4rMxG
	 Lno8XPi/Qdx64AguFPjsg3TmJpP3RXzk1+Njb1MFL3I73yqqbw0VJo+39F2ScdC7rxGzD
	 sSbDOWQnpUvDcRkQROUNDJPKSpxw/8/+hAbI8Dj1oFajBUszzcDvkwg0OjeQ3cr3GMz8P
	 vEDDwon0Bp9ySAG9DVY9r0N6eGQZierwlTFVTFM2yo1R0HezbKMYPwuJdE8joRfBI7mdp
	 PA92vwiScU0UQRJRiqCC9xakeWwex8u2DDqAuBJzpoax1xjKP/ZKU/KQCmMlsiwdwoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mUStBlIF;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2770606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 10:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2770606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mUStBlIF
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5804343488cso4021902b6e.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 02:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797847618; x=1798452418; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cGLxHYFrzHhbY15c01da7G7FElrt67gEOpvOoADLsAM=;
        b=mUStBlIFFzJUrw5ixs9EKw7EeA6+0y97nT+aakGIFo0fwTDSLAkglSuzymiK4edbpg
         n/ApHCrXjdt0eBB2uh7AZ8vmfd77PSzl6eD0QZlHhaiQKHsRg+QpWwwDVdChYvw2D8CU
         E0oKpxeip8pVWxdiuOmpvO521kXm70w1oX8hS7niqonVz9twAMV3Br1mhkcTXj6QXxdr
         4mp04EEuVP2Jfv+S4KQOYfU6im6RZPlcrhH40Et/esfwWJ2nahONR+oMhWPHzYD4VS8w
         vZmDIiXCbYcx7lcvfn9c/2wYpLLLZxUrlrolJYOYtYvq03dzdldMZYjA9srQlhmKMV74
         9gVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847618; x=1798452418;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGLxHYFrzHhbY15c01da7G7FElrt67gEOpvOoADLsAM=;
        b=Wjxw60kbbUQsJnJvPvlDcVEK/wJ7PN76gBbgGlBtt44/wwoTpsP7ysnLsK6m3bniyS
         szUxRHBo3QiuhZ0V5AWE3mrCw6N0XVUjj0uLDADihXWOA18KMLbE9aSrz391SvBQjeG6
         0lLbNN1XU9TKQkZRic5p5dFmAaD6yenotKRBTUZMSepNpLSlOrLw5zB5lKnSYfIV2Fy6
         RuKgfsNq10p5VPvq1YoUbdtG776rFjMoHvqYepMyp0X1zcaXF7YuQwd0fDCqyMF6mQJs
         JmyqQu1xvOGG58L9TITl4ncE4p10O7ejzRfJtpOE7i7WsfSVnXeronsMyuHiWkYtrDV9
         +X1w==
X-Forwarded-Encrypted: i=1; AL+hErGmum20/kySbxCdVJ1XVpgmaoFMggGi54eRjgDr1vr/smbnbhafaw0w65JVgybpmm2h52pzvOnkO/gRhyEt@vger.kernel.org
X-Gm-Message-State: AB4q+uFawiThfv9IhnQmECsDzue+XHRyhiUHya+NiRJd4Av8RzIBMghs
	WklAtxYCoYIyDFp4eyPZ1QdjVHZ23G4as0y60ER7gJHMXRUmKzfUiM+cH4z+3dyGkucpkF9fgVO
	escEzR4BhV6tX1XN4fIQF+8xGlDtFAw==
X-Received: from iosd19.prod.google.com ([2002:a5d:9653:0:b0:9eb:3fa6:6257])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1904:b0:4fb:b543:dc3c with SMTP id 5614622812f47-584ca097ec9mr4853131b6e.5.1797847617457;
 Mon, 21 Dec 2026 02:06:57 -0800 (PST)
Date: Mon, 21 Dec 2026 10:06:56 +0000
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221100656.2133307-1-zhenwenliang@google.com>
Subject: [PATCH] netfs: initialise cookie list heads before the allocation
 error path
From: Zhenwen Liang <zhenwenliang@google.com>
To: netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>
Content-Type: text/plain; charset="UTF-8"

fscache_alloc_cookie() jumps to nomem if the key or aux allocation fails,
and fscache_free_cookie() then runs list_empty()/list_del_init() on
commit_link and list_del() on proc_link. Both are still zeroed at that
point, so freeing warns and then dereferences NULL in list_del().
Initialise both heads right after the cookie is allocated.

Reproduced on next-20261218 in an x86_64 VM: an NFSv3 mount with -o fsc,
failslab set to fail the aux kmemdup() once during a lookup; stat() of a
new file gave the WARNING at fscache_cookie.c:58, then "list_del
corruption, ->next is NULL" and an oops. With this patch the lookup fails
cleanly. The failure needs the small key/aux allocation to fail.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 7f3283aba39a ("fscache: Implement cookie registration")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 fs/netfs/fscache_cookie.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/netfs/fscache_cookie.c b/fs/netfs/fscache_cookie.c
index 5a226f9cbdea..4e82d6cbde26 100644
--- a/fs/netfs/fscache_cookie.c
+++ b/fs/netfs/fscache_cookie.c
@@ -336,6 +336,8 @@ static struct fscache_cookie *fscache_alloc_cookie(
 	if (!cookie)
 		return NULL;
 	fscache_stat(&fscache_n_cookies);
+	INIT_LIST_HEAD(&cookie->commit_link);
+	INIT_LIST_HEAD(&cookie->proc_link);
 
 	cookie->volume		= volume;
 	cookie->advice		= advice;
@@ -359,7 +361,6 @@ static struct fscache_cookie *fscache_alloc_cookie(
 	refcount_set(&cookie->ref, 1);
 	cookie->debug_id = atomic_inc_return(&fscache_cookie_debug_id);
 	spin_lock_init(&cookie->lock);
-	INIT_LIST_HEAD(&cookie->commit_link);
 	INIT_WORK(&cookie->work, fscache_cookie_worker);
 	__fscache_set_cookie_state(cookie, FSCACHE_COOKIE_STATE_QUIESCENT);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

