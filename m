Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553297;
	b=IsnGY7BggE65dMvczMR49MKElnQ2Z4LYdQJSfH7cjpsv2h3/OAiV/VKiNA3k7Cxb0FGS
	 rmxfYB+G+vFxQJgnIPpTJYi1lLLm1anXw7it59D/5HpPf6QvAxJHQDUEJSIMoKNxgKIl7
	 nuCuKzBQqmnYon27SlasBRHJDjGH5GIB/sM8A+8KJntzsZpFxFL7K6PdjGlLV922VhsZE
	 XLi8RHujlq5xflEn2DPnvTNOuRIYcfK/KaYdwkHApgqQxhLmpuKxT2z5GwGaAm8YFYv/B
	 FMs4LJMKxmAt5t4EUCEqxOJivVpHfqU3cUWr2lxQFgX4P1eZAvaWA6RfUu74EYJ0cvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hG405kEFHpKQ1zniXMHXpXozJ3OZINCMfV492kxOgLE=;
	b=LMhAWM3K69GWniHOPbsBVcows9oWi9XhlQlwLp/SDwf+DihlM9xHS4Mps8lWHQygayN/
	 PqMDj1H7nZQmLIV0MJjLKZGjfFrE3QySTyQ2LDIwjt8B1ekP7gz7PtCmmcbzeds/jBMa9
	 XkSF7zOha2TBPaQaxWUPr5cJ6nmTHHSnCcGr2TMQCRBm8v7prgJPDuZHheykwWLXKezLC
	 8kXP2YvjNH6DhWc6/PQeaGlVHxHu4yane8Od0QH1Az6GXqFd7PEi2ULhMIRkZpq5s+qk/
	 DW3EkR6uRETQJmHjx+40/GGfolBoNdgp0x2F3Y5vjIHHGEzEBIoc7LjrbX/vtwYBlwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObPMXp48;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D76606A323
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 00:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D76606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObPMXp48
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso2342338eec.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 16:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797553296; x=1798158096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hG405kEFHpKQ1zniXMHXpXozJ3OZINCMfV492kxOgLE=;
        b=ObPMXp48SlC0Sz7gw/srtHGcXcph2Md46rmP0zmO2/3EFv6nCq/Z5ZQTrzJ/dVTjHq
         kTj2+Ai6QVbAcg9/R1P6MdZES9uxGLb0ipqLlAEfoLd3q8f0YVBezRVJ9F2m5nyhToKf
         lfUVXUa/Qk97B8oG1MNQRt2bn0Wb7BgPE8Mgm9x9h8DLrgHIoUquXRDRnM0PQ6tVHZbL
         dbKyxhiSSDnbMPiLNEKKi6JQTdp3RCckC+PHl1ATw5YzXmbGSqiKsOv4S66iKsWkSbv6
         YRlb5tiv41fIwr3yqkqvNvbbm/W7P5WxsEHgQO2oeeMbYaVTeJnnQLiFKhukcY2obclm
         syXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553296; x=1798158096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hG405kEFHpKQ1zniXMHXpXozJ3OZINCMfV492kxOgLE=;
        b=2cgyPt3Lurv728ZPMyqXOUZqw8ThfxvCoUeZri6fIWw/pU6v0fSpC98LlNMzep/6Mo
         grSdk/rBSOqBAntxSWj/FyQTn1aX4P1XTj+33AZL+IpWnPDwM0abF4vv7Ylc0hwi/kbU
         6mcw9mH/k+btMMMKaGubn9wYS1VI26kkZfa3czNYJZG3iKELWObUVik3HGNpLAqHWM7c
         B2qe+nLldDmmFTZVn1IQBbea55Kw2JCCu5CpGig6XHxER48PXU33JtgNggrM5VOyGQ6O
         sINd3pOpHYlsZuslegenBUS6mywAm8q12qGrhcl0/0h9Z4TpGc6OejW5v00qDEMhcwx3
         1SjA==
