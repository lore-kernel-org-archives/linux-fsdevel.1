Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021296;
	b=i3S/0mWd+d54p9bDRb35/gymiOrxbbSDOiYyDVZBE/6yhpCCXxf4QWwsOAQz3JeGHZ1t
	 zuAnMwH8HOuRWb5QAMl5OJOLbAgUsG+6fimze+fGLe4Yj3wu0ylB78ERvewcCee8NlHeT
	 t0KPHg9zl87oyaun5bDupgQNkfvMcFA53TOUyuOh2XLyIOGmr5Vo3f9DMmTdaDs75DfS7
	 P/jO7/duslPtFhgeCQDLv18Lex0o03G1YWBkMRGkndw9sCAopRUQypU/gc/CfZGHDelQ5
	 K3xdlHkPyOvdJgNS+hJMf+bVjdjDaK4QNrT0t37RBLRnffUEv5wH81tCM16SeY7GkBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=St8BvJwDGYNErfkUaXsu9O4OTnEpCSyBDCxXOVLKcp4=;
	b=Ps1bT/wMpyITIAfB4HWGAnIOQUYgFDo6S5BYM7vV/y02PhjblaTHUFX5BgIAWVOxmzc2
	 4a5TjlAOsYns3ozJyxxQo7ZXMT7sUymQvibt3GRA1xENaJFFSAp3jbZ2WqyQIPmghrqKR
	 QZhOnuioO3zUo0M3T8YGRDBe7CVXFlkr9EG+8C6Gng3K+DRVvUSE/LfckBZMvGkGBxBKJ
	 N8QIHKQnvNksfRzz+zU93I1Yge15J7U+8PdUnYzvhHCMdLcwQ6JNSbCDVnE1Bd6aPHXMe
	 A1eLbF8T9JVLVSkur1CJXkL3w9QcEVqGcbAyS/wJqwTPwVNiOBLA3m+T41hOL9099vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tne12QqP;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C190606A336
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 10:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C190606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tne12QqP
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso726125eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 02:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021295; x=1798626095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=St8BvJwDGYNErfkUaXsu9O4OTnEpCSyBDCxXOVLKcp4=;
        b=tne12QqPZSzc+iYnv/QuaXH8OD1aXiSuf5crKFduWoyoBmA6q5eJcEHtWNcl5JpPsG
         5WaLCPV72NCNGyVru94P3otaZwphu7f2qUqHU6zR7GYlhKP0ersNd0krsqyDq/cJfPNa
         6a8nN1ZdrGUvMzLmj5Qt6iQSSvLfCElXRKyENDgkduqRNQCHIhcbH9Ajr6ND0TlQS/Bj
         shfDkaQiBF10hkHIx+ztD5GofpNxQl+/0R9h9mQRA9Q3KVwNNJgCq+ularoHkSrl5nIS
         TzxxplXd68oDp32r3PdRCqj3QQbYjaDxooZEG32KXH0hjAvbCqG4IUz1udl4cEKV6GK7
         zmSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021295; x=1798626095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=St8BvJwDGYNErfkUaXsu9O4OTnEpCSyBDCxXOVLKcp4=;
        b=MeNGn1vY6pmUIkEKe2cWOC+MinTaTLL05paOwRrtGHG56ByIlTyQrH0MkJIGRoAQIZ
         nvz2mpa6qdZJZ2G8jmN1MK6PHCaHqHXjPbaZwzz0PIhPv5FaDHfLFWqZi6+TAF6PYtez
         l/bSbQZGoFML68iAgZC555cGcCQo60jZJPReNoqG/DOWJXMXgDBQftRGX4+rx+M9+9lu
         J1DRqPEYt1K72XVaclnLnTguvZY4eAci3CNwUaaEiJJIDrLeC2CC3la4mziGSqjwo5oZ
         WM/pIJRUomai2AdouE5zp4bLrTXKSUAB7lHiiYiWT9MuO6kBxA3QYOgWGmQla7v+oS05
         CaDQ==
X-Forwarded-Encrypted: i=1; AL+hErEivAvtEWP0WJgB64bwHnopgv2P2dZ3sNPD8ktyj6MCXgpVA4X3cZIqnhHkIr0uX0bDbmnbllhFoO7YxJck@vger.kernel.org
X-Gm-Message-State: AB4q+uH3KcGsJoxBBtMApedbcjd5EQkQD6sTROSjorM2Y0ktDl+FmKe8
	3zEMZtCZyhDK4OhIRQp/gEF+0X7ik4sZ+zyel10sdHU1AORSdz4Hq2Wv
X-Gm-Gg: AZFdTZdSRDnQ1cGf7ejYxKJ9WGYDobfLKVDptRPlCAJLsm+QlPiHMK879Tr9/mDMDp8
	3HPQpUCX6BpDa0EHArf6s0m7WxGmwDQTZXWhJpTRKvjY5sIIpR+fhWVtRaT782JEPlhzoSbHGkM
	zFon1UtkWbfDn7YnFNu4gEFODMESsHPxT5bGJCWM2o1lB2ZTlTTSUw+g1Smd9kXxk61ItC0+4Vn
	M+MnikY4xpevt2zs087t0qthpIR8O6+1YHf5Nv1KTWwkeIbP6HCNzG29kMlGzEU1zWKG4F0Dgpm
	qMHzw8kFPQ9XZNuAnA7hhMMe+/FvbDqYYvldjPoIiBDodCD84y9REj0jlKsKmVXPiXWvPlRgX52
	Q51FKPQlvuqo5N5OtQCfGEJcJi/zmT3rNn0r0WXSJivo8g7pF8rXNfr+TXqOnAG+g2zNe3IApFn
	YAXtoEazYYfADTHt0Bz9JiJBSzTO2YMXpOFdGBb2ARVjJGP0SVNhCi/bPATFr5Mmm/9HygUh8vP
	vTrvJmn5mSQRWsi38EQjjUF9oF2+3YC/Mdhf4X1AfWlPtm6oodNX+yUklvXvW7+U8dbVkQkpUTz
	1ZmpPo4wGTrpZoUu+HfdphepCINOo6eNqWPKpn2986nRFSJEUyXsKeImxIEWIc4QoZX8mMvqyrA
	l3t6W5D0MkSZhw0iUs9QSoRntORgrpjmkQ4Euygxmi+ATDOxQBcOaalyN1pPPeP//WfIDAudr8y
	wXSQrR01hBurDerRIKXnM=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr6898034eec.26.1798021294864;
        Wed, 23 Dec 2026 02:21:34 -0800 (PST)
Received: from localhost ([2401:4900:c40a:f886:c5d3:fb4d:6e1d:238e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm10032131eec.0.2026.12.23.02.21.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 02:21:34 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>,
	Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Wed, 23 Dec 2026 15:51:26 +0530
Message-ID: <20261223102126.39446-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
References: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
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

Hi Xiubo, hi Alex,

Sorry for the slow reply, I was away last week.

Alex, thanks for the review and for picking up both patches.

> To be safe it's better to send a V2 to address this.

Both patches are in ceph-client/testing now (7ccf52823ddf and
52117d176e39). Would you like a v2 of patch 1 that also drops the
<linux/pagemap.h> include, or a small patch on top of testing? I'll
send whichever is easier for you.

Thanks,
Aditya
