Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819300;
	b=Kol/ukilTrIpUXV6L1WgHIcFShr9tLERZ0U7ZQNYmTkpIarUziQdEzBY4/Hh67Uw9HLa
	 EOjPp6XLtfBh2cpTC0jtUuAEaXfm+9RXUzFBYKV+brSU0Ujz2CdaDJ5H3dKxX9kM6C8JW
	 1vjfAeSKRJJATTmxQWqkGSvCeH8V6L9ydNl2sWwFLclwZ0UnqBLaU8DANqk2FjIwDbR1W
	 XwTGF1/t57W3jZh52JWIoDM7eExtHn4LrUtOTHwS6jYKlIgqvupGvCqxfLUXU4cBsWMOn
	 t/zALC3fKQ2olbq+AwuZw8jGMvJhTiD4a5lXQpG4GwEOpqwsaT2tRjKvgWkY+0UtZ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rr9eqtTStWsNbQ/52mRczQrz3u0ntZ4BloKWZXWkQBw=;
	b=J96RhazlyPIF+hfKnKoIZWHqk5cZ0SsEpKeDk1knWATjYdggN3LmxKeIBsbw6hEaBtk1
	 KXoVy5NH9HybL5INfMzfyDLW/tAaN4z7UY+GfPxnWJmQ4c97ItCsbCT14MHqu0UDeBmQx
	 r9RHzNbUamCgaqL7GFl4TSVdf0EqydoIXXzn95sbZmn3iKTrCXVUOLINQlTsszRexI8pA
	 eB1Epajyw4mNgmtasIeUG3jZpWBDUSoiz73F36gQLKW1o2WLrXpQpbaofz/Vt3iu1MpSb
	 TdNjU4OZh/pCIgloWgk/CqC0zviG2NlnO9Z8IaSAi3E5imiMj8Bwgf9iem8rtTMZGog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH2eBZkS;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79838606A32D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 12:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79838606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH2eBZkS
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso2927795ad.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 04:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819299; x=1797424099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rr9eqtTStWsNbQ/52mRczQrz3u0ntZ4BloKWZXWkQBw=;
        b=QH2eBZkS5MkEckTZsElAehfYcyMkv36KMK+pAq6p70LJ3tX8WxAQXPKZ0haSY0zJ6X
         k0AXkc9saqTAcJpEY+Te7FQWiJc1BzZWbU6FJz4OuM0qH99RmcJw7JQNv4c1ufgfLskf
         RTgjn2AyMR6WkBriYzOWJ0Wq+jZaqF5MtvzHDdBlzQZWAmjuBtXFJMARCQtO2BYo2nw7
         wS/ky7tX+Zq3MrvjC/Y+7wr/Je9SBZlvrdR1Qli35riJefwOpmNChiig9iqddfPqyR9F
         J1L2renRYkjbQbda6VDZljppHU15sXCEc62GXuQIlt7YPKEX+uuHEQuwOma4jWno8Pqm
         MN1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819299; x=1797424099;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rr9eqtTStWsNbQ/52mRczQrz3u0ntZ4BloKWZXWkQBw=;
        b=qHS2pD07i9Zgo42KZTUtUB+qcXjwkSg6lv0Ao35LzxYr7uyIUuriwAzqFCsVWPOvMF
         Kafb0CWxdfyVC3GBkdUH+I8n1A+VScef8URBlC1KeONpz6gq9yXp8/roZFnZMdMelMGE
         CLlzJuXeQPyFitqJmC5fXzPlvsfRCB9iXBxivH/64kdKPh/tbxtRHot+YOrxfC8VHGJ4
         PXYDgC9gbqzs1wb2+pxTDn0tmMeaufbsgJ9SNXqhvIQhlDWm3WdAgNESiShAHFAnJh/R
         M2GkpxiinIxrHh69bTJ4LsAOt4OwNLAvvvlYFfMnQCrblYkEmOMomLcS8S8FCJq05iGL
         Ei8w==
X-Forwarded-Encrypted: i=1; AL+hErEv7EdCG2n2ah/lQlnRJ2RbY9ErOUBF3Lf0yCdJWvK7Ixj7jjeb67u/DeQh3gEZB4WWL+jzJ8/ek4JSveV/@vger.kernel.org
X-Gm-Message-State: AB4q+uFctlvFHki81OHi3vnMiQY+02OQnywAUdjcGm9U0YiOc/RJiDZo
	uOrIqDvww7uFGnXJLhsP5S+9EJRYIMCDd7ccM5kuZjjyWb2NUr88V+H1
