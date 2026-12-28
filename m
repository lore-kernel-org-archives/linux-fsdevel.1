Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477303;
	b=Pw/f9GtFwKOaaCC4YECw/sh0QU+Iyb76i+RF80wJGAPGJnFAJga7KimKGTukoae7IlX6
	 LWsq6pje9dqNb7+U01JVgWIAN7mtahdJQc6mIe+xMM3Rcj9MwMALMzePH+f6lL1TW6N1g
	 M1xnPBS6ZiChqetAvXR0gUg8rKIHxogLwNTDWsjULud6ZQ/exDJ96IiUjFFodngmcZKkO
	 hITRFLpyjBoFl3/AkKP9iWibcPzBPibRBg1tvB+rgJqyRe9cfXnsTW1e5krDfTh/e8Xx3
	 F4f10vgvGwcLrXHSkmaGYFNJKFNQvfZ9K0CwblmFrLnA98iD4NlOl2thuzeJlgnvxHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:Received:Received:Received:From:X-Google-Nh-Sender:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=rGyKIcQC5SXRisFU1EoK5jOqYaGYel0VBwLL6xhpEhk=;
	b=OIjG2kxvkJDEJXOc4S+4K3O2cpXwUT44HVn2eJpBwQAUgcXhqg9KUM+p5pOhVqOTyCiL
	 jijuB841mSS6cxuB0gGtuZnDSb8Rh7Hq07cvzqtyYDw5kiwSiPtp1wr7XTfct4JerxwNN
	 uP/CrTjCdBz3VAZ5I7bZAzUpkS1BSw7o6goEP1xJH91+13VUidr87C88wv19BBr7kDx1r
	 mFbzO0gY6eJuPmgZvLtYXUb58Z5RPd81B+cjB7fCQ3Fy8M7+EVzYUwO9HSJhQkzO6Bg0m
	 Asik5hLVKR8X+ARcsOywuacVW31q17yXtr6JBXU0hBvjz1hUV0R03a7VwirT3RI5k6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRVmQhuW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EB2606A335
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40EB2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRVmQhuW
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94c649bfee7so412423285a.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 09:01:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477302; cv=none;
        d=google.com; s=arc-20260327;
        b=E7gfqP2Af3rbJO0NI+rBQq1XzTQePSqMA1Vrykasa8gbCoPmhroF7v4PaHWHklwO97
         Tv1+/LaGZZn3I0YAruHwcTNsJ0HiWe1jGxJnHvMf/rHy/A/qgM43KKz/RHmoAugJWMjh
         2eEloANRvqC+nd9A3bnaWZUORcTMmoYLrcGgTu4PBcJDYO2qjhMHS3MEFlFH/VQGhVmS
         V8zCJ3XS4VwbrpC3vu/QeFHatSekoBEJA9KWjiycbmrgrMMUiBCmjBg2IQPbzA7hf9/o
         vc6NpXhjbhsHGZaQsxKoXa6+EF8yGGO1a8KmPhleY+/WmullJAYjJ1iznpzHedbjxh4k
         KVXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=rGyKIcQC5SXRisFU1EoK5jOqYaGYel0VBwLL6xhpEhk=;
        fh=hNHSqzKreRb+VR8obfDB1W8QaZ1xLTe2kyvP76Pi/c0=;
        b=CKV9Fk1p5CyPspEhKOOJi91YLk7TMuqQcwqu1iriiBTa/WgBMqNw7LszdYuqfWypHn
         3t6gorZKRmZCyMZBpJI9LRal/kmqUHKrGUvB4Y42zEMH3amhfGlGmTSe/Vy+ABEzoq7C
         ZoOPBehn9Iz0qtFYLLh46U0abVT6vcXh7exu8Lz81/dUIzQojMAQfTTrhj7Y8pDoDJRj
         PTjAJnP27ybHhS0zQX4rLOBNjuF4BRsL4TlmMehNXVVa6Esa6PKFZFXGkZU3zZ4OK3E4
         6KtY/sNhwrMH0Sedgp7BZS1yJmogas9mrxJXrcT8Z/0D5sqn+O0zQkkLSqt+6MkdxqHV
         MpiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477302; x=1799082102; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rGyKIcQC5SXRisFU1EoK5jOqYaGYel0VBwLL6xhpEhk=;
        b=yRVmQhuWTONG3aEI3+X1KjDJGMaPjxHQGmPB0xzeHLS1Fhv+0LatPUaLGGccEYmckj
         zUlv6UKodnhKT2iJOFCgVspjEcMNcH9FiNurjqGXkkN9w0M0Jmbg5ypTvVrKi8ClghAO
         3m9iEhhGjw0yz0ysJwFGGIbE2eY4KHlg8I5krYq8i/Vjp8Xiy6zJs7ppXGfkR1/RhZLw
         vE7rywYjdrOEtfyBgxx11qqsj9MIpn5QvDG8RVHVGZQYZDr3MZxmxI/yIwJ1ywdtzPLO
         0sAmL5sxlExHnGV+emq2Xzivh6pub4Xvf1LPYNjtgdnmFDUQ3kZYsY1NvRP/8jdE5oIC
         oXvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477302; x=1799082102;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rGyKIcQC5SXRisFU1EoK5jOqYaGYel0VBwLL6xhpEhk=;
        b=ih59gRwn3K+j3fK7Jsl537KuuGzg1wrxn3ZfFBbuVNzcQlq7jCzSIFbYplE3E4FZ2Y
         hLaZsvnrkWaK/8W4rqYckpVk/V+bfWNDzSlTdSa96dIpnx6i3nHE2RVKYaVxCqeKvdeC
         8krkhot5G53+/9cCdAgXjo51hmeIlh14o5S+Br8gWRM0D2YShwKH3+gvZTQ1Ki1+H7e8
         G97n9DzSA2HVEcJzXRKik3VQtq9XE3TB0JnioKcY41EHfOBdmMaKsPg/f8fV3NmZN5g1
         K3iDHnTfSuLBhaAemDcrlzdKrMydRrk88htYykcwDi8PIF2do03uyVtfLA5DpR6RMVn6
         GxVA==
