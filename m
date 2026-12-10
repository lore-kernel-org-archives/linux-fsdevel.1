Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938346;
	b=m4b9yfauFaJM+9wFw/j6KLXcYhqNOMv7cBhn18FN5yrvboA5BDgx6CH3TV19RV0xknFp
	 FZbbNHE9v40oxKfLdtq+6ZdZlME6s9MLwsQJL3UW/lYcCq9F7k16aivyd71nWNJmmyBiZ
	 +MjGmKfF1BTRzZyOIJEptK2Mhqub1EfCpH+jOBk2Vs6GcnFh2Pk39b1MJahoM5UqbLSGP
	 m+H81sU7C6JTycvI/yvUYOehfLhDQn4CtLWJ1x9EVjVW2aS+1ZgkPUiaK8knpgsiJq1uO
	 yAMoqWzutPSyuIJn1TuMMeafhATZ2uOH6x+HRFE8/Ys4owAYPPVKK61L4BEe1SgqfaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Mho1O3ii2/+5fIpkog2TVNoEH1azEECdKZNV+FxsbOs=;
	b=W0JCDIU4ENFqB4BoVWloqT3liXoTmpClWsTyTBXadOqROjNrbUElrzy3If6kDBpKUfpK
	 kX463pYk5oakCpu/lfbhyFIr5i0qWmbhUsLxjXAstBnkuDRVjsZ2EtJzmwb+vFeZLv4BU
	 o7BxikB/CXhcg8Q9vmo7AoPhZtXNoIiJr6Qc3e2/8vtoyveRYJQXsOZ6RIRFafBK9g1ik
	 xozpD/h6i7IwcHobDvZtJrwER0mHnFzBnO9B257gsnXMZR7Vi4L4URKT0i0hF8lDN1F65
	 TLYGYsQ7rM7HkMumNRD4QJ49ANgOEtwnSSxKZpPz3MDE/ptZKeWxTzEkJkHPgtpse0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhangkelvin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hkLN9l5m;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9541606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 21:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9541606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhangkelvin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hkLN9l5m
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so307054eec.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 13:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938345; x=1797543145; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mho1O3ii2/+5fIpkog2TVNoEH1azEECdKZNV+FxsbOs=;
        b=hkLN9l5mDL78h3lTs6F3hHDl7JVGAEqaTmRJdSkrG37tOCFDXhs0QbGGid59hP1NYS
         6LKkHo17UYdRyZtGEgnVLMWAu+HcxQznSjwG/JHn8wTbBQxbavMeAG6vlOig2yxFnI7t
         2rCENP7ariD7OLGbS2+nFCdQNiyRhHgc6VRE9Jz3mEvVMdv0RwOFbDikRBDuFkU3Vl5l
         IgY62ZX2qmSxF/gB5Hio2ibAsXLPCtHXBTwVKyN2xm8EE3ZZXDr0stMoo9aE5l/w1zuy
         hrMHw+EG3vdl9SNvefhzll4xkTuhtmcAxhRXlFuHWNYoerFjJLkvraDapkt0baJsQd5/
         Z7kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938345; x=1797543145;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mho1O3ii2/+5fIpkog2TVNoEH1azEECdKZNV+FxsbOs=;
        b=2I/+A45rEE/4e45Qtlyse+dRNFe9roqHLWw73UfRvrWTbN7+HJOyRi5yLKRRt28dKy
         zlaaj37ewi8jxmi+OsiUYflmMPS5TSCVK/LPkWIJIy3kJpOSRxQc/UCmMYPK3dwIMsFL
         j+gXAUq+8cgFVkXEwTs6LZA2WrOib13R7TnTKnJM1s3obqa2L/A/3P9Bzc3cWEiTi15w
         Ha4PsWjjz5st402Jof2LS6g7Zsus23FJMPDAJ3g24k2k0bQo7m8riWcRJawUZDgEpO59
         PXLfBx/1XGuWMhQr6MiMmjxhykq8uFG5O/yz5Eex3JESJtG3KUzN4rZZN2cwVtKM6CPO
         TA+A==
X-Gm-Message-State: AB4q+uFVT9D5w7ryfHe8It789m4u1Q6T9tnBoEuEYUzdjf16uwHl3k6d
	AHO3JcrXOoQ+FcYJ0O4hIvKFZGtex8zSUbBPiPoKJTY3vjl4ANsrh8xydkFd8Y3B5e9Z8PDrL8z
	0wum/ySkxyn9pqPqU6BVxb00A5g==
X-Received: from dybun3.prod.google.com ([2002:a05:7300:f3c3:b0:387:4aff:91d2])
 (user=zhangkelvin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:1894:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-389e35db59dmr389115eec.13.1796938344366;
 Thu, 10 Dec 2026 13:32:24 -0800 (PST)
Date: Thu, 10 Dec 2026 13:32:22 -0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210213222.490217-1-zhangkelvin@google.com>
Subject: [PATCH] iomap: mark iomap_folio_state allocations as __GFP_RECLAIMABLE
From: Kelvin Zhang <zhangkelvin@google.com>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
	Kelvin Zhang <zhangkelvin@google.com>
Content-Type: text/plain; charset="UTF-8"

ifs_alloc() allocates per-folio struct iomap_folio_state metadata when
the filesystem block size is smaller than the folio size (such as 4KB
blocks on 16KB-page kernels or large folios). Because its lifetime is
tied to the reclaimable page cache folio and freed via ifs_free() on
folio release, allocating it without __GFP_RECLAIMABLE mixes
reclaimable metadata into unmovable slabs and pageblocks, inflates
SUnreclaim, and undercounts MemAvailable.

Pass __GFP_RECLAIMABLE in ifs_alloc() so struct iomap_folio_state is
served from kmalloc-rcl-* caches and accounted under SReclaimable,
matching buffer_head allocations (bh_cachep with SLAB_RECLAIM_ACCOUNT).

On an arm64 Android device with 16KB pages, this moves ~102k objects
(~6.3 MiB) from kmalloc-64 to kmalloc-rcl-64, shifting them from
SUnreclaim to SReclaimable.

Assisted-by: Gemini
Signed-off-by: Kelvin Zhang <zhangkelvin@google.com>
---
 fs/iomap/buffered-io.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 5d789655b860..b6e2b1f5b961 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -259,9 +259,9 @@ static struct iomap_folio_state *ifs_alloc(struct inode *inode,
 		return ifs;
 
 	if (flags & IOMAP_NOWAIT)
-		gfp = GFP_NOWAIT;
+		gfp = GFP_NOWAIT | __GFP_RECLAIMABLE;
 	else
-		gfp = GFP_NOFS | __GFP_NOFAIL;
+		gfp = GFP_NOFS | __GFP_NOFAIL | __GFP_RECLAIMABLE;
 
 	/*
 	 * ifs->state tracks two sets of state flags when the

base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
-- 
2.56.1.987.g2ec0ab4260-goog