X-Gm-Gg: AZFdTZfqROtitWDwK1+2SwP1NV1+POSs80aHnfaqYKnAVtaydr+w259Ri7O+ZzQAnfh
	OOZJi2wIVQI2fly28vVfdnFfNGiAMehFaL+W3PzN80rt44t9Eypu/UpGikULQvg2NqKydwGVQuK
	r164EIJB+yNvDZurReHNoLXL3rWjoRIE/8BG8nav5/6dFonwO1cA3+LQEBl7L9hbAL0ix/HNLhh
	GotggS3kczvkfbPzdG5UpXdOZXnIlIz9Gj8ioUuveR5FSBNLKaNsaSx/EdgDfAba4cGwHwge+Bh
	IxTXjPjITqUAFi6s+UjNzd8KsUV7k4H30knN0duncBC7GjZDIYlOlEyHw1YYsVxSIYlW5KkoYx+
	nuJNLjY5ggwlWSGdvEOMr5pTafINbXZl3e3tPhVlWCkrFtOaEsZi+T16B6uBC3e2zcT4W2wXqww
	7yrjzm0uHWCaR6cu4/62nlEYfsPTkm9+6PXH/SgQTvvfByU4iaGeVCWf9GfzFn7GT1svrMVqnD1
	ht6KE/pvvUolE1n3cvrRZkNLlohoZlmvJyqIqLWy5qWtC8Ob6XrJ7soOu7hQl80bZVtRWifKM8c
	Bg3QwDo1UaGRHPsErAWd7AaqB1Xn6ekb5VGlrLKbeFgxZXEQKBB4ZSbuzxh1hnlxcTH8zM4jplm
	3HezHBHbi7pt72lOtPKIfAjY8b/tQJu3XkEbenR9V
X-Received: by 2002:a17:903:4b0c:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f42c421e6emr29146885ad.11.1796819298605;
        Wed, 09 Dec 2026 04:28:18 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5713sm15528725ad.21.2026.12.09.04.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:28:18 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	mjguzik@gmail.com,
	dai.ngo@oracle.com,
	zhaogongyi@bytedance.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v3 0/2] filelock: don't hand out a delegation that was just recalled
Date: Wed,  9 Dec 2026 12:28:04 +0000
Message-ID: <20261209122806.87651-1-dennylin0707@gmail.com>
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

With F_SETDELEG the owner of a file can make unlink(), rename(),
chmod() and chown() of it hang: remove the delegation when it is
recalled and set it again right away. The new delegation was never
broken, so __break_lease() keeps waiting for it.

Patch 1 gives F_SETDELEG a lease manager of its own that refuses a new
delegation on an inode for a while after a recall, the way nfsd does
for its own delegations. Patch 2 adds a tracepoint for the refusals.

Changes in v3:
- block new delegations after a recall in a lease manager of their own
  for F_SETDELEG, like nfsd, instead of in __break_lease() and
  generic_add_lease() (Jeff)
- block for one to two lease break times (Jeff)
- add a tracepoint for refused delegations (Jeff)
- __break_lease(), try_break_deleg(), struct delegated_inode,
  struct file_lock_context and the trace flags are not changed any more
- new subject, was "filelock: don't hand out a delegation that is being
  recalled"
- Link to v2: https://lore.kernel.org/r/20261204024948.26010-1-dennylin0707@gmail.com

Changes in v2:
- don't lift the block early, set it only once a breaker waits again
- break the leases that are set while __break_lease() is waiting
- Link to v1: https://lore.kernel.org/r/20261116061502.44674-1-dennylin0707@gmail.com

The delegation tests in xfstests (src/locktest.c, generic/786 and
generic/787) set a delegation again on the same inode right after a
recall and fail with this. I will send a change for locktest that gives
each of those tests a new file.

Hungyu Lin (2):
  filelock: don't hand out a delegation that was just recalled
  filelock: add a tracepoint for refused delegations

 fs/locks.c                      | 112 ++++++++++++++++++++++++++++++++
 include/trace/events/filelock.h |  22 +++++++
 2 files changed, 134 insertions(+)


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0