X-Forwarded-Encrypted: i=1; AL+hErHBWUE/lv2YlPPGf/AFyWV4y8bv+2ZSvVi5ong2cA8SBX0nehjgB00G70PCTU9B7CqCE7DtSR0dqdxL4Uks@vger.kernel.org
X-Gm-Message-State: AB4q+uF383UNUD0vAorBtrfPtG3Vw/G0Wa3l9vDsKZPy+GVNrzBF6aXe
	yjX8IgsTAFR63XQ01knmLF3m+FoCSpRlhPQNidB6t/mxEWzlZcov9/lo
X-Gm-Gg: AZFdTZeNm3TS4D0xGCc3kFnjE3xkKFsSts05Q1uyHkQO+Khch/LEAzqZ0YDjU47+KVD
	LclgD5Nu+vuuIfYn9ivbeoBcl66SdqjdhWts9+45UfTqpIBPpoWnFgUfYynhX0jN0nJFgzfk791
	VObn95e2ncbAXfo4CQRKe6AYDXFn2HW/Ps6HTNE5QT1Znq8wFY+irnBg07zdkxhvtwCPN/swZYA
	4OfiKogr4y7S2nYzhGCXg+mrvS8MBklZBPZNKUo5x/I3hxNSkQfCxDYyWmAQ+Nf1PzAE5LMh+Wp
	TBVY2ogef3fLsm8bPet413pPsIr+rYykfZp3q2OUOSTmGMszL7iBdDPZ2GRp/pKvbJJa/7MMBRS
	BRMcU/fcHiNvVdESpyCFiN4zENx+gBqUYFNRmV3uhUJR0JchpSTr0PUm0rq39i6s+CiY25bWFt/
	LfVatYBdigbHpq+oWqp5QeQKH5BeEVmZ6pT8dRMRWAy3sq1f0OezNcU8f5jyJR3O0ZKpnWTtvyG
	XKncwEiokw4Rfl/dmfOU6yCFV0ftjtJj7gNSws4k6MzZALBOB/lSRcrIQERLTW0+zsUM7Pn5S1o
	wKUeF6xAfsdodiFTVtgFBIYScB68acyLT0KIK+rJ9OFlmjOLvCgUxKx0uvZ1ln8msTF+bhZ1hKE
	uRBfLg+3M/7417vd+WtHfukQQCVd2wVlN
X-Received: by 2002:a05:7300:2d06:b0:38a:7bcb:a89f with SMTP id 5a478bee46e88-38a84d62936mr360283eec.16.1797553296159;
        Thu, 17 Dec 2026 16:21:36 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm15563256eec.21.2026.12.17.16.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:21:35 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Thu, 17 Dec 2026 16:21:34 -0800
Message-ID: <20261218002134.2529324-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217112009.145e83b7afae607c5fd862e7@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org> <20261129235255.848478-1-heyheyco@gmail.com> <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org> <20261217181132.2249852-1-heyheyco@gmail.com> <20261217112009.145e83b7afae607c5fd862e7@linux-foundation.org>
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

On Thu, 17 Dec 2026 11:20:09 -0800 Andrew Morton wrote:
> The xarray.c change is very large for something which nobody presently
> cares about!  So top priority should be getting this change down to a
> more appropriate size.

Most of the size in lib/xarray.c (+35/-1 out of +57/-7) is
xas_was_split() and smp_rmb(). As noted in the changelog, no in-tree
caller is affected and xas_descend() (xas_load() / xas_find()) has the
same RCU behavior, leaving verification to callers (xas_reload() or
xa_lock, per Documentation/core-api/xarray.rst).

If we drop xas_was_split() and check the canonical slot directly in the
!advance sibling path instead of rewinding xa_offset before
xas_find_chunk(), lib/xarray.c comes down to +22/-7 while keeping the
xas_pause(), xas_next_marked(), advance = true, and xa_find_after()
fixes.

Does that scope sound reasonable for a v4?