X-Gm-Message-State: AB4q+uH+zwPRVQ8xIW5sBLvIqsFz5Ci9zjhvbLt1iTkx0Xz1uj5LiaKk
	ZR2eZ+m2Tg3RK8ysDxumGd7HIT753ju2ZSp3Yy5kBYFtSXB/7QS2kbm4pbHETB4XDQ4gfJcDzj5
	N4eAjHZ/RMa99yV0sV1I8dz2xMDU2hpY=
X-Gm-Gg: AZFdTZeX4KUy9BgNn4rIFe+s4NjmyNKq1VLxgLZg9nlguEX2117UZC29QO6olR720ZA
	7Sfe6+1jQANyFNCIDec8k4wV53CMghVrPcbgZbljlpgd+ZCrS24nxImujBwFQ05uCFOp2opLPU1
	NCfRiINauHaTJ/bmioRbzvilxTIQwA+fjuGyzftomFGc2wnNEWNJwT48P8k1Qz92tCFNAI3Y8el
	Gp+xUZ0cfml98Ofvy5u81eQPd6ojQ66Uc+HUnqkFecIag7sYTPIrNLHvOHvD9RJ78LTi43dJ92E
	Zi6TSkblMPlMb4QFdqWpOMUeX3BgLrum4uvWSLb5dIoFnebXP4njb1IM8qxckRbAzzlygqT1NVa
	/RXKCOC6pgtZiDGYBGsAcGXPdzjpgSg8M3UhuhhG6mVp04A6tLnbBKZtf4w==
X-Received: by 2002:a05:620a:4721:b0:95d:462a:5d0d with SMTP id
 af79cd13be357-95d462a6066mr1737821985a.78.1798477302016; Mon, 28 Dec 2026
 09:01:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:01:40 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:57:14 -0500
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:38:57 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:30 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:06:15 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:53:38 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_Upay3XjaD8sA0YdoJrD1GnN3391hRQbCfEFKzF3dRdWLVE71LyckTQPQXQJu_xC5jD3xrX5CVhvZmgWp_tsJgPIzXC8bhCk-rwx90EWxV0B3ItwDayTIBVPcZlRG_ahtFm4LpYda8bB7FKj0sbxcmS0MzSDjFj1zQUrX5_cO5zc8KbZAvUaaaExxd1NTcSKvcWiW3nLCy1pyL_30vC3YE78mqkwx9ithxt6erWxKyZT2YdJt7qzj8exaGGUvIiBeA
Date: Mon, 28 Dec 2026 12:01:40 -0500
X-Gm-Features: Aa3M54rXOJg9Z4ag65xQxbqLBIW6XXWMZ7ArnRNw7JCh_edgsmYZ4lJcVRipaj8
Message-ID: <nh-6a77adac-269f-497b-8200-1169bfa299f0@google.com>
Subject: [PATCH 6.12.y] fs/proc: fix KPF_KSM reported for all anonymous pages
To: stable@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	akpm@linux-foundation.org, david@kernel.org, tujinjiang@huawei.com
Content-Type: text/plain; charset="UTF-8"

From: Jinjiang Tu <tujinjiang@huawei.com>

[ Upstream commit 81401cebfc1598306b0a981b5f9ee5b58c1aac52 ]

Reading /proc/kpageflags for any anonymous page returns KPF_KSM set, even
when KSM is not in use.  As a result, tools misclassify all anonymous
pages as KSM merged.

In stable_page_flags(), if the page is anonymous, then use (mapping &
FOLIO_MAPPING_KSM) check to identify if the anonymous page is KSM page.
However, FOLIO_MAPPING_KSM is FOLIO_MAPPING_ANON | FOLIO_MAPPING_ANON_KSM,
(mapping & FOLIO_MAPPING_KSM) check returns true for all anonymous pages.

To fix it, use FOLIO_MAPPING_ANON_KSM instead.

Link: https://lore.kernel.org/20260629033122.774318-1-tujinjiang@huawei.com
Link: https://lore.kernel.org/20260626013252.2846774-1-tujinjiang@huawei.com
Fixes: dee3d0bef2b0 ("proc: rewrite stable_page_flags()")
Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Xu Xin <xu.xin16@zte.com.cn>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>
Cc: Luiz Capitulino <luizcap@redhat.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Nanyong Sun <sunnanyong@huawei.com>
Cc: Svetly Todorov <svetly.todorov@memverge.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
[ jiawen: 6.12 lacks FOLIO_MAPPING_ANON_KSM. Compare the complete
  PAGE_MAPPING_FLAGS with PAGE_MAPPING_KSM, as folio_test_ksm() does
  in this branch. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: In a 6.12.123 QEMU test, an ordinary anonymous
page changed from anon=1 ksm=1 to anon=1 ksm=0 in /proc/kpageflags.

 fs/proc/page.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/proc/page.c b/fs/proc/page.c
index a55f5acefa97..49c91b643366 100644
--- a/fs/proc/page.c
+++ b/fs/proc/page.c
@@ -133,7 +133,7 @@ u64 stable_page_flags(const struct page *page)
 		u |= 1 << KPF_MMAP;
 	if (is_anon) {
 		u |= 1 << KPF_ANON;
-		if (mapping & PAGE_MAPPING_KSM)
+		if ((mapping & PAGE_MAPPING_FLAGS) == PAGE_MAPPING_KSM)
 			u |= 1 << KPF_KSM;
 	}
